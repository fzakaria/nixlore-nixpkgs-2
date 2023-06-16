From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispc: fix darwin
Date: Fri, 16 Jun 2023 20:01:48 +0000
Message-ID: <238129.rc1232702533@nixpkgs.nixlore.dev>
In-Reply-To: <238129.rc1232590686@nixpkgs.nixlore.dev>
References: <238129@nixpkgs.nixlore.dev> <238129.rc1232590686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238129#discussion_r1232702533
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21426,6 +21426,7 @@ with pkgs;
>  
>    ispc = callPackage ../development/compilers/ispc {
>      inherit (llvmPackages) stdenv;
> +    xcode = darwin.xcode_14;

Given the inconvenience of xcode having to be manually added to the store, I wonder if we should (try to) go with the default `darwin.xcode` to minimize annoyance as that one's more likely to be used/cached
