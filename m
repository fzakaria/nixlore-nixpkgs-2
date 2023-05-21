From: "zopsicle" <zopsicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mingw cross-compiler is broken when invoked outside of nix
Date: Sun, 21 May 2023 11:34:24 +0000
Message-ID: <144126.c1556155998@nixpkgs.nixlore.dev>
In-Reply-To: <144126@nixpkgs.nixlore.dev>
References: <144126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144126#issuecomment-1556155998
X-GitHub-Login: zopsicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependency on MCF Gthread is not only a problem with MinGW itself, but also with programs built using MinGW that link with `${pkgsCross.mingwW64.buildPackages.gcc.cc}/x86_64-w64-mingw32/lib/libstdc++.a`. They need to be run with `mcfgthread-12.dll` in `WINEPATH` otherwise they won’t work.
