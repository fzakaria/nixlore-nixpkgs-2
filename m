From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R: command not found when building R program
Date: Thu, 12 Aug 2021 06:43:13 +0000
Message-ID: <132877.c897389581@nixpkgs.nixlore.dev>
In-Reply-To: <132877@nixpkgs.nixlore.dev>
References: <132877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132877#issuecomment-897389581
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not the maintainer, but I work with R in nixos and I have packaged up a few R github packages for my R environment. Unfortuately I don't use flakes yet.

I'm surprised that `final.rPackages.buildRPackage {` worked at all, I didn't think buildRPackage was returned by `callPackage ../development/r-modules` at the top level.

I have been including a snippet in any .nix file that builds an R package:
```
let

  buildRPackage = pkgs.callPackage <nixpkgs/nixpkgs/pkgs/development/r-modules/generic-builder.nix> {
    inherit R;
    inherit (pkgs.darwin.apple_sdk.frameworks) Cocoa Foundation;
    inherit (pkgs) gettext gfortran;
  };

in
```
For you, try including that in the `let` block here:
```
project-stats = let

      in
```
so it looks like
```
project-stats = let
  buildRPackage = pkgs.callPackage <nixpkgs/nixpkgs/pkgs/development/r-modules/generic-builder.nix> {
    inherit R;
    inherit (pkgs.darwin.apple_sdk.frameworks) Cocoa Foundation;
    inherit (pkgs) gettext gfortran;
  };
      in
buildRPackage {
