From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox hardware video acceleration failes due to missing kcmp() system call
Date: Fri, 05 Feb 2021 23:13:57 +0000
Message-ID: <112082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112082
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

To enable hardware video decoding in Firefox the `kcmp()` system call needs to be available, because mesa depends on it. This was observed on an AMD Renoir Thinkpad.

To make this work, the `CHECKPOINT_RESTORE` config option needs to be enabled in Linux.

**To Reproduce**

Steps to reproduce the behavior:

1. On a system with AMD GPU with `firefox-wayland`, follow the [Arch Wiki](https://wiki.archlinux.org/index.php/Firefox#Hardware_video_acceleration) to enable the right `about:config` flags for VA-API for Firefox
2. Run firefox with debug logs: `MOZ_LOG="PlatformDecoderModule:5" firefox`
3. See that VA-API fails to be enabled by finding`VA-API FFmpeg is disabled by platform` in the log when you try to play a youtube video

**Expected behavior**
VA-API works and video decoding is hardware accelerated.

**Additional context**

The issue is linked to Mesa not being able to use the `kcmp()` system call. This in turn leads to VA-API not being initialzed. See the big `Note` at the beginning of https://wiki.archlinux.org/index.php/Firefox#Hardware_video_acceleration

The `kcmp()` system call is exposed by the Linux kernel when the `CHECKPOINT_RESTORE` config option is enabled. On NixOS it defaults to off. On a Fedora box, it defaults to on.

`kcmp()` usage seems to have been introduced in mesa in 2020 with this commit:
```
commit f76cbc7901f7d500f5a4f74aedfd29970d1efd00
Author: Michel Dänzer <michel@daenzer.net>
Date:   Mon Jan 6 18:24:52 2020 +0100

    util: Add os_same_file_description helper
    
    Acked-by: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
    Part-of: <https://gitlab.freedesktop.org/mesa/mesa/merge_requests/3202>
```
**Notify maintainers**

Firefox: @edolstra
Mesa: @primeos @vcunat
Linux kernel: ??

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - firefox
 - firefox-wayland
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112082
