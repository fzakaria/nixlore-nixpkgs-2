From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: fix build on aarch64-linux
Date: Tue, 29 Nov 2022 06:04:53 +0000
Message-ID: <203267.rc1034332563@nixpkgs.nixlore.dev>
In-Reply-To: <203267.patch.8a9251cf5c82@nixpkgs.nixlore.dev>
References: <203267@nixpkgs.nixlore.dev> <203267.patch.8a9251cf5c82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203267#discussion_r1034332563
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36275,6 +36275,8 @@ with pkgs;
>    root = callPackage ../applications/science/misc/root {
>      python = python3;
>      inherit (darwin.apple_sdk.frameworks) Cocoa CoreSymbolication OpenGL;
> +    # https://github.com/NixOS/nixpkgs/issues/201254
> +    stdenv = if (stdenv.isLinux && stdenv.isAarch64) then gcc11Stdenv else stdenv;

```suggestion
    stdenv = if stdenv.isLinux && stdenv.isAarch64 && stdenv.cc.isGNU then gcc11Stdenv else stdenv;
```
