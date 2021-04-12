From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module request: config.zswap
Date: Mon, 12 Apr 2021 17:19:49 +0000
Message-ID: <119244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119244
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
There is currently no specific modules for zswap, and people configure it semi-manually using `boot.kernelParams` and `boot.initrd.kernelModules`.
Having a NixOS module that enables and configures `zswap` would be convenient to users, and it would also make configuration more structural.


## Technical details
The current way to enable the `zswap` kernel feature is specifying the needed kernel parameters and kernel modules.
The following example is borrowed from #44901 by @ikervagyok :
```Nix
{config, pkgs, ...}:
{
  boot.kernelParams = [ "zswap.enabled=1" "zswap.compressor=lz4" "zswap.zpool=z3fold" ];
  boot.initrd.kernelModules = [ "lz4" "z3fold" ];
  # ...
}
```
The options may include
 - `zswap.enable`
 - `zswap.compressor`
 - `zswap.zpool`
 - etc.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119244
