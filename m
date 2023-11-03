From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Fri, 03 Nov 2023 22:21:03 +0000
Message-ID: <234651.c1793183130@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-1793183130
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this PR still seems to big, it adds 4 new functions to `lib.customisation`, each of which supposedly with its own use case. I'd like to see this split into the smallest possible change that makes sense on its own.

I could drop the currently-unused `lib.applyToOverridableWithCustomName` to (slightly) ease the workload.

`lib.applyToOverridable` was originally inlined inside the `lib.extendMkDerivationModified` implementation. I abstracted out the logic and make it a separated function to increase the granularity of test cases. Now `lib.extendMkDerivationModified` is simply a composition of `lib.extendMkDerivation` and `lib.applyToOverridable`, i.e.

```nix
extendMkDerivationModified = modify: mkDerivationBase: impl: rattr:
  lib.applyToOverridable modify (lib.extendMkDerivation mkDerivationBase impl rattr);
```

The main factor that makes this PR so big is that it
1. Introduces `lib.extendMkDerivation` and `lib.extendMkDerivationModified`, which involves
    - Defining `lib.applyToOverridable`
    - Defining `lib.extendMkDerivation`
    - Defining `lib.extendMkDerivationModified` as their composition.
2. Makes `buildPython*` support fixed-points argumnets, which involves
    - Making `lib.makeOverridable` supports fixed-point arguments.
    - Making `makeOverridablePythonAttrs` in `python-packages-base.nix` supports fixed-point arguments.
     - Fixing `makeOverridablePythonAttrs` to make it play well with `overrideAttrs` to prepare for the (possible) gradual deprecation of `overridePythonAttrs`.
     - Making `buildPython*` support fixed-point arguments with `lib.extendMkDerivationModified`.
     - Converting two python packages `pyspread` and `input-remapper` to fixed-point argument style to demonstrate and and test the new feature.

The purpose to include the `buildPython*` changes in this PR is to demonstrate the usage of `lib.extendMkDerivation[Modified]`, otherwise they would have become another PR.
