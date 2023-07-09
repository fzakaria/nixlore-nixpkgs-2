From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Sun, 09 Jul 2023 11:08:34 +0000
Message-ID: <217428.rc1257461604@nixpkgs.nixlore.dev>
In-Reply-To: <217428.rc1257364927@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.rc1257364927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1257461604
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1147,7 +1147,10 @@ with pkgs;
>    makeInitrdNG = callPackage ../build-support/kernel/make-initrd-ng.nix;
>    makeInitrdNGTool = callPackage ../build-support/kernel/make-initrd-ng-tool.nix { };
>  
> -  makeWrapper = makeShellWrapper;
> +  makeWrapper =
> +    if stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isEmscripten
> +    then null

Indeed, the using expression should check whether something is available or not. `lib.meta.availableOn` should suffice for this, given that the compatibility is expressed in (`makeWrapper`'s) `meta.platforms`.

Using `null` will also break `makeWrapper` in `buildPackages` for the affected package sets due to splicing depending on attribute sets.
