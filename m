From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor zig
Date: Sat, 08 Jul 2023 01:40:01 +0000
Message-ID: <242153.rc1256732484@nixpkgs.nixlore.dev>
In-Reply-To: <242153.rc1256726736@nixpkgs.nixlore.dev>
References: <242153@nixpkgs.nixlore.dev> <242153.rc1256726736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242153#discussion_r1256732484
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/0.10.nix b/pkgs/development/compilers/zig/0.10.nix
> @@ -60,9 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DZIG_TARGET_MCPU=baseline"
>    ];
>  
> -  preBuild = ''
> -    export HOME=$TMPDIR;
> -  '';
> +  env.ZIG_GLOBAL_CACHE_DIR = "$NIX_BUILD_TOP/zig-cache";

It is an obscure environment variable, documented in Nix the evaluator:

https://github.com/NixOS/nix/blob/84050709ea18f3285a85d729f40c8f8eddf5008e/doc/manual/src/language/derivations.md?plain=1#L105

Basically it points to the root of where build will happen.

https://github.com/search?q=repo%3ANixOS%2Fnix%20NIX_BUILD_TOP&type=code

Edit: I will change this to TMPDIR
