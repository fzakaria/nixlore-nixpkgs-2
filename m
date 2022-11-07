From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: add option mediaAutoRemove
Date: Mon, 07 Nov 2022 13:16:08 +0000
Message-ID: <199040.rc1015408478@nixpkgs.nixlore.dev>
In-Reply-To: <199040.rc1010939125@nixpkgs.nixlore.dev>
References: <199040@nixpkgs.nixlore.dev> <199040.rc1010939125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199040#discussion_r1015408478
X-GitHub-Login: turion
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

Ah, I looked for a systemd option of that name :sweat_smile:
