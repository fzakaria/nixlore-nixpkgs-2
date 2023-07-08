From: "AtnNn" <AtnNn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Sat, 08 Jul 2023 21:55:16 +0000
Message-ID: <217428.rc1257377881@nixpkgs.nixlore.dev>
In-Reply-To: <217428.rc1257364927@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.rc1257364927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1257377881
X-GitHub-Login: AtnNn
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

My intent here is to allow packages to conditionally use `makeWrapper` if it is available by checking for `makeWrapper == null`. Changing this to a throw wouldn't work for that. Is there a better way to do that? Maybe something like `lib.elem stdenv.hostPlatform makeWrapper.meta.platforms`?
