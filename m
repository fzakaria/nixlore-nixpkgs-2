From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixosTests.nixos-test-driver: init
Date: Wed, 28 Sep 2022 09:44:34 +0000
Message-ID: <157161.rc982187411@nixpkgs.nixlore.dev>
In-Reply-To: <157161.patch.773ef3690c2e@nixpkgs.nixlore.dev>
References: <157161@nixpkgs.nixlore.dev> <157161.patch.773ef3690c2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157161#discussion_r982187411
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -52,16 +52,17 @@ rec {
> [...]
>      , passthru ? {}
>      , interactive ? false
> +    , testDriverEdit ? _: x: x
>    }:
>      let
>        # Reifies and correctly wraps the python test driver for
>        # the respective qemu version and with or without ocr support
> -      testDriver = pkgs.callPackage ./test-driver {

This file has been converted to modules in #191540.
Here's one way to change it to fit the new test's needs.

Turn the `testDriver` variable into an option (e.g. `makeTestDriver = mkOption { type = functionTo package; }`)

https://github.com/NixOS/nixpkgs/blob/7f0d934f9aa50d69336aec32fc90dada6d2d4459/nixos/lib/testing/driver.nix#L7

and then in `all-tests.nix`, use the `runTest` style invocation, so that you can make `nixos/tests/nixos-test-driver/default.nix` a module, which can set the new option, e.g.:

```nix
{ config, lib, /* vm os default */ pkgs, hostPkgs, ... }: {
  # ...
  makeTestDriver = lib.mkForce (import ./coverage-driver.nix);
}
```

We may also consider to remove the custom interface formed by the coverage driver parameters, and just pass the whole `config` instead.
