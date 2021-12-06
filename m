From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: armTrustedFirmwareRK3399 (misc/arm-trusted-firmware/default.nix): incorrect license, should be unfreeRedistributable
Date: Mon, 06 Dec 2021 06:17:03 +0000
Message-ID: <148890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148890
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[arm-trusted-firmware has the wrong license](https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/arm-trusted-firmware/default.nix#L53) when built for RK3399.

[This file](https://github.com/ARM-software/arm-trusted-firmware/blob/master/plat/rockchip/rk3399/drivers/dp/hdcp.bin) is a binary with no source code.  **This is not peripheral firmware** (lib.licenses.unfreeRedistributableFirmware) -- the binary file in this package is code that runs on the main CPU (at a privilege level even higher than the kernel or hypervisor!).

Although the name implies that it ostensibly has something to do with HDCP, there is no way to verify that it does not perform other functions.  It is also impossible to audit it for security to ensure that it cannot be exploited.  Remember, this code runs on the main CPU in EL3, above the kernel.

One possible resolution is to excise the blob from the firmware, like [vinceb does in this patch](https://gitlab.com/vicencb/kevinboot/-/blob/master/atf.patch)

### Steps To Reproduce
Steps to reproduce the behavior:

nix-env -iA armTrustedFirmwareRK3399

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148890
