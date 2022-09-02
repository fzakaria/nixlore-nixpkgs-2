From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: 1 dependencies of derivation '/nix/store/6ca96cgyld0zpa3knanmwab2z444c5i1-git-annex-10.20220724.drv' failed to build
Date: Fri, 02 Sep 2022 13:45:15 +0000
Message-ID: <189296.c1235525035@nixpkgs.nixlore.dev>
In-Reply-To: <189296@nixpkgs.nixlore.dev>
References: <189296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189296#issuecomment-1235525035
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so, a test is failing for `pkgs.haskellPackages.bsb-http-chunked`

upstream: https://hackage.haskell.org/package/bsb-http-chunked

nixpkgs: development/haskell-modules/hackage-packages.nix

```nix
{
  "bsb-http-chunked" = callPackage
    ({ mkDerivation, attoparsec, base, blaze-builder, bytestring
     , deepseq, doctest, gauge, hedgehog, semigroups, tasty
     , tasty-hedgehog, tasty-hunit
     }:
     mkDerivation {
       pname = "bsb-http-chunked";
       version = "0.0.0.4";
       sha256 = "0z0f18yc6zlwh29c6175ivfcin325lvi4irpvv0n3cmq7vi0k0ql";
       revision = "3";
       editedCabalFile = "15hg352id2f4x0dnvv47bdiz6gv5hp5a2mki9yzmhc7ajpk31mdd";
       libraryHaskellDepends = [ base bytestring ];
       testHaskellDepends = [
         attoparsec base blaze-builder bytestring doctest hedgehog tasty
         tasty-hedgehog tasty-hunit
       ];
       benchmarkHaskellDepends = [
         base blaze-builder bytestring deepseq gauge semigroups
       ];
       description = "Chunked HTTP transfer encoding for bytestring builders";
       license = lib.licenses.bsd3;
     }) {};
```
