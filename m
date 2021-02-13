From: "yangm97" <yangm97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia xorg segmentation fault
Date: Sat, 13 Feb 2021 18:38:11 +0000
Message-ID: <113025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113025
X-GitHub-Login: yangm97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
xorg segfaults and will not come back.

**To Reproduce**
Steps to reproduce the behavior:
1. have a nvidia gpu
2. use xorg
3. let the display sleep (?)

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
The first symptom was the display not waking up, judging by the logs timestamp, it appears to have locked up around when the display is supposed to sleep. I'm using xmonad.

When this happens, `/bin/X` pins a cpu core (100%).
```
Feb 12 23:16:49 yan-desktop xserver-wrapper[1172]: (II) UnloadModule: "evdev"
Feb 13 06:01:20 yan-desktop xserver-wrapper[1172]: (EE) NVIDIA(GPU-0): WAIT (2, 8, 0x8000, 0x00006a40, 0x00006b60)
Feb 13 06:01:27 yan-desktop xserver-wrapper[1172]: (EE) NVIDIA(GPU-0): WAIT (1, 8, 0x8000, 0x00006a40, 0x00006b60)
Feb 13 06:01:30 yan-desktop xserver-wrapper[1172]: (EE) NVIDIA(GPU-0): WAIT (2, 8, 0x8000, 0x00006a40, 0x00006bd8)
Feb 13 06:01:37 yan-desktop xserver-wrapper[1172]: (EE) NVIDIA(GPU-0): WAIT (1, 8, 0x8000, 0x00006a40, 0x00006bd8)
Feb 13 06:15:41 yan-desktop xserver-wrapper[1172]: (EE) NVIDIA(GPU-0): WAIT (2, 8, 0x8000, 0x00006a40, 0x00006be0)
Feb 13 06:15:48 yan-desktop xserver-wrapper[1172]: (EE) NVIDIA(GPU-0): WAIT (1, 8, 0x8000, 0x00006a40, 0x00006be0)
Feb 13 06:15:51 yan-desktop xserver-wrapper[1172]: (EE) NVIDIA(GPU-0): WAIT (2, 8, 0x8000, 0x00006a40, 0x00006be8)
Feb 13 06:15:58 yan-desktop xserver-wrapper[1172]: (EE) NVIDIA(GPU-0): WAIT (1, 8, 0x8000, 0x00006a40, 0x00006be8)
Feb 13 06:20:14 yan-desktop xserver-wrapper[1172]: (EE)
Feb 13 06:20:14 yan-desktop xserver-wrapper[1172]: (EE) Backtrace:
Feb 13 06:20:14 yan-desktop xserver-wrapper[1172]: (EE) 0: /nix/store/9hzf53n2sd5y4d5ffbkwa8h4axg47b11-xorg-server-1.20.10/bin/X (OsSigHandler+0x28) [0x59c4e8]
Feb 13 06:20:14 yan-desktop xserver-wrapper[1172]: (EE) 1: /nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libpthread.so.0 (funlockfile+0x50) [0x7f2e00437ee0]
Feb 13 06:20:14 yan-desktop xserver-wrapper[1172]: (EE) 2: /nix/store/m58x86rhn28ni63v4k1qp3bw1ap16xbk-nvidia-x11-455.38-5.4.87-bin/lib/xorg/modules/drivers/nvidia_drv.so (nvidiaAddDrawableHandler+0x74e88) [0x7f2dff2ec108]
Feb 13 06:20:14 yan-desktop xserver-wrapper[1172]: (EE) 3: /nix/store/m58x86rhn28ni63v4k1qp3bw1ap16xbk-nvidia-x11-455.38-5.4.87-bin/lib/xorg/modules/drivers/nvidia_drv.so (nvidiaAddDrawableHandler+0x7e7cd) [0x7f2dff2f5a4d]
Feb 13 06:20:14 yan-desktop xserver-wrapper[1172]: (EE) 4: /nix/store/m58x86rhn28ni63v4k1qp3bw1ap16xbk-nvidia-x11-455.38-5.4.87-bin/lib/xorg/modules/drivers/nvidia_drv.so (nvidiaAddDrawableHandler+0x8317e) [0x7f2dff2fa3fe]
Feb 13 06:20:14 yan-desktop xserver-wrapper[1172]: (EE) 5: /nix/store/m58x86rhn28ni63v4k1qp3bw1ap16xbk-nvidia-x11-455.38-5.4.87-bin/lib/xorg/modules/drivers/nvidia_drv.so (nvidiaAddDrawableHandler+0x81e90) [0x7f2dff2f9110]
Feb 13 06:20:14 yan-desktop xserver-wrapper[1172]: (EE) 6: /nix/store/m58x86rhn28ni63v4k1qp3bw1ap16xbk-nvidia-x11-455.38-5.4.87-bin/lib/xorg/modules/drivers/nvidia_drv.so (nvidiaAddDrawableHandler+0x835b1) [0x7f2dff2fa831]
Feb 13 06:20:14 yan-desktop xserver-wrapper[1172]: (EE) 7: /nix/store/m58x86rhn28ni63v4k1qp3bw1ap16xbk-nvidia-x11-455.38-5.4.87-bin/lib/xorg/modules/drivers/nvidia_drv.so (nvidiaAddDrawableHandler+0x69b52) [0x7f2dff2e0dd2]
Feb 13 06:20:14 yan-desktop xserver-wrapper[1172]: (EE) 8: /nix/store/m58x86rhn28ni63v4k1qp3bw1ap16xbk-nvidia-x11-455.38-5.4.87-bin/lib/xorg/modules/drivers/nvidia_drv.so (nvidiaAddDrawableHandler+0x470a90) [0x7f2dff6e7d10]
Feb 13 06:20:14 yan-desktop xserver-wrapper[1172]: (EE)
Feb 13 06:20:14 yan-desktop xserver-wrapper[1172]: (EE) Segmentation fault at address 0x7c
Feb 13 06:20:14 yan-desktop xserver-wrapper[1172]: (EE)
Feb 13 06:20:14 yan-desktop xserver-wrapper[1172]: Fatal server error:
Feb 13 06:20:14 yan-desktop xserver-wrapper[1172]: (EE) Caught signal 11 (Segmentation fault). Server aborting
Feb 13 06:20:14 yan-desktop xserver-wrapper[1172]: (EE)
Feb 13 06:20:14 yan-desktop xserver-wrapper[1172]: (EE)
Feb 13 06:20:14 yan-desktop xserver-wrapper[1172]: Please consult the The X.Org Foundation support
Feb 13 06:20:14 yan-desktop xserver-wrapper[1172]:          at http://wiki.x.org
Feb 13 06:20:14 yan-desktop xserver-wrapper[1172]:  for help.
Feb 13 06:20:14 yan-desktop xserver-wrapper[1172]: (EE) Please also check the log file at "/dev/null" for additional information.
Feb 13 06:20:14 yan-desktop xserver-wrapper[1172]: (EE)
Feb 13 06:20:24 yan-desktop xserver-wrapper[1172]: (EE) NVIDIA(GPU-0): WAIT (2, 8, 0x8000, 0x00006a40, 0x00006c04)
Feb 13 06:20:31 yan-desktop xserver-wrapper[1172]: (EE) NVIDIA(GPU-0): WAIT (1, 8, 0x8000, 0x00006a40, 0x00006c04)
Feb 13 06:20:34 yan-desktop xserver-wrapper[1172]: (EE) NVIDIA(GPU-0): WAIT (2, 8, 0x8000, 0x00006a40, 0x00006c48)
Feb 13 06:20:41 yan-desktop xserver-wrapper[1172]: (EE) NVIDIA(GPU-0): WAIT (1, 8, 0x8000, 0x00006a40, 0x00006c48)
Feb 13 06:20:44 yan-desktop xserver-wrapper[1172]: (EE) NVIDIA(GPU-0): WAIT (2, 8, 0x8000, 0x00006a40, 0x00006c50)
Feb 13 06:20:51 yan-desktop xserver-wrapper[1172]: (EE) NVIDIA(GPU-0): WAIT (1, 8, 0x8000, 0x00006a40, 0x00006c50)
```
**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.87, NixOS, 20.09.2538.0cfd08f4881 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.2538.0cfd08f4881"`
 - channels(yan): `"home-manager-20.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113025
