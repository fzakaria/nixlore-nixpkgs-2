From: "fingolfin" <fingolfin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Tue, 11 Oct 2022 22:23:07 +0000
Message-ID: <192548.rc992824942@nixpkgs.nixlore.dev>
In-Reply-To: <192548.patch.90eca1d362df@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev> <192548.patch.90eca1d362df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r992824942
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

So you install the `tst` files just so that you can run the test suite? Isn't that overkill? Or do you consider it desirable to install test suites? What others packages do that (e.g. for `git` itself, I don't think I've ever seen its test suite being installed alongside `git` itself).
