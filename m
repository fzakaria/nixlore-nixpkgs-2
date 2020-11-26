From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 26 Nov 2020 12:03:05 +0000
Message-ID: <105026.rc530982234@nixpkgs.nixlore.dev>
In-Reply-To: <105026.patch.3eacdfe24aef@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev> <105026.patch.3eacdfe24aef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r530982234
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -76,60 +95,86 @@ in rec {
> [...]
>        cp -d ${llvmPackages.llvm.lib}/lib/libLLVM.dylib $out/lib
>        cp -d ${libffi}/lib/libffi*.dylib $out/lib
>  
>        mkdir $out/include
>        cp -rd ${llvmPackages.libcxx}/include/c++     $out/include
>  
> +      # copy .tbd assembly utils
> +      cp -d ${pkgs.darwin.rewrite-tbd}/bin/rewrite-tbd $out/bin

This increase in bootstrap tools is unfortunate, but supports extracting the sdk almost immediately.
