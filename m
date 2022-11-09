From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redis: misc module changes
Date: Wed, 09 Nov 2022 19:27:20 +0000
Message-ID: <200319.rc1018333496@nixpkgs.nixlore.dev>
In-Reply-To: <200319.patch.bc4e9a890c54@nixpkgs.nixlore.dev>
References: <200319@nixpkgs.nixlore.dev> <200319.patch.bc4e9a890c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200319#discussion_r1018333496
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -347,16 +347,24 @@ in {
> [...]
> +          chown '${conf.user}' "${redisConfVar}" "${redisConfRun}"
> +          chmod 0600 "${redisConfVar}" "${redisConfRun}"
> +          if [ ! -s ${redisConfVar} ]; then
> +            echo 'include "${redisConfRun}"' > "${redisConfVar}"
> +          fi
> +          echo 'include "${redisConfStore}"' > "${redisConfRun}"
> +          ${optionalString (conf.requirePassFile != null) ''
> +            (echo -n "requirepass "

Using `(` ... `)` forks a sub-shell, that's not necessary here, we can keep the original `{` ... `}`
