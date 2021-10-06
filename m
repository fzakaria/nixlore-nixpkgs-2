From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coreboot-toolchain: Introduce update script
Date: Wed, 06 Oct 2021 21:51:49 +0000
Message-ID: <140383.rc723702115@nixpkgs.nixlore.dev>
In-Reply-To: <140383.patch.0b2b0331f0de@nixpkgs.nixlore.dev>
References: <140383@nixpkgs.nixlore.dev> <140383.patch.0b2b0331f0de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140383#discussion_r723702115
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

I believe calling `callPackage` on something which is not actually a package is an antipattern. I think we have something like `callPackages` or something instead? Not sure, I think @piegamesde remembers we had fun with the gnome extensions regarding this.
