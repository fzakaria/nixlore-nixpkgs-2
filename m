From: "torgeirsh" <torgeirsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unexpected dependencies when building docker image
Date: Thu, 20 Jan 2022 12:39:50 +0000
Message-ID: <155924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155924
X-GitHub-Login: torgeirsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the following default.nix:
```
let
    nixpkgs = import (fetchTarball https://github.com/nixos/nixpkgs/archive/21.11.tar.gz) {};
in
    nixpkgs.haskellPackages.callCabal2nix "test" ./. {}
```
And test.cabal looks like this:
```
cabal-version: 1.12

name: test
version: 0.1.0.0

library lib
    exposed-modules: Lib
    build-depends: base

executable test
    main-is: Main.hs
    build-depends: base, lib
```
Then I use docker.nix to build a docker image:
```
let
    nixpkgs = import (fetchTarball https://github.com/nixos/nixpkgs/archive/21.11.tar.gz) {};
in nixpkgs.dockerTools.buildLayeredImage {
    name = "test";
    contents = import ./default.nix;
}
```
The resulting docker image is almost 400 MB, and contains ghc, gcc, documentation, and so on. However, if I remove the library from the cabal file, the resulting docker image is only 14 MB, and doesn't contain anything superfluous. I guess that when the cabal file contains a library, it becomes part of the build result, and since a library isn't useful on its own, it depends on ghc? However, I don't want to make the library available, it's only for building the executable. How can I get a lean docker image without a build environment, while keeping the library structure of the cabal project?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155924
