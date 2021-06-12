From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A headless librsvg so servers/clis don't depend on NixOS environment.noXlibs
Date: Sat, 12 Jun 2021 11:32:57 +0000
Message-ID: <126611.c860040772@nixpkgs.nixlore.dev>
In-Reply-To: <126611@nixpkgs.nixlore.dev>
References: <126611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126611#issuecomment-860040772
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alternative would be putting cairo typelib into a separate output as mentioned in [#34080 (comment)](https://github.com/NixOS/nixpkgs/issues/34080#issuecomment-359175920)

I've played around a bit with adding a few `_minimal` (or `_headless` I guess) variant of packages, but got stuck on `gobject-introspection`, oddly. It's odd, because this is a low-level package that contains a "registry" of high-level interface files for libraries like `cairo`. This makes very little sense architecturally; those files should be packaged with those libraries instead.

For cairo specifically this is a problem because we create a reference to our cairo package as well. I could still override this cairo to a headless version of the package, but then we need a `gobject-introspection_headless` and I'd have to "infect" a bunch of other packages with a `_headless` variant.

So this problem has two potential solutions.

a. We keep using `_headless` variants and we improve the `gobject-introspection` situation so the number of `_headless` variants can be limited.
b. We avoid `_headless` and create a headless package set in a top-level attribute, like we did for `pkgsStatic`. We can move the `environment.noXlibs` overlay to Nixpkgs for this. This will impact evaluation performance, because we need to construct the nixpkgs fixpoint one more time and the derivations that are equivalent in these overlays need to be constructed in memory twice. It does solve an otherwise messy problem though, so it may be worth the (small?) performance hit. #29135
