From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] haskellPackages.hackage-db: 2.1.0 -> 2.1.2
Date: Thu, 15 Jul 2021 01:33:40 +0000
Message-ID: <130214.c880320270@nixpkgs.nixlore.dev>
In-Reply-To: <130214@nixpkgs.nixlore.dev>
References: <130214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130214#issuecomment-880320270
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks alright to me.

However, when reviewing this I tried to make sure that the example from https://github.com/NixOS/cabal2nix/issues/501 is actually failing on `release-21.05`.  It doesn't look like it is failing.

Here's what I did:

```console
$ cd nixpkgs/
$ git fetch
$ git checkout release-21.05
$ nix-shell -I nixpkgs=./. -p cabal2nix
$ cabal2nix --version
cabal2nix 2.17.0
$ cabal2nix cabal://postgresql-simple-0.6.4
{ mkDerivation, aeson, attoparsec, base, base16-bytestring
, bytestring, bytestring-builder, case-insensitive, containers
, cryptohash-md5, filepath, hashable, HUnit, inspection-testing
, lib, Only, postgresql-libpq, scientific, tasty, tasty-golden
, tasty-hunit, template-haskell, text, time-compat, transformers
, uuid-types, vector
}:
mkDerivation {
  pname = "postgresql-simple";
  version = "0.6.4";
  sha256 = "6d90394203ea3aa27cae4492569ab14bf175cd2d30112e565ffb92dbe95ce267";
  revision = "2";
  editedCabalFile = "1kwjlj0bsc1yd4dgfc0ydawq9acfjlf0bymwc830dryp16wpj9zv";
  libraryHaskellDepends = [
    aeson attoparsec base bytestring bytestring-builder
    case-insensitive containers hashable Only postgresql-libpq
    scientific template-haskell text time-compat transformers
    uuid-types vector
  ];
  testHaskellDepends = [
    aeson base base16-bytestring bytestring case-insensitive containers
    cryptohash-md5 filepath HUnit inspection-testing postgresql-libpq
    tasty tasty-golden tasty-hunit text time-compat vector
  ];
  benchmarkHaskellDepends = [ base vector ];
  description = "Mid-Level PostgreSQL client library";
  license = lib.licenses.bsd3;
}
```

Although I guess this is to be expected, since https://github.com/NixOS/cabal2nix/issues/501 mentions that it works in `release-21.05`.

@sternenseemann Does this really need to be backported?  Or, is there some package that I can confirm `cabal2nix` fails without this bump to `hackage-db`?
