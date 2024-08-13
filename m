From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgweather: enable introspection on cross builds
Date: Tue, 13 Aug 2024 22:18:45 +0000
Message-ID: <251956.rc1716005276@nixpkgs.nixlore.dev>
In-Reply-To: <251956.rc1715713509@nixpkgs.nixlore.dev>
References: <251956@nixpkgs.nixlore.dev> <251956.rc1715713509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251956#discussion_r1716005276
X-GitHub-Login: uninsane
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

we could take inspiration from `patchShebangs --build`, and implement `wrapGApp --build`, then call that manually from here?

----
this `GI_TYPELIB_PATH` bit isn't so intrusive, but it will become a real problem once we tackle gtk apps using `blueprint-compiler`, which AFAICT need a build-time copy of _every_ runtime GIR file, unless we emulate the blueprint compiler itself.
