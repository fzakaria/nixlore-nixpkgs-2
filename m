From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.debugpy: add aarch64-linux compile flags
Date: Tue, 30 Nov 2021 23:39:14 +0000
Message-ID: <148069.rc759744417@nixpkgs.nixlore.dev>
In-Reply-To: <148069.rc759737687@nixpkgs.nixlore.dev>
References: <148069@nixpkgs.nixlore.dev> <148069.rc759737687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148069#discussion_r759744417
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/debugpy/default.nix b/pkgs/development/python-modules/debugpy/default.nix
> @@ -59,6 +59,7 @@ buildPythonPackage rec {
>      ${stdenv.cc}/bin/c++ linux_and_mac/attach.cpp -Ilinux_and_mac -fPIC -nostartfiles ${{
>        "x86_64-linux"   = "-shared -m64 -o attach_linux_amd64.so";
>        "i686-linux"     = "-shared -m32 -o attach_linux_x86.so";
> +      "aarch64-linux"  = "-shared -o attach_linux_arm64.so";

I would be happy to add them for consistency if you prefer, though! The valid options for `-march` when I run it under qemu (via `nix-build -A python39Packages.debugpy --argstr system aarch64-linux`, after enabling binfmt emulation with `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];`) are `armv8-a armv8.1-a armv8.2-a armv8.3-a armv8.4-a armv8.5-a native`. `-arch` does not seem to be supported, failing with `g++: error: unrecognized command line option ‘-arch’; did you mean ‘-march=’?`.
