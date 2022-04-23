From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_[staging]_linux.stdenv:_gcc=5F10_=E2=86=92_gcc?= =?utf-8?q?=5F11?=
Date: Sat, 23 Apr 2022 05:24:57 +0000
Message-ID: <165732.rc856845540@nixpkgs.nixlore.dev>
In-Reply-To: <165732.rc846602319@nixpkgs.nixlore.dev>
References: <165732@nixpkgs.nixlore.dev> <165732.rc846602319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165732#discussion_r856845540
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12137,6 +12138,7 @@ with pkgs;
>        num =
>          if (with stdenv.targetPlatform; isVc4 || libc == "relibc") then 6
>          else if (stdenv.targetPlatform.isAarch64 && stdenv.isDarwin) then 11
> +        else if (stdenv.targetPlatform.isx86_64 && stdenv.isLinux) then 11

OK, `wine` wouldn't build if I switched i686 to gcc11 as well, with errors during `mingw-w64-i686-w64-mingw32-9.0.0.drv`, and aarch64-linux WIP is separate in #167726.  So I guess the rest of the mess will remain for now.
