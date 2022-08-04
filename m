From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib: fix darwin build
Date: Thu, 04 Aug 2022 01:00:11 +0000
Message-ID: <184395.rc937259205@nixpkgs.nixlore.dev>
In-Reply-To: <184395.rc937240990@nixpkgs.nixlore.dev>
References: <184395@nixpkgs.nixlore.dev> <184395.rc937240990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184395#discussion_r937259205
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4501,12 +4501,17 @@ in {
> [...]
>    };
>  
> -  jaxlib-build = callPackage ../development/python-modules/jaxlib {
> +  jaxlib-build = callPackage ../development/python-modules/jaxlib rec {
> +    inherit (pkgs.darwin) cctools;
> +    buildBazelPackage = pkgs.buildBazelPackage.override {
> +      stdenv = pkgs.darwin.apple_sdk_11_0.stdenv;
> +    };

Yeah you're right, https://nixos.org/manual/nixpkgs/unstable/#sec-darwin documents that this is fine:
> On Linux, this will have the same effect as pkgs.callPackage, so you can use pkgs.darwin.apple_sdk_11_0.callPackage regardless of platform.

but it's unintuitive enough that I'll make this conditional.
