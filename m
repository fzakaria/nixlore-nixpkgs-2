From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mastodon: 3.3.0 -> 3.4.0
Date: Wed, 12 May 2021 10:57:56 +0000
Message-ID: <122287.c839678391@nixpkgs.nixlore.dev>
In-Reply-To: <122287@nixpkgs.nixlore.dev>
References: <122287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122287#issuecomment-839678391
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To upgrade mastodon need update package to mastodon 3.4.0 without restart services `mastodon-sidekiq`, `mastodon-streaming`, `mastodon-web`  and running command with use mastodon 3.4.0 (At the moment, services should be using version 3.3.0.):
```
sudo su - mastodon -s /bin/sh -c "SKIP_POST_DEPLOYMENT_MIGRATIONS=true mastodon-env rails db:migrate"
```
after restart services `mastodon-sidekiq`, `mastodon-streaming`, `mastodon-web` with version mastodon 3.4.0:
```
sudo systemctl restart mastodon-sidekiq mastodon-streaming mastodon-web
sudo su - mastodon -s /bin/sh -c "mastodon-env tootctl cache clear"
sudo su - mastodon -s /bin/sh -c "mastodon-env rails db:migrate"
```
I have no idea how to realize this.


@Gargron is it possible to skip this step?:

> 1. Run the pre-deployment database migrations by specifying the SKIP_POST_DEPLOYMENT_MIGRATIONS=true environment variable:
> Non-Docker: SKIP_POST_DEPLOYMENT_MIGRATIONS=true RAILS_ENV=production bundle exec rails db:migrate
>
