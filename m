From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: h-raylib: Raylib bindings for Haskell
Date: Mon, 31 Oct 2022 23:58:18 +0000
Message-ID: <197407.c1297829970@nixpkgs.nixlore.dev>
In-Reply-To: <197407@nixpkgs.nixlore.dev>
References: <197407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197407#issuecomment-1297829970
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, you can check for [PRs from the haskell-updates branch](https://github.com/nixos/nixpkgs/pulls?q=is%3Apr+is%3Aopen+head%3Ahaskell-updates). Currently there is no PR since we are taking a bit of a break until the openssl security update is done, since CI build time will be required for more important tasks during this time.

You can use `cabal2nix` to generate a nix expression for the version:

```console
> cabal2nix cabal://h-raylib-4.5.0.2
{ mkDerivation, base, c, lib, libGL, libX11, libXcursor, libXi
, libXinerama, libXrandr
}:
mkDerivation {
  pname = "h-raylib";
  version = "4.5.0.2";
  sha256 = "112dbb53ff8433ead7559d52d3ed8fcb9610c0e7c33fa423ac423a11bcc8b27b";
  libraryHaskellDepends = [ base ];
  librarySystemDepends = [
    c libGL libX11 libXcursor libXi libXinerama libXrandr
  ];
  description = "Raylib bindings for Haskell";
  license = lib.licenses.asl20;
}
```

Contrary to `hackage2nix` which generates the package set in nixpkgs it can't resolve the (system) libraries outside of `haskellPackages` (since they need to be passed at the outer, calling level), but the names that are generated seem to check out.
