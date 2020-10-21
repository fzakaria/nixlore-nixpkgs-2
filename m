From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nvidia driver is not ready for Linux 5.9
Date: Wed, 21 Oct 2020 15:40:18 +0000
Message-ID: <101259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101259
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
NVidia warns that they are not ready for kernel 5.9 yet.

https://forums.developer.nvidia.com/t/nvidia-driver-not-yet-supported-for-linux-kernel-5-9/157263

**To Reproduce**
Steps to reproduce the behavior:
0. Be at nixos 21.03pre246543.24c9b05ac53.
1. Upgrade nixos-unstable to 21.03pre248062.5265d49a36b, with:
```
{
boot.kernelPackages = pkgs.linuxPackages_latest;
}
```
on.
2. Observe that no opengl application start anymore (such as alacritty, nvidia-smi, etc.)
3. Reboot
4. Same problem after boot.

**Expected behavior**
I would expect this incompatibility to be caught during nixos-rebuild, if kernel version is > 5.9 and nvidia driver version is < than 450.66 (current), and refuse to build.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101259
