From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildRustPackage: factor out setting up cargoBuildHook, add maturinBuildHook
Date: Sun, 28 Feb 2021 13:21:20 +0000
Message-ID: <112804.c787451363@nixpkgs.nixlore.dev>
In-Reply-To: <112804@nixpkgs.nixlore.dev>
References: <112804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112804#issuecomment-787451363
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a chance that this broke gnome-tour on master? When built via meson/ninja, it compiles resources (using `gnome.compile_resources`) before starting rust compilation (here's a link to the [relevant part of `src/meson.build`](https://gitlab.gnome.org/GNOME/gnome-tour/-/blob/master/src/meson.build#L64)), which then includes the generated file into a rust source using a macro (`include_bytes!`). On master, `cargoBuildHook` runs and builds the project before the resources are generated (i.e. ignoring the dependency), leading to a compilation failure. I believe this failure is currently a channel blocker.

Useful links:
* https://nix-cache.s3.amazonaws.com/log/swga9wvr79ki8mmwwyk4qxzra0isb1ka-gnome-tour-3.38.0.drv
* https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome-3/core/gnome-tour/default.nix#L51 (note that it uses `buildRustPackage` but does `buildPhase = null;`, which doesn't seem to have the desired effect anymore). 

cc @worldofpeace
