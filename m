From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourage/prohibit inheriting from package sets in callPackage
Date: Wed, 25 Jan 2023 13:55:23 +0000
Message-ID: <204303.c1403662186@nixpkgs.nixlore.dev>
In-Reply-To: <204303@nixpkgs.nixlore.dev>
References: <204303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204303#issuecomment-1403662186
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think splicing should be removed, in favor of something more explicit or less leaky.

I have a rough idea of what I think should replace it (I may have mentioned this to @Ericson2314 already). I meant to write a longer proposal, but since we're having this discussion here's a summary:

* In the most common case, packages would take _two_ sets of arguments: `buildHost` stuff and `hostTarget` stuff. More complex packages could take even more sets of arguments.
  ```nix
  { lib
  , stdenv
  , cmake
  , sometool
  }:
  { libfoo
  , libbar
  }:
  stdenv.mkDerivation ...
  ```
  * Some sort of deep pattern matching in the nix language would help with this. Instead of multiple (easy to confuse) arguments, we could have
    ```nix
    { lib # ← could be in a "platformIndependent" set instead of top level
    , buildHost =
        { stdenv
        , cmake
        , sometool
        }
    , hostTarget =
        { libfoo
        , libbar
        }
    }:
    stdenv.mkDerivation ...
    ```
* `callPackage` would pass `buildHost` packages as first argument and `hostTarget` packages as second.
  * There could be a `callPackage` variant with more platform combinations (the nix extension mentioned above would avoid this)
* `buildInputs`, `nativeBuildInputs` etc would be merged into a single `inputs` argument (EDIT by @Artturin They can't be merged because hook offsets need them.)
* There would be an override function for each input set: `overrideBuildHost`, `overrideHostTarget`...
* Existing packages could be migrated gradually either by giving the new `callPackage` a different name, like `callPackageV2` or by making it detect when a package takes only a single attribute set.
