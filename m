From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Mon, 16 Jan 2023 21:19:58 +0000
Message-ID: <209870.rc1071584249@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1071363902@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1071363902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1071584249
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/11/default.nix b/pkgs/development/compilers/gcc/11/default.nix
> @@ -96,8 +103,13 @@ stdenv.mkDerivation ({
> [...]
> -  outputs = [ "out" "man" "info" ] ++ lib.optional (!langJit) "lib";
> -  setOutputFlags = false;
> +  outputs = [ "out" "man" "info" ]
> +            ++ lib.optional (!langJit) "lib"
> +            ++ lib.optionals enableLibGccOutput [ "libgcc" ]
> +            ++ lib.optionals enableExternalBootstrap [ "checksum" ]
> +            # the plugins reference both $out and $lib, so we cannot put them in either
> +            ++ lib.optionals (enableExternalBootstrap && enablePlugin) [ "plugin" ];

We could merge the `checksum` output into `out`.  But the `libgcc` ~and `plugin`~ (edit: plugins can't go in `$lib`, but it might be possible to put them in `$out`) have to be separate in order to prevent circular dependencies (which Nix does not allow).
