From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Wed, 12 Oct 2022 16:59:34 +0000
Message-ID: <192548.rc993705264@nixpkgs.nixlore.dev>
In-Reply-To: <192548.rc992824942@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev> <192548.rc992824942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r993705264
X-GitHub-Login: collares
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

That's a good point! Nix packages often include wrappers to compensate for the non-FHS directory structure used by Nix, and we create a wrapper analogous to `gap.sh` (in `bin/gap`) to make sure `-l` gets passed in and GAP can find its files (to illustrate the non-FHS thing, the current wrapper for GAP 4.11 is located at `/nix/store/n9gvcx1v1lwwcax8m8p6qzwmnk1fb67m-gap-4.11.1/bin/gap` on my machine). Nix's GAP package insists on running tests with the installed version of GAP instead of the build dir version, I can only assume this caught a wrapper issue in the past.

I definitely think this is worth revisiting now that `make install` exists, but I'd like feedback from @timokau, who I believe was the maintainer who designed the current test structure in #53037, before changing this to make sure I'm not missing some key fact.
