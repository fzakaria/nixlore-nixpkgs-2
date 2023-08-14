From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: fix cross makeWrapper eval
Date: Mon, 14 Aug 2023 22:43:28 +0000
Message-ID: <249212.rc1294035202@nixpkgs.nixlore.dev>
In-Reply-To: <249212.patch.aae9f2ca22ef@nixpkgs.nixlore.dev>
References: <249212@nixpkgs.nixlore.dev> <249212.patch.aae9f2ca22ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249212#discussion_r1294035202
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/sbt/scala-native.nix b/pkgs/development/tools/build-managers/sbt/scala-native.nix
> @@ -1,13 +1,9 @@
> [...]
> +sbt.overrideAttrs(previousAttrs: {
> +  nativeBuildInputs = (previousAttrs.nativeBuildInputs or [ ]) ++ [ makeWrapper ];
>  
> -  version = "0.13.16";
> -
> -  sha256 = "033nvklclvbirhpsiy28d3ccmbm26zcs9vb7j8jndsc1ln09awi2";
> -
> -  postFixup = ''

@Mic92 fixes the no-op you noticed in https://github.com/NixOS/nixpkgs/pull/29148#issuecomment-328784473
after switching to `overrideAttrs` `finalAttrs.version` is used in sbt so now it actually does something and breaks
