From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mold can't find libstdc++.so.6
Date: Wed, 23 Aug 2023 11:03:13 +0000
Message-ID: <250898.c1689759875@nixpkgs.nixlore.dev>
In-Reply-To: <250898@nixpkgs.nixlore.dev>
References: <250898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250898#issuecomment-1689759875
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `nixpkgs` it's not enough using direct linker like `mold` or `ld.mold` ELF file: they never inject `RUNPATH`s on their own, which is a requirement to get binaries running. You need to wrap them into https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/bintools-wrapper/ld-wrapper.sh

https://github.com/NixOS/nixpkgs/issues/242816 has some hints on how to do it.
