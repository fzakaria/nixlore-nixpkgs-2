From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coreboot-toolchain: Introduce update script
Date: Thu, 07 Oct 2021 21:11:32 +0000
Message-ID: <140383.rc724536812@nixpkgs.nixlore.dev>
In-Reply-To: <140383.rc723702115@nixpkgs.nixlore.dev>
References: <140383@nixpkgs.nixlore.dev> <140383.rc723702115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140383#discussion_r724536812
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

I think `callPackages` requires the result to be a attrset?

Compare: https://github.com/NixOS/nixpkgs/blob/1948e7cae91312ae3beff62adf756f61496c4ef5/pkgs/desktops/gnome/extensions/default.nix#L67
