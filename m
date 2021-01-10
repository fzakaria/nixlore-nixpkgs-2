From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pythonPackages.*: Disable various checkPhases with zero tests run, libgda: Fix building with newest mysql, vtk_{7,8}: Fix compiling
Date: Sun, 10 Jan 2021 12:41:28 +0000
Message-ID: <108799.rc554561841@nixpkgs.nixlore.dev>
In-Reply-To: <108799.patch.694a3766d6ff@nixpkgs.nixlore.dev>
References: <108799@nixpkgs.nixlore.dev> <108799.patch.694a3766d6ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108799#discussion_r554561841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16673,13 +16673,15 @@ in
> [...]
>      inherit (darwin) libobjc;
>      inherit (darwin.apple_sdk.libs) xpc;
>      inherit (darwin.apple_sdk.frameworks) Cocoa CoreServices DiskArbitration
>                                            IOKit CFNetwork Security ApplicationServices
>                                            CoreText IOSurface ImageIO OpenGL GLUT;
>    };
>    vtk_8 = libsForQt515.callPackage ../development/libraries/vtk/8.x.nix {
> +    stdenv = gcc9Stdenv;

There are no releases for a year for 8.X and there is probably no fix with gcc10 and I couldn't find a branch for it.
