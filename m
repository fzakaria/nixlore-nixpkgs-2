From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.{ghcWithPackages, ghcWithHoogle}: make overrideable
Date: Tue, 14 Dec 2021 13:22:10 +0000
Message-ID: <146770.c993533966@nixpkgs.nixlore.dev>
In-Reply-To: <146770@nixpkgs.nixlore.dev>
References: <146770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146770#issuecomment-993533966
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit more detailed writeup concerning the how and why of this change, as asked for by @cdepillabout:

Basically, this allows to use `override` on `ghcWithHoogle` and `ghcWithPackages` as you'd expect from nixpkgs in general. The main benefit of this is that you can now add LLVM to a shell environment even if the used GHC is compiled without `useLLVM` enabled by using `ghcWithPackages.override { useLLVM = true; }`. It is then possible to use `-fllvm` which is sometimes useful when there's a bug in the native codegen backend, but LLVM works as expected.

To allow for this the following changes were made:

* Change our custom `callPackage` wrapper (which adds `overrideScope`) to deal properly with functions by converting them into a functor set and appending the `override*` attributes.
* Refactor `withPackages` so that it is no longer a wrapper function around `with-packages-wrapper.nix`, but instead this file does everything. This is crucial because the wrapper function hides the overrides from the user. For this, `with-packages-wrapper.nix` now takes the `selectPackages` function and the full `haskellPackages` as an input.
* Move the hoogle wrapper functionality into `with-packages-wrapper.nix` as well, so `ghcWithHoogle` doesn't have to be a wrapper function that hides the overrides. For this the hoogle wrapper `hoogle.nix` is also exposed as its own attribute `hoogleWithPackages` which can be used and overridden independently (a nice bonus).
