From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: fix cross compilation to linux
Date: Sun, 28 May 2023 10:16:31 +0000
Message-ID: <234402.rc1208493229@nixpkgs.nixlore.dev>
In-Reply-To: <234402.rc1208103725@nixpkgs.nixlore.dev>
References: <234402@nixpkgs.nixlore.dev> <234402.rc1208103725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234402#discussion_r1208493229
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/lz4/default.nix b/pkgs/tools/compression/lz4/default.nix
> @@ -38,6 +38,7 @@ stdenv.mkDerivation rec {
>    ]
>      # TODO make full dictionary
>      ++ lib.optional stdenv.hostPlatform.isMinGW "TARGET_OS=MINGW"
> +    ++ lib.optional (stdenv.buildPlatform != stdenv.hostPlatform && stdenv.hostPlatform.isLinux) "TARGET_OS=Linux"

Surprisingly, this actually works (tested with `nix build .#legacyPackages.x86_64-darwin.pkgsCross.aarch64-darwin.lz4`). It doesn't work the other way around though (`nix build .#legacyPackages.aarch64-darwin.pkgsCross.x86_64-darwin.lz4`). But this is unnecessary anyway with Rosetta `x86_64` emulation.
