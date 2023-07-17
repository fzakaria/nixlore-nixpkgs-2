From: "orowith2os" <orowith2os@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw-wayland-minecraft: init at unstable-2023-06-01
Date: Mon, 17 Jul 2023 10:37:13 +0000
Message-ID: <243950.rc1265166955@nixpkgs.nixlore.dev>
In-Reply-To: <243950.patch.c59dad9a74e3@nixpkgs.nixlore.dev>
References: <243950@nixpkgs.nixlore.dev> <243950.patch.c59dad9a74e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243950#discussion_r1265166955
X-GitHub-Login: orowith2os
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glfw/3.x-wayland-minecraft.nix b/pkgs/development/libraries/glfw/3.x-wayland-minecraft.nix
> @@ -0,0 +1,55 @@
> +{ stdenv, lib, fetchFromGitHub, fetchpatch2, cmake, extra-cmake-modules
> +, libGL, wayland, wayland-protocols, libxkbcommon, libdecor
> +}:

Remember to patch libdecor here, otherwise the GTK plugin will fail to load: https://github.com/flathub/org.prismlauncher.PrismLauncher/blob/master/patches/weird_libdecor.patch

You might also need a -git version.
