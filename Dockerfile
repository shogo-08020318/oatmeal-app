
FROM ruby:3.2.2-slim

RUN apt-get update -qq && apt-get install -y build-essential libpq-dev nodejs npm \
    && npm install -g yarn
    
# ディレクトリをわかりやすくするためにホストOSと合わせる
ENV APP_HOME=/oatmeal-app \
    NODE_OPTIONS=--openssl-legacy-provider

# カレントディレクトリを設定
WORKDIR $APP_HOME
    
COPY package.json yarn.lock ./

COPY Gemfile Gemfile.lock ./
RUN bundle install

COPY . .

CMD ["bin/rails", "server", "-b", "0.0.0.0", "-p", "3000"]