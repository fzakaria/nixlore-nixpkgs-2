From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 4.1.9 -> 4.2.1
Date: Sun, 24 Sep 2023 14:23:49 +0000
Message-ID: <251950.c1732584662@nixpkgs.nixlore.dev>
In-Reply-To: <251950@nixpkgs.nixlore.dev>
References: <251950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251950#issuecomment-1732584662
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Izorkin I managed to run the script like this: `./update.sh --rev v4.2.0`

This variant doesn't work for me. My worked variant:
```
  sh pkgs/servers/mastodon/update.sh --rev v4.2.0
```

> One remaining issue is the streaming API. We have to reflect the change in [mastodon/mastodon#24655](https://github.com/mastodon/mastodon/pull/24655), meaning that we have to remove `STREAMING_CLUSTER_NUM` and take care of creating systemd units per streaming instance. Upstream uses systemd unit templating for this, but I think this doesn't make sense on NixOS? The path forward would probably to create systemd units by ourself appropriately.

Maybe the variant that is used in php-fpm would work?
