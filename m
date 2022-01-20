From: "torgeirsh" <torgeirsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unexpected dependencies when building docker image
Date: Thu, 20 Jan 2022 19:43:00 +0000
Message-ID: <155924.c1017859265@nixpkgs.nixlore.dev>
In-Reply-To: <155924@nixpkgs.nixlore.dev>
References: <155924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155924#issuecomment-1017859265
X-GitHub-Login: torgeirsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a great explanation, and I could verify that deleting the library is the only necessary change to default.nix:
```
let
    nixpkgs = import (fetchTarball https://github.com/nixos/nixpkgs/archive/21.11.tar.gz) { };
in
    nixpkgs.haskell.lib.overrideCabal (nixpkgs.haskellPackages.callCabal2nix "test" ./. { }) (drv: {
        postFixup = drv.postFixup or "" + "rm -rf $out/lib";
    })
```
It makes me wonder if there's a way to not include the library to begin with. Libraries in cabal files are [internal](https://cabal.readthedocs.io/en/latest/cabal-package.html#sublibs) if they're named, but using the name "lib" in my example didn't prevent it from being included. Is that perhaps a bug in how Nix builds cabal projects?
