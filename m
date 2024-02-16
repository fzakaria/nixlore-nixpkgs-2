From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: use unix socket for redis
Date: Fri, 16 Feb 2024 13:32:18 +0000
Message-ID: <117501.rc1492459883@nixpkgs.nixlore.dev>
In-Reply-To: <117501.rc1492442711@nixpkgs.nixlore.dev>
References: <117501@nixpkgs.nixlore.dev> <117501.rc1492442711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117501#discussion_r1492459883
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -115,10 +116,10 @@ let
>        jobClassLabel = toString ([""] ++ processCfg.jobClasses);
>        threads = toString (if processCfg.threads == null then cfg.sidekiqThreads else processCfg.threads);
>      in {
> -      after = [ "network.target" "mastodon-init-dirs.service" ]
> +      after = [ "network.target" "mastodon-init-dirs.service" "redis-mastodon.service" ]

Mh on the other hand, so many NixOS modules [seem to support external Redis hosts](https://search.nixos.org/options?channel=23.11&from=0&size=50&sort=relevance&type=packages&query=.redis.). Sorry for the back and forth, but the way you are currently going forward might be the one most aligned with other modules.

So in that case we'd only need to add redis-mastodon conditionally to the systemd dependencies.
