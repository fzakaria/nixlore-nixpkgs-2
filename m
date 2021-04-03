From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: Add a "bin" and "dev" output
Date: Sat, 03 Apr 2021 13:40:59 +0000
Message-ID: <118406.rc606666279@nixpkgs.nixlore.dev>
In-Reply-To: <118406.patch.6a30a601c7df@nixpkgs.nixlore.dev>
References: <118406@nixpkgs.nixlore.dev> <118406.patch.6a30a601c7df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118406#discussion_r606666279
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17687,6 +17687,7 @@ in
>    wavpack = callPackage ../development/libraries/wavpack { };
>  
>    wayland = callPackage ../development/libraries/wayland { };
> +  wayland-scanner = wayland.bin;

This is optional btw. I think that alias makes sense but apparently only Gentoo packages it that way: https://repology.org/project/wayland-scanner/versions

We could also drop this part and continue adding `wayland` to `nativeBuildInputs` or even create an independent `wayland-scanner` package that only builds the binary and let `wayland` only build the libs (but this should break a lot of existing packages...).
