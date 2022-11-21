From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redis: misc module changes
Date: Mon, 21 Nov 2022 12:49:26 +0000
Message-ID: <200319.rc1027997441@nixpkgs.nixlore.dev>
In-Reply-To: <200319.patch.bc4e9a890c54@nixpkgs.nixlore.dev>
References: <200319@nixpkgs.nixlore.dev> <200319.patch.bc4e9a890c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200319#discussion_r1027997441
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -340,16 +347,24 @@ in {
> [...]
> +          chown '${conf.user}' "${redisConfVar}" "${redisConfRun}"
> +          chmod 0600 "${redisConfVar}" "${redisConfRun}"
> +          if [ ! -s ${redisConfVar} ]; then
> +            echo 'include "${redisConfRun}"' > "${redisConfVar}"
> +          fi
> +          echo 'include "${redisConfStore}"' > "${redisConfRun}"
> +          ${optionalString (conf.requirePassFile != null) ''
> +            {echo -n "requirepass "

This doesn't look like valid bash anymore.
