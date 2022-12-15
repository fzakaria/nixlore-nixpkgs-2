From: "benjaminedwardwebb" <benjaminedwardwebb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: add package
Date: Thu, 15 Dec 2022 22:57:32 +0000
Message-ID: <200977.rc1050217628@nixpkgs.nixlore.dev>
In-Reply-To: <200977.rc1050073334@nixpkgs.nixlore.dev>
References: <200977@nixpkgs.nixlore.dev> <200977.rc1050073334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200977#discussion_r1050217628
X-GitHub-Login: benjaminedwardwebb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dmenu-rs/default.nix b/pkgs/applications/misc/dmenu-rs/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +    cp -r --no-preserve=mod "$NIX_BUILD_TOP/cargo-vendor-dir/xcb-0.8.2/." "$NIX_BUILD_TOP/cargo-vendor-dir/xcb-0.8.2-readwrite"
> +    unlink "$NIX_BUILD_TOP/cargo-vendor-dir/xcb-0.8.2"
> +    mv "$NIX_BUILD_TOP/cargo-vendor-dir/xcb-0.8.2-readwrite" "$NIX_BUILD_TOP/cargo-vendor-dir/xcb-0.8.2"
> +
> +    runHook postPatch
> +  '';
> +
> +  postPatch = ''

OK. I've moved everything over into `postPatch`.

But, any guidance on what is a good definition of a patch is / what should generally go in `patchPhase`?

Should it only be applying `.patch` files? Or any change to the project's source code? Any change to the project's build? Any change to the project's dependencies' source code or build?

I guess what this `patchPhase` was doing was

  - changing the project's build code (`config.mk` and copying in `Cargo.lock`)
  - subtly changing a vendored dependency so that it can be written to, without actually altering any of that dependency's source code or build code

So if we drew the line at "patches are things that alter a project's source code (but not necessarily build code)" then it seems like it makes sense to keep it all out of `patchPhase`.

Probably there's no hard rule but just trying to get a feel for what is what in nixpkgs.
