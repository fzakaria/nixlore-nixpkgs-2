From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: android: Fix prebuilt toolchain
Date: Mon, 22 Mar 2021 06:16:18 +0000
Message-ID: <113122.rc598448237@nixpkgs.nixlore.dev>
In-Reply-To: <113122.rc598189405@nixpkgs.nixlore.dev>
References: <113122@nixpkgs.nixlore.dev> <113122.rc598189405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113122#discussion_r598448237
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
> @@ -48,35 +48,52 @@ let
> [...]
> +      ln -s $out/toolchain/${targetInfo.triple}/bin/* $out/bin/
> +      for f in $out/bin/${targetInfo.triple}*; do
> +        ln -s $f ''${f/${targetInfo.triple}/${prefix}}
> +      done
> +      for f in `find $out/toolchain -type d -name ${targetInfo.triple}`; do
> +        ln -s $f ''${f/${targetInfo.triple}/${prefix}}
> +      done
> +      rm $out/bin/${prefix}-gcc $out/bin/${prefix}-g++

fixed
