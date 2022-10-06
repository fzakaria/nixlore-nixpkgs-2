From: "fingolfin" <fingolfin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Thu, 06 Oct 2022 23:22:02 +0000
Message-ID: <192548.rc989553282@nixpkgs.nixlore.dev>
In-Reply-To: <192548.rc982988067@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev> <192548.rc982988067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r989553282
X-GitHub-Login: fingolfin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gap/default.nix b/pkgs/applications/science/math/gap/default.nix
> @@ -104,34 +118,34 @@ stdenv.mkDerivation rec {
> [...]
> +    rm -r "$out/share/gap/pkg"
> +    cp -ar pkg tst "$out/share/gap"
>  
> -    echo "Copying files to target directory"
> -    cp -ar . "$out/share/gap/build-dir"
> +    # install-bin creates a symlink pointing to /build/gap-X.Y.Z to support
> +    # packages which include "src/compiled.h". we just remove the
> +    # symlink, but if anyone complains we can copy the full build dir.

A bunch of packages still do `#include "src/compiled.h"`. They won't compile when built against an installed GAP unless this symlink is present (or of course alternatively a copy of the files in a `src` subdir). I've been working on getting packages to resolve this, but I am not sure it'll be ready in time for 4.12.1
