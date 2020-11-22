From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AppImage fails with fSpy
Date: Sun, 22 Nov 2020 15:33:12 +0000
Message-ID: <104614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104614
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I tried to run the appimage provided by fSpy. While it works on xubuntu, it fails on Nixos: `appimage-run` gives an error, and `pkgs.appimageTools.wrapType{1,2}` fails with a segfault.

**To Reproduce**
Steps to reproduce the behavior:
1. Download fSpy here https://github.com/stuffmatic/fSpy/releases/tag/v1.0.3
2. install appimage-run
3. Run the following commands:
```
$ file -k fspy-1.0.3-x86_64.AppImage
fspy-1.0.3-x86_64.AppImage: ELF 64-bit LSB executable, x86-64, version 1 (SYSV)\012-  (Lepton 3.x), scale 232-60668, spot sensor temperature -4.187500, color scheme 15, show scale bar, calibration: offset -0.000000, slope 0.000000\012-  (Lepton 2.x), scale 4111-45000, spot sensor temperature 412442.250000, color scheme 3, minimum point enabled, calibration: offset -75402534979642766821519867692934234112.000000, slope 5815371847733706829839455140374904832.000000, dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, for GNU/Linux 2.6.18, BuildID[sha1]=79dcc4e55a61c293c5e19edbd8d65b202842579f, stripped\012- data

$ appimage-run fspy-1.0.3-x86_64.AppImage
Uncompress fspy-1.0.3-x86_64.AppImage of type 02 @ offset 0
Can't find a SQUASHFS superblock on /home/leo/Documents/Cours/2019-2022_-_These/Work_in_progress/2020_11_-_Asiacrypt_Video/Blender_tools/fspy-1.0.3-x86_64.AppImage
chmod: cannot access '/home/leo/.cache/appimage-run/2feaac484c6e124cd99239d5fc9eabad9dc15ea59077e21fb0de9ade4bd01770': No such file or directory
fspy-1.0.3-x86_64.AppImage is now installed in /home/leo/.cache/appimage-run/2feaac484c6e124cd99239d5fc9eabad9dc15ea59077e21fb0de9ade4bd01770
/usr/bin/appimage-exec.sh: line 74: cd: /home/leo/.cache/appimage-run/2feaac484c6e124cd99239d5fc9eabad9dc15ea59077e21fb0de9ade4bd01770: No such file or directory

$ cat default.nix
{ pkgs ? import <nixpkgs> {} }:
pkgs.appimageTools.wrapType1 { # also tried with wrapType2
  name = "fSpy";
  src = ./fspy-1.0.3-x86_64.AppImage;
  extraPkgs = pkgs: with pkgs; [ ];
}

$ nix-build

$ result/bin/fSpy
/nix/store/3ggh2w2921gbipji8wrxnywabqbns0w6-fSpy-extracted/AppRun : ligne 102 :     3 Segmentation fault      (core dumped)pidof appimaged 2> /dev/null
```
**Notify maintainers**

@bignaux @Mic92 @prusnak

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104614
