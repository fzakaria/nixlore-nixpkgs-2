From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coreboot-toolchain: Introduce update script
Date: Wed, 06 Oct 2021 22:18:39 +0000
Message-ID: <140383.rc723715564@nixpkgs.nixlore.dev>
In-Reply-To: <140383.rc723702115@nixpkgs.nixlore.dev>
References: <140383@nixpkgs.nixlore.dev> <140383.rc723702115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140383#discussion_r723715564
X-GitHub-Login: piegamesde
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

`callPackages` is correct indeed, but I forgot why it is needed. Something something functor something injected attributes? (Grepping through resolved review discussions is hard). Ping J.Tojnar (or was it Andi?) if you really want to know it.
