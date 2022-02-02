From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stage 1 initrd has grown in size
Date: Wed, 02 Feb 2022 19:27:42 +0000
Message-ID: <157887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157887
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Currently initrd takes 277 Mb on my machine. Looking at `du` output the main reason for this is inclusion of complete `linux-firmware` package. This wasn't the case before; with old generations my ramdisks only took 28 Mb.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nixos-rebuild boot/switch` with latest unstable;
2. `ls -la /boot/EFI/nixos`

### Expected behavior
Ramdisks take <30 Mb.

### Additional context
Need to research this further; no idea about possible reasons. I don't see any changes to `makeModulesClosure` or stage 1 which could trigger this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157887
