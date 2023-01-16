From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Mon, 16 Jan 2023 22:10:07 +0000
Message-ID: <209870.rc1071603382@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1071363902@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1071363902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1071603382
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

I think the `plugin` output can be merged into `$out`.  I'm testing that right now.
