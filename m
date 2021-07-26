From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mc: add libX11 with patchelf to fix #130353
Date: Mon, 26 Jul 2021 17:14:13 +0000
Message-ID: <131002.rc676794610@nixpkgs.nixlore.dev>
In-Reply-To: <131002.patch.cb0e81b5b6c6@nixpkgs.nixlore.dev>
References: <131002@nixpkgs.nixlore.dev> <131002.patch.cb0e81b5b6c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131002#discussion_r676794610
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mc/default.nix b/pkgs/tools/misc/mc/default.nix
> @@ -57,9 +57,14 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  preFixup = ''
> +  postFixup = ''
>      # remove unwanted build-dependency references
>      sed -i -e "s!PKG_CONFIG_PATH=''${PKG_CONFIG_PATH}!PKG_CONFIG_PATH=$(echo "$PKG_CONFIG_PATH" | sed -e 's/./0/g')!" $out/bin/mc
> +
> +    # libX11.so is loaded dynamically so autopatch doesn't detect it
> +    patchelf \

This should be guarded to not run on macos. @Artturin can you open a PR or should I?
