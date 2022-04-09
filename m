From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_[staging]_linux.stdenv:_gcc=5F10_=E2=86=92_gcc?= =?utf-8?q?=5F11?=
Date: Sat, 09 Apr 2022 08:45:48 +0000
Message-ID: <165732.rc846602319@nixpkgs.nixlore.dev>
In-Reply-To: <165732.patch.5267c0e20ed4@nixpkgs.nixlore.dev>
References: <165732@nixpkgs.nixlore.dev> <165732.patch.5267c0e20ed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165732#discussion_r846602319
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

Why add yet another exception instead of changing the default 10 below?
