From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell builds do not always build/source test dependencies
Date: Fri, 20 Nov 2020 17:50:17 +0000
Message-ID: <104349.c731313723@nixpkgs.nixlore.dev>
In-Reply-To: <104349@nixpkgs.nixlore.dev>
References: <104349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104349#issuecomment-731313723
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First off thanks for getting around to this so quickly, and I appreciate all of the elucidation in this thread (and elsewhere)!

Having slept on it, I think what I _really_ want (and what might be more generally useful) is closer to what @expipiplus1 is saying (https://github.com/NixOS/nixpkgs/issues/104349#issuecomment-731154475).

Specifically, it seems like there should be some attributes for the fake package that's used to construct the shell environment which allow us to include these sorts of other dependencies irrespective to `doCheck` (etc.).

---

It seems reasonable that local developers would want Nix to manage all of their dependencies (i.e. `cabal test`, `cabal bench`, and `cabal run` shouldn't have to access Hackage at all).

However it _also_ seems reasonable that the compilation/inclusion of these dependencies in the `nix-shell`'s exposed `pkgdb` isn't coupled with whether or not the test/bench suite is actually run when the environment is constructed. It's often very useful to drop into a `cabal repl` (or even plain `ghci`) session to muck around with some dependencies that are used within the project, even if I don't intend to build it at all.

---

The counterargument to the behavior described above is that changing `mkDerivation` is cache-invalidating, and I imagine most people are either pulling from the Nix binary cache or some hosted build cache fed from a CI process (which can probably run test/benchmark suites without issue).

Does that make sense, and do you know if there's a way that the Haskell build framework could be updated to support this kind of exposure?
