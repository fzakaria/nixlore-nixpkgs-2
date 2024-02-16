From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: use unix socket for redis
Date: Fri, 16 Feb 2024 13:18:15 +0000
Message-ID: <117501.rc1492442711@nixpkgs.nixlore.dev>
In-Reply-To: <117501.patch.cf62e3257f09@nixpkgs.nixlore.dev>
References: <117501@nixpkgs.nixlore.dev> <117501.patch.cf62e3257f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117501#discussion_r1492442711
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

These dependencies would only work if redis.createLocally is set to true, as we allowed for running redis on a different host.

I'm more and more thinking about just removing the possibility to run redis on a different host alltogether and don't allow anything but unix sockets connections. What do you think about that?
