From: "fingolfin" <fingolfin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Wed, 19 Oct 2022 16:39:46 +0000
Message-ID: <192548.rc999705416@nixpkgs.nixlore.dev>
In-Reply-To: <192548.rc992824942@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev> <192548.rc992824942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r999705416
X-GitHub-Login: fingolfin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gap/default.nix b/pkgs/applications/science/math/gap/default.nix
> @@ -104,34 +123,25 @@ stdenv.mkDerivation rec {
> [...]
> -    # Install config.h, which is not currently handled by `make install-headers`
> -    cp gen/config.h "$out/include/gap"
> -
> -    mkdir -p "$out/bin" "$out/share/gap/"
> -
> -    echo "Copying files to target directory"
> -    cp -ar . "$out/share/gap/build-dir"
> +    # make install creates an empty pkg dir. make check requires a tst dir.

I finally had a chance to test this myself and unfortunately it doesn't work that way, because some tests want to access additional files in the `tst` directory and for this assume it is available in a GAP root... but you could still do this then:
```
$prefix/bin/gap --quitonbreak -l ";$srcdir" $srcdir/tst/testinstall.g
```
The `-l ";$srcdir"` option appends `$srcdir` to the list of GAP root paths, so that code trying things like `ReadGapRoot("tst/testinstall/MatrixObj/testmatobj.g")` still works
