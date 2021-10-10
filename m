From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coreboot-toolchain: Introduce update script
Date: Sun, 10 Oct 2021 18:56:43 +0000
Message-ID: <140383.rc725682378@nixpkgs.nixlore.dev>
In-Reply-To: <140383.rc723702115@nixpkgs.nixlore.dev>
References: <140383@nixpkgs.nixlore.dev> <140383.rc723702115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140383#discussion_r725682378
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
> @@ -75,14 +25,13 @@ in stdenvNoCC.mkDerivation rec {
> [...]
> -    ln -s ${tar_binutils}       util/crossgcc/tarballs/${tar_name_binutils}
> -    ln -s ${tar_acpica}         util/crossgcc/tarballs/${tar_name_acpica}
> -    ln -s ${tar_nasm}           util/crossgcc/tarballs/${tar_name_nasm}
> +    mkdir -p util/crossgcc/tarballs
> +
> +    ${lib.concatMapStringsSep "\n" (
> +      file: "ln -s ${file.archive} util/crossgcc/tarballs/${file.name}"
> +      ) (callPackage ./sources.nix { })

Okay, I dug a bit deeper. The issue is, that `callPackage` will call `makeOverridable` on its output. I remember this causing problems, especially when the input is an attrset, because `callPackage` will then assume that attrset is a package. Concretely in your case, since you are then mapping over your result, if you were using an attrset this would lead to the derivation trying to include an `override` and an `overrideDerviation` library as dependencies.
But you are returning a list here, which will not get touched by `makeOverridable` therefore you are probably save. Apparently there is no utility function which does what `callPackage` does without calling `makeOverridable` so I guess your solution is okay. Sorry for the goose chase.
