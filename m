From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Mon, 24 Jul 2023 15:45:05 +0000
Message-ID: <231951.c1648167612@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#issuecomment-1648167612
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > So the linkers for:
> > build=x86_64-unknown-gnu-linux
> > host=x86_64-unknown-gnu-linux
> > target=x86_64-unknown--uefi
> > will be, e.g. build=gcc cc-wrapped, host=llvm cc-wrapped, target=llvm's cc-wrapped, which all uses ld under the hood, which won't work for my purposes here.
> 
> Hrm, I need more information.... there isn't just one "llvm's cc-wrapped" -- it's specific to the `targetPlatform`. Could you restate this using top-level attrnames? Is `hostPlatform.stdenv.cc == targetPlatform.stdenv.cc`? It shouldn't be.
> 
> Note that you can _re-wrap_ a compiler (see `wrapCC` in `all-packages.nix`).
> 
> **But first, let's step back a bit:** I suggested earlier that you could do this without adding a UEFI triple to `examples.nix`. I still think that's possible, but I should have warned you that it's much harder that way. Also I made that suggestion before #235230 was ready; back then I was much more nervous about adding new triples because we had nothing checking whether we were diverging from upstream or not.
> 
> Let's try this the easy way first:
> 
> 1. add an entry for your platform to `examples.nix`
>    
>    * give it a `config` triple; I recommend `x86_64-w64-mingw32abiuefi` (which `gnu-config` accepts!)
>    * you will need to add logic to `rustc.nix`'s Rosetta Stone to explain to it that the Nixpkgs/`gnu-config` triple `x86_64-w64-mingw32abiuefi` maps to the Rust/LLVM triple `x86_64-uefi` (or whatever they are using).  We've had a Rosetta Stone in Rust for a long time; one more entry is not a crisis.
> 2. Now you should have `hostPlatform != targetPlatform`, and more importantly, `hostPlatform.ld-wrapper != targetPlatform.ld-wrapper`.  Now you're free to add `uefi`-specific hackery to the `targetPlatform` linker.  Stuff like giving it [a flavored linker](https://github.com/NixOS/nixpkgs/pull/231960#issuecomment-1633216984) is easy now.
> 3. Get everything working as `pkgsCross.x86_64-w64-mingw32abiuefi.lanzaboote-stub`
> 4. Then, I can show you how to do this without creating a new `targetPlatform` (i.e. by just re-wrapping the linker)
> 
> Does this sound like a plan?

OK, thank you for helping, though, now, this *is working*, certainly with hacky ways all around, I will put comment which will express themselves as doubts and question and looking for advice to how make this clean.
