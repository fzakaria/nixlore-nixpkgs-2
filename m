From: "fingolfin" <fingolfin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Fri, 28 Oct 2022 21:53:49 +0000
Message-ID: <192548.rc1008523832@nixpkgs.nixlore.dev>
In-Reply-To: <192548.rc992824942@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev> <192548.rc992824942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r1008523832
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

Sure, it's not urgent.

BTW regarding space, you could `gzip` some data files esp. in large packages, too reduce this a bit. E.g. for the [termux package](https://github.com/termux/termux-packages/pull/12555) I suggested something like this to them:
```
	# To get them to be small enough, could gzip them in place
 	# (GAP transparently allows read access to those)
 	gzip -n pkg/primgrp/data/*.g
 	gzip -n pkg/transgrp/data/*.grp
 	gzip -n -f pkg/smallgrp/id*/*.*
 	gzip -n -f pkg/smallgrp/small*/*.*
```
This was only for the required packages primgrp, transgrp, smallgrp; it could be applied to more (e.g. `irredsol/data/*.grp`, `ctbllib/data/*.tbl`, `sglppow/lib/3hoch8/rank*`). I will also look into modifying at least those three packages to ship with pre-compressed files. (I've also used `-9` / `--best` in the past but mostly the savings don't seem to justify the slow performance. YMMV)
