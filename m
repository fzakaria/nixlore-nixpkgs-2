From: "justin-sleep" <justin-sleep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Integrated keyboard doesn't work on Braswell device
Date: Wed, 27 Oct 2021 20:33:25 +0000
Message-ID: <143223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143223
X-GitHub-Login: justin-sleep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The integrated keyboard on my Acer Chromebook R11 does not work with NixOS' Linux kernel.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run NixOS on an Acer Chromebook R11, from either a live USB or installation.

### Expected behavior
The integrated keyboard should work.

### Additional context
From dmesg:

`i8042: probe of i8042 failed with error -22`

After looking around, I think this is probably because CONFIG_PINCTRL_CHERRYVIEW is built as a kernel module instead of being built into the kernel:

https://gitlab.alpinelinux.org/alpine/aports/-/merge_requests/16078
https://bugzilla.kernel.org/show_bug.cgi?id=194945#c95
https://github.com/archlinux/svntogit-packages/blob/d44b79a44c789ef642cd08403f3703b374416613/trunk/config#L4553

I would modify my kernel configuration and test this, but the Chromebook is too underpowered to compile the kernel.
### Notify maintainers

@TredwellGit
@Ma27
@NeQuissimus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143223
