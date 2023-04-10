From: "tlaurion" <tlaurion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bring gnat6 back
Date: Mon, 10 Apr 2023 16:25:59 +0000
Message-ID: <225191.c1502026121@nixpkgs.nixlore.dev>
In-Reply-To: <225191@nixpkgs.nixlore.dev>
References: <225191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225191#issuecomment-1502026121
X-GitHub-Login: tlaurion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding some background notes on why this is so badly needed.

Gnat requires to be built from older versions. Gnat is required to build coreboot's libgfxinit, that is, native graphic initialization, providing firmware based text console or framebuffer.

Coreboot buildstack is cross-built, per coreboot version, from host's buildstack to provide per version reproducible bootblock, ramstage, romstage etc. It is possible to build directly from any toolchain (corrboot config option exists) but that is far from being recommended and is really fragile. 

For one to be able to build coreboot's buikdstack dependable gnat, host buildstack needs to provide older version of gnat to be built. Under Heads, the host buildstack is also used to build musl-cross-make, which is then used to build all other linux libraires and binaries (Heads modules).

So without gnat6, coreboot 4.11 platforms for which a configuration requires gnat (libgfxinit) will fail to produce rom. Newer coreboot crossbuilt buildstack would succeed being built from NixOS today, but older ones won't build. Older buildstacks are only needed to build newer cross-compiled buildstacks.

NixOS already builds coreboot buildstack for newer coreboot versions (4.16+ if I recall well) but older and freer platforms having been dropped by coreboot (kgpe-d16, kcma-d8) under 4.11 won't cross compile on NixOS without gnat6.

Can't wait to see this merged and starting to collaborate on building reproducible docker images and recipes to build on top of other Linux OS, dodging other reproducibility issues linked to having so many Linux host tools being moving targets and have the same ROMs built for same Heads commit 10 years from now.
