From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Fri, 29 Sep 2023 19:52:08 +0000
Message-ID: <231951.c1741407327@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#issuecomment-1741407327
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I generally don't like pkgs useing imports of Nixpkgs, either directly or via `pkgsCross`, but this is one of the rarer more valid use-cases for it? We aren't trying to get at the build/host/target platform (package sets we already have due to bootstrapping), but get to a package set for a whole other platform (`$cpu-unknown-uefi`) that is not part of the bootstrapping chain (really, braid).

It would be nice nice if the combining of package sets is delayed as much as possible; for example it would be cool if only the NixOS module needed the UEFI package set, not the Nixpkgs pkgs, but I do not know if that is feasible.

Having a proper UEFI support in `lib.systems` is good in any case; we shouldn't just use it for this, we should also use it for other firmware projects too (Coreboot?).
