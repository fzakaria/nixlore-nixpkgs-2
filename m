From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: Add a NIX_LD_SO_CACHE environment variable to glibc
Date: Tue, 22 Aug 2023 16:27:54 +0000
Message-ID: <248777.c1688543156@nixpkgs.nixlore.dev>
In-Reply-To: <248777@nixpkgs.nixlore.dev>
References: <248777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248777#issuecomment-1688543156
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-ld` is a nice tool, but it does not solve [NixOS/nixpkgs#327854](https://github.com/NixOS/nixpkgs/issues/327854) , especially when a nix binary loads a shared library, which does not have `runpath`s to nix store.
> 
> Vanilla Python packages in manylinux2014 ABI do not have `runpath`s.

If you have a Nix-built binary which does not have its `RUNPATH` completely filled and set, there's a bigger problem here. The toolchain was not correctly set for success.

You have two worlds:

- Nix-built binaries: correct-by-construction, they have all their RUNPATH set properly.
- External binaries on NixOS: will read the FHS dynamic loader, with nix-ld, they will just work because nix-ld is exactly that: a compatibility FHS dynamic loader.

If you need more than this model, you have to explain why you are sitting in the "in-between" which is hard to control.

If by this, you mean running Nix's Python and mixing with manylinux2014 ABI binaries, hah, I would argue that the fact that it won't work by default, is a feature to me. Python PyPI is full of malware and wheels is an opaque binary format unreviewed by PyPA, NixOS is nice to thwart any attempt to run arbitrary code that I don't trust.

If folks want this model to work out of the box, I would urge them to build a second package set for those, I am definitely against them by default.
