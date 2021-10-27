From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] treewide: fix cffi-related cross-compilation
Date: Wed, 27 Oct 2021 19:35:19 +0000
Message-ID: <142301.r791060389@nixpkgs.nixlore.dev>
In-Reply-To: <142301@nixpkgs.nixlore.dev>
References: <142301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142301#pullrequestreview-791060389
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't feel too qualified to give a go/no go for this python related PR, but in general I guess this is good.

I did test cairosvg by cross-compiling for aarch64-multiplatform (`nix-build -A pkgsCross.aarch64-multiplatform.python39Packages.cairosvg`), running `qemu-aarch64 <path/to/aarch64/python39> ./result/bin/.cairosvg-wrapped <example svg> -o aarch64.pdf`, which did produce a valid PDF.

So it seems like this does lead to cairosvg working properly when running through an emulator, giving good confidence that this is in the right direction. For the details, I'm not sure.
