From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_[staging]_linux.stdenv:_gcc=5F10_=E2=86=92_gcc?= =?utf-8?q?=5F11?=
Date: Sun, 10 Apr 2022 08:15:55 +0000
Message-ID: <165732.rc846736381@nixpkgs.nixlore.dev>
In-Reply-To: <165732.rc846602319@nixpkgs.nixlore.dev>
References: <165732@nixpkgs.nixlore.dev> <165732.rc846602319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165732#discussion_r846736381
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12137,6 +12138,7 @@ with pkgs;
>        num =
>          if (with stdenv.targetPlatform; isVc4 || libc == "relibc") then 6
>          else if (stdenv.targetPlatform.isAarch64 && stdenv.isDarwin) then 11
> +        else if (stdenv.targetPlatform.isx86_64 && stdenv.isLinux) then 11

I've tested `x86_64-darwin` and it seems ok: https://github.com/NixOS/nixpkgs/pull/168093. Unfortunately it times out on ofborg.
