From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Fri, 05 Mar 2021 08:29:07 +0000
Message-ID: <105026.rc588115167@nixpkgs.nixlore.dev>
In-Reply-To: <105026.rc587169144@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev> <105026.rc587169144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r588115167
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -481,6 +481,11 @@ stdenv.mkDerivation {
>        substituteAll ${../wrapper-common/utils.bash} $out/nix-support/utils.bash
>      ''
>  
> +    + optionalString stdenv.targetPlatform.isDarwin ''
> +      echo "-arch ${targetPlatform.darwinArch}" >> $out/nix-support/cc-cflags
> +      echo "-m${targetPlatform.darwinPlatform}-version-min=${targetPlatform.darwinMinVersion}" >> $out/nix-support/cc-cflags-before

Looking at the commit message during the introduction in llvm, and the code of `cctools`, it looks like `macos` is intended to be the canonical name for the platform, and `macosx` is a supported alias. So I'd like to keep `darwinPlatform` to the modern `macos` version, and add an exception for gcc in the cc-wrapper.
