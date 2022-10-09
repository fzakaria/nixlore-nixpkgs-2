From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Sun, 09 Oct 2022 20:13:42 +0000
Message-ID: <192548.rc990834115@nixpkgs.nixlore.dev>
In-Reply-To: <192548.rc982988067@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev> <192548.rc982988067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r990834115
X-GitHub-Login: collares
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

The `install-headers` symlink was fine, I just got confused by the fact that `make install` errored out right after running `ln`. The problem ended up being the (now fixed) dev docs issue, but I forgot to revisit this afterwards. So nothing needed to be done here. Sorry for the noise!
