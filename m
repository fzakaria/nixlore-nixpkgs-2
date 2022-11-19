From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix splicing in overrideAttrs
Date: Sat, 19 Nov 2022 03:29:15 +0000
Message-ID: <201734.c1320777878@nixpkgs.nixlore.dev>
In-Reply-To: <201734@nixpkgs.nixlore.dev>
References: <201734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201734#issuecomment-1320777878
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @roberth!!

This test passes
```nix
let
  pkgs = ((builtins.getFlake (toString ./.)).legacyPackages.${builtins.currentSystem});
  pkgsCross = pkgs.pkgsCross.aarch64-multiplatform.__splicedPackages;
  lib = pkgs.lib;
  test = let
    pythonInNativeBuildInputs = lib.elemAt pkgsCross.python3Packages.xpybutil.nativeBuildInputs 0;
    overridenAttr = pkgsCross.hello.overrideAttrs (_: { something = "hello"; });
    #overridenAttr = (pkgsCross.hello.overrideAttrs (previousAttrs: { something = "hello"; })) // { __spliced = { buildHost = { something = "hello"; }; };};
  in {
    shouldBeNative = pythonInNativeBuildInputs.stdenv.hostPlatform.system == "x86_64-linux";
    notCrossOverriden = pkgs.hello.overrideAttrs (_: _: { passthru = { o = "works"; }; });
    inherit overridenAttr;
    overridenAttrShouldHaveSpliced = overridenAttr ? __spliced;
    overridenAttrShouldHaveSplicedAndSomething = if overridenAttr ? __spliced then overridenAttr.something == overridenAttr.__spliced.buildHost.something else false;

  };
in
  assert test.shouldBeNative == true;
  assert test.overridenAttrShouldHaveSpliced == true;
  assert test.overridenAttrShouldHaveSplicedAndSomething == true;
  assert test.notCrossOverriden.o == "works";
  test
```
