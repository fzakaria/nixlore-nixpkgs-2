From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor zig
Date: Sat, 08 Jul 2023 01:34:11 +0000
Message-ID: <242153.rc1256726736@nixpkgs.nixlore.dev>
In-Reply-To: <242153.patch.4d9e8fbb19a7@nixpkgs.nixlore.dev>
References: <242153@nixpkgs.nixlore.dev> <242153.patch.4d9e8fbb19a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242153#discussion_r1256726736
X-GitHub-Login: andrewrk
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

what does `NIX_BUILD_TOP` do? I cannot find any documentation for it.
