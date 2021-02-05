From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [20.09] linux >= 5.4.94: No USB devices after suspend
Date: Fri, 05 Feb 2021 18:13:10 +0000
Message-ID: <112060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112060
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Since updating my linux kernel to 5.4.94 (nixos-version 20.09.2936.90cec09c364) I experienced my usb devices not working anymore after suspending my laptop (systemd's "hybrid-sleep" to be exact). Reconnecting them does not help. Kernel log contains messages specified under additional context.

Rebooting solves the issue. I've reverted back to a previous generation (nixos-version 20.09.2812.f18fbc33930) with Linux 5.4.93 for now which does not show this issue.

**To Reproduce**
Steps to reproduce the behavior:
1. Install linux kernel 5.4.94
2. Attach a usb mouse to machine
3. systemctl hybrid-sleep
4. Wake up machine
5. Cursor does not move when mouse is moved (USB devices disconnected)

**Expected behavior**
USB devices still usable after wakeup

**Screenshots**
None.

**Additional context**
```
Feb 05 11:54:35 Thinkmachine kernel: xhci_hcd 0000:00:14.0: Timeout while waiting for configure endpoint command
Feb 05 11:54:35 Thinkmachine kernel: usb 1-7: Not enough bandwidth for altsetting 0
Feb 05 11:54:35 Thinkmachine kernel: Bluetooth: hci0: setting interface failed (62)
Feb 05 11:54:35 Thinkmachine kernel: xhci_hcd 0000:00:14.0: xHCI host not responding to stop endpoint command.
Feb 05 11:54:35 Thinkmachine kernel: xhci_hcd 0000:00:14.0: xHCI host controller not responding, assume dead
Feb 05 11:54:35 Thinkmachine kernel: Bluetooth: hci0: urb 0000000069897947 failed to resubmit (22)
Feb 05 11:54:35 Thinkmachine kernel: Bluetooth: hci0: urb 0000000007ec994a failed to resubmit (22)
Feb 05 11:54:35 Thinkmachine kernel: Bluetooth: hci0: urb 0000000090450039 failed to resubmit (22)
Feb 05 11:54:35 Thinkmachine kernel: xhci_hcd 0000:00:14.0: HC died; cleaning up
```
**Notify maintainers**

@thoughtpolice

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.93, NixOS, 20.09.2812.f18fbc33930 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.2936.90cec09c364"`
 - channels(madmaurice): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: linux
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112060
