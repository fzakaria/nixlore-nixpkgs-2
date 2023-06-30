From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcash: 5.4.2 -> 5.7.0
Date: Fri, 30 Jun 2023 23:05:39 +0000
Message-ID: <229810.rc1248331553@nixpkgs.nixlore.dev>
In-Reply-To: <229810.rc1246671344@nixpkgs.nixlore.dev>
References: <229810@nixpkgs.nixlore.dev> <229810.rc1246671344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229810#discussion_r1248331553
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/zcash/default.nix b/pkgs/applications/blockchains/zcash/default.nix
> @@ -49,15 +113,19 @@ rustPlatform.buildRustPackage.override { inherit stdenv; } rec {
> [...]
> -    "-I${lib.getDev cxx-rs}/include"
> -  ];
> +  preConfigure = ''
> +    export CFLAGS="-pipe -O3 -Wno-unknown-warning-option"
> +    export CXXFLAGS="-pipe -O3 -Wno-unknown-warning-option -I${lib.getDev utf8cpp}/include/utf8cpp -I${lib.getDev cxx-rs}/include"
> +  '';
> +
> +  NIX_HARDENING_ENABLE = "";

None that I could find. The configure script adds the proper flags automatically:
```
zcash>   CC            = clang
zcash>   CFLAGS        = -g -O2
zcash>   CPPFLAGS      =   -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2  -DHAVE_BUILD_INFO -D__STDC_FORMAT_MACROS
zcash>   CXX           = clang++ -std=c++17
zcash>   CXXFLAGS      =  -g  -Wformat -Wformat-security -Wstack-protector -fstack-protector-all -Wthread-safety-analysis  -Werror  -g -O2 -fwrapv -fno-strict-aliasing
```
