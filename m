From: "MaxGabriel" <MaxGabriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell geos package doesn't build/marked broken
Date: Fri, 18 Dec 2020 22:54:40 +0000
Message-ID: <107178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107178
X-GitHub-Login: MaxGabriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(This is a mix of a package request/bug report. Sorry, wasn't sure what the right issue template to choose was)

## Issue description

The haskell package `geos` is marked broken, and it looks like how it's handling the `geos_c` dependency wouldn't work:

```
  "geos" = callPackage
    ({ mkDerivation, base, bytestring, cassava, geos_c, hspec, mtl
     , transformers, vector
     }:
     mkDerivation {
       pname = "geos";
       version = "0.4.1";
       sha256 = "1b6dp3vzp8jpgdzkqzfyjk8n26w8jb06adp77qzfbjmik0lw8b03";
       libraryHaskellDepends = [
         base bytestring mtl transformers vector
       ];
       librarySystemDepends = [ geos_c ];
       testHaskellDepends = [
         base bytestring cassava hspec mtl transformers vector
       ];
       testSystemDepends = [ geos_c ];
       description = "Bindings for GEOS";
       license = stdenv.lib.licenses.mit;
       hydraPlatforms = stdenv.lib.platforms.none;
       broken = true;
     }) {geos_c = null;};
```

I'm guessing this should depend on the `geos` package in nixpkgs?

I've confirmed the package builds locally and that tests pass:

```
git clone https://github.com/ewestern/geos
cd geos
stack test
```

### Steps to reproduce

Mark the `geos` package unbroken and attempt to build it.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
~/D/M/h/mercury-web-backend> nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                    17:52:32
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.2`
 - channels(maximiliantagher): `"nixpkgs-20.03pre207249.7e8454fb856"`
 - nixpkgs: `/Users/maximiliantagher/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107178
