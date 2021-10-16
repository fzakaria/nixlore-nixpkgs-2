From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] plasma5: 5.22.0 -> 5.23.1
Date: Sat, 16 Oct 2021 18:20:11 +0000
Message-ID: <139657.rc730295953@nixpkgs.nixlore.dev>
In-Reply-To: <139657.patch.a8e5e90b1a5d@nixpkgs.nixlore.dev>
References: <139657@nixpkgs.nixlore.dev> <139657.patch.a8e5e90b1a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139657#discussion_r730295953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/libkscreen/default.nix b/pkgs/desktops/plasma-5/libkscreen/default.nix
> @@ -1,13 +1,16 @@
> [...]
> +  libXrandr, qtx11extras
>  }:
>  
>  mkDerivation {
>    name = "libkscreen";
>    nativeBuildInputs = [ extra-cmake-modules ];
> -  buildInputs = [ kwayland libXrandr qtx11extras ];
> +  buildInputs = [ wayland-scanner kwayland plasma-wayland-protocols wayland libXrandr qtx11extras ];



Please remove the unused fetchpatch from inputs.
