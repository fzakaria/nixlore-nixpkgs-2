From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: latest kernel where a set of kernel modules isn't broken
Date: Tue, 11 May 2021 17:06:59 +0000
Message-ID: <122606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122606
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The issue of automatically selecting the latest kernel where ZFS is supported came up during the [5.12 init](https://github.com/NixOS/nixpkgs/pull/122438), [linux_latest bump](https://github.com/NixOS/nixpkgs/pull/122598/commits) and probably many times before.

A `linux_latest_zfs` package has been suggested but it has rightly been pointed out that this is not an ideal solution as it only covers one module, not the n! combinations of modules one could want to use.

An ideal solution to this issue would be a function which takes a list of modules and returns the newest `linuxPackages` where none of those modules are broken.

You could then use that for your `boot.kernelPackages` and, ideally, plug your boot.kernelModules into it.

Actually, if such a function existed, it might even make a good default in combination with new NixOS option to control whether non-lts kernels should be eligible for selection (off by default).

Needed for this are:

* A set of all linuxPackages variants
* All broken modules to be marked as such on the correct versions.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122606
