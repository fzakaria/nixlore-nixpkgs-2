From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd initrd loads graphics driver too late
Date: Fri, 25 Nov 2022 12:35:59 +0000
Message-ID: <202846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202846
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd-based initrd parallelises the early boot process, which is good except that it removes the [ordering](https://github.com/NixOS/nixpkgs/blob/cdcd41104a3eee16aad805dda72f374d85048e86/nixos/modules/system/boot/stage-1-init.sh#L233-L259) between loading kernel modules (`systemd-modules-load.service`) and udev (`systemd-udevd.service`). This causes issues for me because my graphics driver (`amdgpu`) takes about 3 seconds to load, at which point:

1. the console font set by the `90-vconsole.rules` udev rule is reset to the default, and only reset correctly much later, when `reload-systemd-vconsole-setup.service` is pulled by `multi-user.target`;
2. as reported [here](https://github.com/NixOS/nixpkgs/issues/178345#issuecomment-1205053816), the console gets scrolled up a few lines while the LUKS password prompt stays floating in the middle of the screen. I don't know if this is a bug with amdgpu, Linux, systemd, or how to even begin troubleshooting it.

Setting

```nix
{ boot.initrd.systemd.services.systemd-udevd.after = [ "systemd-modules-load.service" ]; }
```

fixes both issues.

If this turns out to be the correct solution to this problem then it should be taken upstream, but I wanted to ask opinions here first.

There is also the alternative of considering issues 1 and 2 as *bugs* (with Linux? amdgpu?) and trying to fix them, which might take a long time.

cc @oxalica @ElvishJerricco @NickCao @lheckemann @dasJ

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202846
