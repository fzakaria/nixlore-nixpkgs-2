From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prismlauncher: add unwrapped packages
Date: Mon, 22 May 2023 19:49:24 +0000
Message-ID: <229918.rc1200978071@nixpkgs.nixlore.dev>
In-Reply-To: <229918.rc1199162523@nixpkgs.nixlore.dev>
References: <229918@nixpkgs.nixlore.dev> <229918.rc1199162523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229918#discussion_r1200978071
X-GitHub-Login: SuperSandro2000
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

~~I think that part is outdated https://github.com/NixOS/nixpkgs/blob/0a3aeb76b9cd260a9597707e9d4e8c2ee59fda97/pkgs/stdenv/generic/make-derivation.nix#L194~~ only musl has it on by default

also you want to look at the unstable doc for contributing
