From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: simpler, saner cross-compilation
Date: Sat, 22 Apr 2023 04:28:08 +0000
Message-ID: <227327.c1518505771@nixpkgs.nixlore.dev>
In-Reply-To: <227327@nixpkgs.nixlore.dev>
References: <227327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227327#issuecomment-1518505771
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another solution to the `.override` problem, which is a bit more radical but fits really well with this change, is @roberth's idea of always using `mkDerivation(finalAttrs:` style and making `deps` a passed-through attribute of every derivation.  Then `.override` goes away, because you can do what it does using `.overrideAttrs` (I see this as a massive benefit).

The example below is copied from [this issue](https://github.com/nixpkgs-architecture/issues/issues/8) below the text "instead it could look like" since I can't seem to link directly to that example:

```nix
pkgs:

pkgs.stdenv.mkDerivation (self: {
  # deps here is a "local" variable, not passed to builtins.mkDerivation
  deps = {
    inherit (pkgs) pkg1 pkg2;
  };
  buildInputs = [ self.deps.pkg1 self.deps.pkg2 ];
})
```

The "let `.overrideAttrs` subsume `.override`" idea seems to have undergone further development but the above was the most recent version that didn't require modules.

In the context of getting rid of splicing, this would mean `pkgs` being an attrset-of-packagesets (`pkgs.onBuild`, `pkgs.onHostForTarget`, etc plus two special exceptions: `lib` and `stdenv`), and what I call `deps` in the first comment of this issue being renamed to something like `inputs` (there is still only one such attribute -- no more `buildInputs`/`nativeBuildInputs`/etc).  So something approximately like:

```nix
pkgs:

pkgs.stdenv.mkDerivation (self: {
  # deps here is a "local" variable, not passed to builtins.mkDerivation
  deps = {
    inherit (pkgs.onBuild) cmake makeWrapper;
    inherit (pkgs.onBuildForHost) gfortran;
    inherit (pkgs.onHost) openssl;
  };
  inputs = with self.deps; [ cmake makeWrapper gfortran openssl ];
})
```

With splicing gone and `buildInputs`/`nativeBuildInputs`/`depsFooBar` combined into `inputs`, this raises the question of whether `mkDerivation` can simply default to:

```nix
  inputs = builtins.attrValues self.deps;
```

I think it can, which means we can drop the `inputs = ...;` line except in very unusual situations.  This is an added bonus, because it is very tempting to use `with deps` in `inputs` (as I did above) which can lead to unexpected results during treewide changes because `with` clauses have their own separate lexical scoping.
