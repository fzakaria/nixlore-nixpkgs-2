From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prismlauncher: add unwrapped packages
Date: Fri, 19 May 2023 17:01:17 +0000
Message-ID: <229918.rc1199182734@nixpkgs.nixlore.dev>
In-Reply-To: <229918.rc1199162523@nixpkgs.nixlore.dev>
References: <229918@nixpkgs.nixlore.dev> <229918.rc1199162523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229918#discussion_r1199182734
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/default.nix b/pkgs/games/prismlauncher/default.nix
> @@ -46,51 +33,29 @@ stdenv.mkDerivation rec {
> [...]
> +      zlib
> +      quazip
> +      ghc_filesystem
> +      tomlplusplus
> +    ]
> +    ++ lib.optional gamemodeSupport gamemode;
> +
> +  hardeningEnable = [ "pie" ];

This isn't required per-se, but I was reading up on the nixpkgs manual, and it was recommended to enable this for applications that interact with remote services, and Prism Launcher does a lot of that.

See https://nixos.org/manual/nixpkgs/stable/#sec-hardening-flags-disabled-by-default
