From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: add option mediaAutoRemove
Date: Tue, 01 Nov 2022 21:56:23 +0000
Message-ID: <199040.rc1010939125@nixpkgs.nixlore.dev>
In-Reply-To: <199040.patch.dd272ce01f67@nixpkgs.nixlore.dev>
References: <199040@nixpkgs.nixlore.dev> <199040.patch.dd272ce01f67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199040#discussion_r1010939125
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -575,6 +583,38 @@ in {
> [...]
> +        User = cfg.user;
> +        Group = cfg.group;
> +        EnvironmentFile = "/var/lib/mastodon/.secrets_env";
> +        PrivateTmp = true;
> +      };
> +    };
> +
> +  systemd.timers.mastodon-media-prune = lib.mkIf cfg.mediaAutoRemove {

Instead of adding a timer explicitly, you could just set `startAt = "daily";` in the service above. Since you left `AccuracySec` to the default value this should be equivalent.
