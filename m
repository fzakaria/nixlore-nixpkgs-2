From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 2.1.2 -> 2.2.0
Date: Tue, 29 Nov 2022 06:40:59 +0000
Message-ID: <203547.c1330155570@nixpkgs.nixlore.dev>
In-Reply-To: <203547@nixpkgs.nixlore.dev>
References: <203547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203547#issuecomment-1330155570
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I amended slightly to change out `speex` for `speexdsp` because that seems to be what we really want. I confirmed that it still compiles and runs fine on x86_64-linux with that change.

@jpotier, I don't have an aarch64-linux system, but I did try cross-compiling just now with `NIXPKGS_ALLOW_UNFREE=1 nix-build . -A pkgsCross.aarch64-multiplatform.vcv-rack` in the nixpkgs repo root directory. What happened in my case was that compilation failed because of a known issue with the derivation for `glib`: #201994. If your PineBook build was failing on the same error about `xsltproc` being unavailable when compiling `glib`, hopefully the fixes for that issue that are already waiting to be merged into Nixpkgs will help. Otherwise, maybe when that has been fixed I can rebase my commit and try to cross-compile again to figure out what the actual cause of the issue is.
