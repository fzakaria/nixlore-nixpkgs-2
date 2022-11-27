From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: fix build on aarch64-linux
Date: Sun, 27 Nov 2022 19:51:06 +0000
Message-ID: <203267.rc1033000660@nixpkgs.nixlore.dev>
In-Reply-To: <203267.rc1032993842@nixpkgs.nixlore.dev>
References: <203267@nixpkgs.nixlore.dev> <203267.rc1032993842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203267#discussion_r1033000660
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36275,6 +36275,7 @@ with pkgs;
>    root = callPackage ../applications/science/misc/root {
>      python = python3;
>      inherit (darwin.apple_sdk.frameworks) Cocoa CoreSymbolication OpenGL;
> +    stdenv = if stdenv.isLinux then gcc11Stdenv else stdenv;

Also if you could leave a comment on what error this fixes?
