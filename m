From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Mon, 26 Apr 2021 14:42:03 +0000
Message-ID: <119942.c826891106@nixpkgs.nixlore.dev>
In-Reply-To: <119942@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#issuecomment-826891106
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what if i override a package and also test another package that depend on it in it's `passthru.tests`?

If you don't use `this` in a `tests` attribute, you're not testing the final package. In such a case you should override that package to use `this`. You could use `pkgs.extend` for this purpose.

> I don't have to manually specify something to be able to use $out in buildPhase, why do i have to for passthru.tests?

`$out` is a shell variable that only exists inside the derivation. When you write a test in a separate derivation, its `$out` will not equal the `$out` of the original derivation, so you'll need to use the Nix expression language to be able to reference it. Variables in the Nix expression are mostly lexically scoped and immutable, unlike bash's global-by-default mutable scope. The only exception is the `with` keyword, which is only a fallback for variable references that would be unresolvable otherwise.
