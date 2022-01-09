From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP sumneko: Fix compilation for intel darwin
Date: Sun, 09 Jan 2022 10:41:10 +0000
Message-ID: <154062.rc780763900@nixpkgs.nixlore.dev>
In-Reply-To: <154062.rc780723378@nixpkgs.nixlore.dev>
References: <154062@nixpkgs.nixlore.dev> <154062.rc780723378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154062#discussion_r780763900
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33434,7 +33434,10 @@ with pkgs;
>  
>    sqsh = callPackage ../development/tools/sqsh { };
>  
> -  sumneko-lua-language-server = callPackage ../development/tools/sumneko-lua-language-server { };
> +  sumneko-lua-language-server = callPackage ../development/tools/sumneko-lua-language-server
> +    (lib.optionalAttrs (stdenv.cc.isClang && lib.versionOlder stdenv.cc.version "9") {
> +      stdenv = overrideCC stdenv llvmPackages_9.clang;
> +    });

Thanks for testing. It is the same output as without my PR. I do not know how to fix it.
