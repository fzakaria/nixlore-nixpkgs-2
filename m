From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p7zip: 17.01 -> 17.03
Date: Thu, 26 Nov 2020 01:50:08 +0000
Message-ID: <104912.c734026754@nixpkgs.nixlore.dev>
In-Reply-To: <104912@nixpkgs.nixlore.dev>
References: <104912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104912#issuecomment-734026754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 104912` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.prl-tools
- linuxPackages_hardkernel_latest.prl-tools
- python27Packages.binwalk-full

  8 packages failed to build:

- linuxPackages_4_14.prl-tools
- linuxPackages_4_4.prl-tools
- linuxPackages_4_9.prl-tools
- patool (python38Packages.patool)
- portmod
- python27Packages.patool
- python37Packages.patool
- sabnzbd

  48 packages built:

- dtrx
- far2l
- fuse-7z-ng
- hostsblock
- kcc
- libsForQt5.ark (kdeApplications.ark ,libsForQt515.ark)
- libsForQt512.ark
- libsForQt514.ark
- lightburn
- linuxPackages-libre.ply
- linuxPackages.ply (linuxPackages_5_4.ply ,linuxPackages_hardened.ply ,linuxPackages_xen_dom0.ply ,linuxPackages_xen_dom0_hardened.ply)
- linuxPackages_4_14.ply
- linuxPackages_4_19.ply
- linuxPackages_4_4.ply
- linuxPackages_4_9.ply
- linuxPackages_5_8.ply
- linuxPackages_5_9.ply (linuxPackages_latest.ply ,linuxPackages_latest_hardened.ply ,linuxPackages_latest_xen_dom0.ply ,linuxPackages_latest_xen_dom0_hardened.ply)
- linuxPackages_hardkernel_4_14.ply (linuxPackages_hardkernel_latest.ply)
- linuxPackages_latest-libre.ply
- linuxPackages_testing_bcachefs.ply
- linuxPackages_zen.ply
- lutris
- lutris-free
- lutris-unwrapped
- multibootusb
- p7zip
- playonlinux
- protontricks
- python27Packages.binwalk
- python37Packages.binwalk
- python37Packages.binwalk-full
- python38Packages.binwalk
- python38Packages.binwalk-full
- rarcrack
- spring
- springLobby
- sweethome3d.application
- sweethome3d.furniture-editor
- sweethome3d.textures-editor
- tdm
- unetbootin
- win-qemu
- win-signed-gplpv-drivers
- win-spice
- win-virtio
- winetricks
- woeusb
- zdoom

Some of the failures are time outs.

patool:
```
patool: Listing /build/source/tests/data/t.txt.xz.foo ...
patool: running /nix/store/yvnjdd2m2323vdrmf6hyhzvf37ir36hz-p7zip-17.02/bin/7z l -y -- /build/source/tests/data/t.txt.xz.foo

7-Zip [64] 17.02 : Copyright (c) 1999-2020 Igor Pavlov : 2017-08-28
p7zip Version 17.02 (locale=C.UTF-8,Utf16=on,HugeFiles=on,64 bits,8 CPUs x64)

Scanning the drive for archives:
1 file, 60 bytes (1 KiB)

Listing archive: /build/source/tests/data/t.txt.xz.foo

--
Path = /build/source/tests/data/t.txt.xz.foo
Type = xz
Physical Size = 60
Method = LZMA2:23 CRC64
Streams = 1
Blocks = 1

   Date      Time    Attr         Size   Compressed  Name
------------------- ----- ------------ ------------  ------------------------
                    .....            2           60  t.txt.xz
------------------- ----- ------------ ------------  ------------------------
                                     2           60  1 files
----------------------------- Captured stderr call -----------------------------
/nix/store/yvnjdd2m2323vdrmf6hyhzvf37ir36hz-p7zip-17.02/bin/7z: line 2:   690 Segmentation fault      (core dumped) "/nix/store/yvnjdd2m2323vdrmf6hyhzvf37ir36hz-p7zip-17.02/lib/p7zip/7z" "$@"
=========================== short test summary info ============================
FAILED tests/archives/test_7z.py::Test7z::test_7z - patoolib.util.PatoolError...
FAILED tests/archives/test_7z.py::Test7z::test_7z_file - patoolib.util.Patool...
[0mm=========== 2 failed, 72 passed, 96 skipped, 4 deselected in 10.01s ===========
```
