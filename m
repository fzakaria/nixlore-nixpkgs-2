From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release-cross.nix: fix cross bootstrap tools eval
Date: Mon, 27 Jun 2022 23:25:30 +0000
Message-ID: <176901.c1168031239@nixpkgs.nixlore.dev>
In-Reply-To: <176901@nixpkgs.nixlore.dev>
References: <176901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176901#issuecomment-1168031239
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit late to the discussion here, but...

> I don't really like `pkgsCross` in general -- it is very gross it is _part_ of the package set and not some out of band convenience.

Does this dislike extend to `pkgs.buildPackages`?

I always thought of `pkgs: pkgs.pkgsCross._` as the [right inverses](https://en.wikipedia.org/wiki/Left_inverse_function#Right_inverses) of `pkgs: pkgs.buildPackages`.

> I get very nervous about platform enumeration happening for no good reason

Manually-coded enumeration bothers me too.  Unfortunately because so much software needs [Rosetta Stones](https://github.com/NixOS/nixpkgs/commit/9e4ba681fddd06b0d84048e3b512f86ce9f8131d) we can't really avoid having a manual enumeration for each of the four non-vendor components of a multiarch tuple: cpu-and-mode, kernel, libc, abi.  Would it still make you nervous if `lib.getAttrs (pkgs.pkgsCross)` were defined as the product of those lists (possibly filtered to remove nonsense combinations)?

Unfortunately nix doesn't have a [high-precedence postfix function application operator](https://gitlab.haskell.org/ghc/ghc/-/wikis/records/declared-overloaded-record-fields/dot-postfix).  If people have to write `(pkgsCross "awesome-platform").myPackage` they may resort to torches and pitchforks... so it might be hard to avoid some kind of enumeration since the set of attributes in an attrset must be finite.
