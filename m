From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: add option mediaAutoRemove
Date: Fri, 04 Nov 2022 14:06:22 +0000
Message-ID: <199040.rc1014062766@nixpkgs.nixlore.dev>
In-Reply-To: <199040.rc1010939125@nixpkgs.nixlore.dev>
References: <199040@nixpkgs.nixlore.dev> <199040.rc1010939125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199040#discussion_r1014062766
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

Documentation is here: https://nixos.org/manual/nixos/stable/options.html#opt-systemd.services._name_.startAt

In this particular case there's no difference, it's just less code.
