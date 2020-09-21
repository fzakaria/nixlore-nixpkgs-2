From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Improved module errors
Date: Mon, 21 Sep 2020 16:35:04 +0000
Message-ID: <98155.c696230224@nixpkgs.nixlore.dev>
In-Reply-To: <98155@nixpkgs.nixlore.dev>
References: <98155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98155#issuecomment-696230224
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes since last revision:
- The [`toPretty` improvement PR](https://github.com/NixOS/nixpkgs/pull/97133) is merged now. I rebased this PR on top of it. With it, the values are now printed on multiple lines, and derivations and functions use `<derivation ..>` and `<function ..>` instead of δ and λ
- Values for error display are now evaluated with `builtins.tryEval`. If evaluation fails, no value is displayed
- The pretty printed value is now limited to 5 lines only. If there's more than 5 lines, a `...` is printed
- The `readOnly` error message now doesn't show the module-internal `_type` attributes and co.
- The error format is slightly updated: The value is now printed on a new line from the start if it has multiple lines

As an example showcasing all of this, the error you get when you set the `system.requiredKernelConfig` option to have `readOnly = true` is
```
error: The option `system.requiredKernelConfig' is read-only, but it's set multiple times. Definition values:
- In `/home/infinisil/src/nixpkgs/nixos/modules/system/boot/kernel.nix': [ ]
- In `/home/infinisil/src/nixpkgs/nixos/modules/virtualisation/xen-dom0.nix'
- In `/home/infinisil/src/nixpkgs/nixos/modules/system/boot/systemd.nix':
    [
      {
        assertion = <function>;
        configLine = "CONFIG_DEVTMPFS=y";
        message = "CONFIG_DEVTMPFS is not enabled!";
    ...
- In `/home/infinisil/src/nixpkgs/nixos/modules/system/boot/stage-1.nix':
    [
      {
        assertion = <function>;
        configLine = "CONFIG_TMPFS=y";
        message = "CONFIG_TMPFS is not yes!";
    ...
- In `/home/infinisil/src/nixpkgs/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix'
- In `/home/infinisil/src/nixpkgs/nixos/modules/system/boot/kernel.nix':
    [
      {
        assertion = <function>;
        configLine = "CONFIG_MODULES=y";
        message = "CONFIG_MODULES is not yes!";
    ...
- In `/home/infinisil/src/nixpkgs/nixos/modules/services/hardware/udev.nix':
    [
      {
        assertion = <function>;
        configLine = "CONFIG_UNIX=y";
        message = "CONFIG_UNIX is not enabled!";
    ...
- In `/home/infinisil/src/nixpkgs/nixos/modules/programs/systemtap.nix'
- In `/home/infinisil/src/nixpkgs/nixos/modules/programs/criu.nix'
- In `/home/infinisil/src/nixpkgs/nixos/modules/hardware/video/amdgpu-pro.nix'
- In `/home/infinisil/src/nixpkgs/nixos/modules/config/zram.nix'
- In `/home/infinisil/src/nixpkgs/nixos/modules/config/swap.nix'
```
