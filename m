From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 20.03: Kernelmodule `rtl8192eu` causes kernel panics during boot when using 5.x kernel
Date: Fri, 14 Aug 2020 19:46:17 +0000
Message-ID: <95448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95448
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When using any of the provided linux kernels that are 5.x, then there will be a Kernel panic on boot when the `rtl8192eu` module gets loaded. No WiFi possible once the system is booted.

When using one of the provided 4.x kernels, the system boots as expected.

**To Reproduce**

Have a WiFi card with an RTL-8192-EU chipset, and configure its usage like this:

```nix
boot.blacklistedKernelModules = [ "rtl8xxxu" ]; # Not sure if this really necessary, but at least on my system it was always loaded
boot.extraModulePackages = with config.boot.kernelPackages; [
  rtl8192eu
];
```

**Expected behavior**
System boots without a Kernelpanic and WiFi works even with 5.x Kernels

**Screenshots**
Not a screenshot, but full Kernelringbuffer of a boot I tried a couple of weeks ago and remembered to capture for a help thread in the discourse.

https://gitlab.com/snippets/1975107#LC1118 (Line on which the panic starts)

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Can't currently run this, as I the affected Laptop is physically dislocated, won't have access before monday.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95448
