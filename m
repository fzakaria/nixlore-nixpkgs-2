From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsx86Darwin: init
Date: Mon, 17 Oct 2022 23:07:51 +0000
Message-ID: <161657.c1281611242@nixpkgs.nixlore.dev>
In-Reply-To: <161657@nixpkgs.nixlore.dev>
References: <161657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161657#issuecomment-1281611242
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see what you mean, but then it's very important that the name reflects this behaviour: I wouldn't expect a package set called `pkgsx86Darwin` to contain `aarch64-darwin` packages at all. Also note that attribute sets that fall back to a default behaviour are a bit unintuitive to use: for example see `darwin.apple_sdk_11_0.stdenv`, it falls back to regular stdenv on non-darwin systems, but it's always used guarded by a condition so the code is more intuitive, avoiding the fallback. So even though the package set might be usable on `x86_64-darwin`, it might be unintuitive to do so.

Another possible issue I can think of for mixed architecture package sets is the architecture of the inputs of the derivations: for example if an `x86_64` derivation uses another derivation as an input because it's going to invoke the dependency's binaries, then you'd want the dependency to use `aarch64` if possible, but if it's going to use the dependency's libraries, you might want `x86_64` (at least I don't think you can `dlopen` an `aarch64` library from a `x86_64` process using rosetta).
