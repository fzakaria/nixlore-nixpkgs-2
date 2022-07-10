From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canon-cups-ufr2: fix libdir pointing to bindir, little format
Date: Sun, 10 Jul 2022 16:30:04 +0000
Message-ID: <180164.rc917418070@nixpkgs.nixlore.dev>
In-Reply-To: <180164.patch.4d6eacab55e0@nixpkgs.nixlore.dev>
References: <180164@nixpkgs.nixlore.dev> <180164.patch.4d6eacab55e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180164#discussion_r917418070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/canon/default.nix b/pkgs/misc/cups/drivers/canon/default.nix
> @@ -46,31 +45,31 @@ let
> [...]
> -    (cd $sourceRoot; sed -i "/CNGPLPDIR/d" cnrdrvcups-lb-${version}/Makefile)
> -    (cd $sourceRoot; patchShebangs cnrdrvcups-lb-${version})
> +    (
> +      cd $sourceRoot
> +      tar -xzf Sources/cnrdrvcups-lb-${version}-1.tar.gz
> +      sed -ie "s@_prefix=/usr@_prefix=$out@" cnrdrvcups-common-${version}/allgen.sh
> +      sed -ie "s@_libdir=/usr/lib@_libdir=$out/lib@" cnrdrvcups-common-${version}/allgen.sh
> +      sed -ie "s@_bindir=/usr/bin@_bindir=$out/bin@" cnrdrvcups-common-${version}/allgen.sh

In this line there is the important change. git locally shows that very clear but github isn't.
