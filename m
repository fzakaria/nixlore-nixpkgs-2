From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Sat, 08 Jul 2023 21:21:07 +0000
Message-ID: <217428.rc1257364927@nixpkgs.nixlore.dev>
In-Reply-To: <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1257364927
X-GitHub-Login: Artturin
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

should throw or something

should break early

comment why it doesn't work on emscripten

can't be changed to makeBinaryWrapper globally on windows https://github.com/NixOS/nixpkgs/issues/120726#issuecomment-1518984250
