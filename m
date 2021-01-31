From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: overrideAttrs on kernel derivation loses passthru values
Date: Sun, 31 Jan 2021 23:00:04 +0000
Message-ID: <111504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111504
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

There is an oddity with how the kernel derivations react when `overrideAttrs` is used with them. Some `passthru` values are lost, namely `features` and `commonStructuredConfig`.

In turn, this makes customizing them harder than expected. These values are used in the NixOS modules.

**To Reproduce**

Using `overrideAttrs`, the `passthru` value given to the function does not hold all values found on the derivation's own passthru.

Details:

 - https://gist.github.com/samueldr/5cb327043a2f451edb5b38175eb07c73
``` nix
let
  kernel = pkgs.linux_latest;
  overriddenKernel = kernel.overrideAttrs({ passthru ? {}, ... }: {
    passthru = passthru // {
      world = "y'all";
    };
  });
in
  /* ok   */ assert kernel ? features;
  /* ok   */ assert kernel ? commonStructuredConfig;
  /* fail */ assert overriddenKernel ? features;
  /* fail */ assert overriddenKernel ? commonStructuredConfig;
```
**Expected behavior**

Values in `passthru` on the derivation should all be present in the `overrideAttrs` call.

**Workaround**
``` nix
let
  kernel = pkgs.linux_latest;
  overriddenKernel = kernel.overrideAttrs({ passthru ? {}, ... }: {
    passthru = kernel.passthru // { # <- use the derivation rather than the param
      world = "y'all";
    };
  });
in
```
**Additional context**

 - https://gist.github.com/samueldr/5cb327043a2f451edb5b38175eb07c73

And where I suspect this is coming from:

 - https://github.com/NixOS/nixpkgs/blob/21a2aebf314c385ac44c09492c76c31f846ae3e3/pkgs/os-specific/linux/kernel/generic.nix#L179-L187

This is can be observed against 891f607d5301d6730cb1f9dcf3618bcb1ab7f10e, and is an evaluation issue. No builds happened.

The linked gist contains a full reproduction.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111504
