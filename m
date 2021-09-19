From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.toybox: fix build
Date: Sun, 19 Sep 2021 16:11:35 +0000
Message-ID: <138529.rc711767473@nixpkgs.nixlore.dev>
In-Reply-To: <138529.patch.6a0e161495e3@nixpkgs.nixlore.dev>
References: <138529@nixpkgs.nixlore.dev> <138529.patch.6a0e161495e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138529#discussion_r711767473
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/toybox/default.nix b/pkgs/tools/misc/toybox/default.nix
> @@ -18,7 +18,8 @@ stdenv.mkDerivation rec {
>    };
>  
>    depsBuildBuild = [ buildPackages.stdenv.cc ]; # needed for cross
> -  buildInputs = lib.optionals enableStatic [ stdenv.cc.libc stdenv.cc.libc.static ];
> +  buildInputs = lib.optionals (enableStatic && stdenv.cc.libc ? static)
> +    [ stdenv.cc.libc stdenv.cc.libc.static ];

```suggestion
```
I think we can just remove this entirely? Seems weird to specify libc at all, it should just be part of cc afaik.
