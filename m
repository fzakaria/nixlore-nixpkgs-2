From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: use unix socket for redis
Date: Fri, 16 Feb 2024 13:26:39 +0000
Message-ID: <117501.rc1492452738@nixpkgs.nixlore.dev>
In-Reply-To: <117501.rc1492442711@nixpkgs.nixlore.dev>
References: <117501@nixpkgs.nixlore.dev> <117501.rc1492442711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117501#discussion_r1492452738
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

My proposal would be to remove all of `services.mastodon.redis.*` (and show appropriate error messages to users when they have set these options). This would probably also be best handled in a new PR. What do you think?
