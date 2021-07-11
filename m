From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP]: initrd: Use systemd
Date: Sun, 11 Jul 2021 19:16:10 +0000
Message-ID: <120015.rc667524500@nixpkgs.nixlore.dev>
In-Reply-To: <120015.rc667426253@nixpkgs.nixlore.dev>
References: <120015@nixpkgs.nixlore.dev> <120015.rc667426253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120015#discussion_r667524500
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/make-initrd-ng.nix b/pkgs/build-support/kernel/make-initrd-ng.nix
> @@ -0,0 +1,79 @@
> [...]
> +{ stdenvNoCC, perl, cpio, ubootTools, lib, pkgsBuildHost, makeInitrdNGTool, patchelf, runCommand, glibc, strip-nondeterminism
> +# Name of the derivation (not of the resulting file!)
> +, name ? "initrd"
> +
> +# Program used to compress the cpio archive; use "cat" for no compression.
> +# This can also be a function which takes a package set and returns the path to the compressor,
> +# such as `pkgs: "${pkgs.lzop}/bin/lzop"`.
> +, compressor ? "gzip"

Just copying this: https://github.com/NixOS/nixpkgs/blob/14df81c809e950da1c7356984abf0ff367a94136/pkgs/build-support/kernel/make-initrd.nix#L28
