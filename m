From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hardened NixOS profile renders external mouse and keyboard unusable
Date: Sat, 26 Feb 2022 13:04:53 +0000
Message-ID: <161964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161964
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After importing [hardened profile](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/profiles/hardened.nix), external USB connected trackball and keyboard are unusable.  The devices shows up in `lsusb` output but can not be powered up.  In dmesg the devices are disconnected after `mtpprobe: not a MTP device`.

Laptop built-in trackpad and keyboard are unaffected.  Can confirm that this issue is not related to the hardened kernel: disabling this profile and enabling hardened kernel alone can not reproduce this issue.

### Steps To Reproduce
Steps to reproduce the behavior:
1. On a laptop, enable hardened profile
2. Reboot, plug in keyboard
3. Not working.

### Expected behavior
A clear and concise description of what you expected to happen.

External input devices should be working.
### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@joachifm @emily
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161964
