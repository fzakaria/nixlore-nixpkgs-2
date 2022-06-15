From: "tervis-unikie" <tervis-unikie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtc: fix static building on aarch64
Date: Wed, 15 Jun 2022 18:18:17 +0000
Message-ID: <174266.c1156786617@nixpkgs.nixlore.dev>
In-Reply-To: <174266@nixpkgs.nixlore.dev>
References: <174266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174266#issuecomment-1156786617
X-GitHub-Login: tervis-unikie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this work for you? 
I added STATIC_BUILD environment variable to control this feature instead of scanning for the -static in CFLAGS.
Probably this broke earlier because of version change, earlier patch wouldn't apply on version 1.6.1.

Successfully built:
nix-build https://github.com/NixOS/nixpkgs/tarball/pull/174266/head -A pkgsCross.aarch64-multiplatform-musl.pkgsStatic.dtc
nix-build https://github.com/NixOS/nixpkgs/tarball/pull/174266/head -A pkgsCross.aarch64-multiplatform-musl.dtc
nix-build https://github.com/NixOS/nixpkgs/tarball/pull/174266/head -A pkgs.dtc
on a x86_64

Note that static building on x86 will fail for some other reason, not because of this patch.
