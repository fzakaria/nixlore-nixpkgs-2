From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.mingw32.stdenv.cc provides slightly incomplete linking environment: `cannot find -lmcfgthread`
Date: Fri, 17 Jun 2022 21:16:41 +0000
Message-ID: <156343.c1159231848@nixpkgs.nixlore.dev>
In-Reply-To: <156343@nixpkgs.nixlore.dev>
References: <156343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156343#issuecomment-1159231848
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not? There might be no other alternative if one wants 5 cross-compilers simultaneously in a single derivation (or more realistically two: 32-bit and 64-bit mingw at the same time).

I personally like to install native compiler and a bunch of cross-compilers system-wide so my `./configure --build=... --host=... && make` just works without nix shells on simple projects. I install native compiler as `gcc_latest`. I'd say `pkgsCross.mingw32.stdenv.cc` should do exactly the same thing.
