From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Revive FreeBSD stdenv
Date: Tue, 12 Sep 2023 23:55:18 +0000
Message-ID: <254801.rc1323773675@nixpkgs.nixlore.dev>
In-Reply-To: <254801.patch.d6336fb09f54@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev> <254801.patch.d6336fb09f54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801#discussion_r1323773675
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17650,12 +17652,12 @@ with pkgs;
>      , libc ? if stdenv.targetPlatform != stdenv.hostPlatform then libcCross else stdenv.cc.libc
>      , ...
>      } @ extraArgs:
> -      callPackage ../build-support/bintools-wrapper (let self = {
> +      callPackage ../build-support/bintools-wrapper (let self = rec {

self was already filling the role of rec but better.
