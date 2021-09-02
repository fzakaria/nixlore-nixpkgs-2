From: "akshatagarwl" <akshatagarwl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unable to enable `CONFIG_DEBUG_INFO=y` `CONFIG_DEBUG_INFO_BTF=y` in the kernel
Date: Thu, 02 Sep 2021 22:30:49 +0000
Message-ID: <136515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136515
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to enable the `CONFIG_DEBUG_INFO=y` & `CONFIG_DEBUG_INFO_BTF=y` flags using `boot.kernelPatches.extraConfig` since they require the `zlib` and `pahole` dependencies which are not provided here https://github.com/NixOS/nixpkgs/blob/126362784184c0b341a5297c7cddffb1d2873d9d/pkgs/os-specific/linux/kernel/manual-config.nix#L314-L320 So adding a check there for these flags and adding those dependencies optionally would make it work. It would also be great if we could specify additional dependencies since I imagine there might be more flags that would require additional dependencies upon enabling them. ~~Alternatively it would be great if these flags are enabled by default since they are enabled by default in the Arch Kernel as well~~ Already done
https://github.com/archlinux/svntogit-packages/blob/c6e7f62c944fafb51594a94a2b30de5adc60a119/trunk/config#L10226
https://github.com/archlinux/svntogit-packages/blob/c6e7f62c944fafb51594a94a2b30de5adc60a119/trunk/config#L10232

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136515
