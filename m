From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Raspberry Pi device tree overlays do not apply on 21.05
Date: Wed, 02 Jun 2021 09:59:04 +0000
Message-ID: <125354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125354
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In NixOS 21.05, the ``hardware.deviceTree.base`` option can no longer be used. After trying to do some research, I figured out that the lines that I was using successfully:

```
 hardware.deviceTree.enable = true;
 hardware.deviceTree.base = pkgs.device-tree_rpi;
 hardware.deviceTree.overlays = [ "${pkgs.device-tree_rpi.overlays}/rpi-poe.dtbo" ];
```

could be replaced with:
```
  hardware.deviceTree.enable = true;
  hardware.deviceTree.filter = "*rpi*.dtb";
  hardware.deviceTree.overlays = [ { name = "poe"; dtboFile = "${pkgs.device-tree_rpi.overlays}/rpi-poe.dtbo"; } ];
```

However this did not work, the device tree overlay is no longer applied.

I suppose this is a straightforward problem for who made the change. Could the documentation be updated to explain how to migrate from ``hardware.deviceTree.base`` ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125354
