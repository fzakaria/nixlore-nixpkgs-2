From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgweather: enable introspection on cross builds
Date: Tue, 13 Aug 2024 18:02:19 +0000
Message-ID: <251956.rc1715713509@nixpkgs.nixlore.dev>
In-Reply-To: <251956@nixpkgs.nixlore.dev>
References: <251956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251956#discussion_r1715713509
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgweather/default.nix b/pkgs/development/libraries/libgweather/default.nix
> @@ -69,20 +70,27 @@ stdenv.mkDerivation rec {
>      "-Dc_args=-D_DARWIN_C_SOURCE"
>    ];
>  
> +  # ensure build-time scripts like gen_locations_variant.py use the build gobject types.
> +  env.GI_TYPELIB_PATH = "${lib.getLib buildPackages.glib}/lib/girepository-1.0";

:/ I think this is a bug exposed by the splitting of glib from gobject-introspection

In libraries it's fine to do this since there's no `wrapGAppsHook`

I tried the following but it didn't work

```
substituteInPlace data/meson.build --replace-fail \
  "env: nomalloc," \
  "env: nomalloc + ['GI_TYPELIB_PATH=${lib.getLib buildPackages.glib}/lib/girepository-1.0'],"
```
