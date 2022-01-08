From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lvm2: 2.03.12 -> 2.03.14
Date: Sat, 08 Jan 2022 08:02:58 +0000
Message-ID: <142369.c1007905319@nixpkgs.nixlore.dev>
In-Reply-To: <142369@nixpkgs.nixlore.dev>
References: <142369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142369#issuecomment-1007905319
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lvm2-2_02` build is currently broken in staging, bisect points to e764c08e81b14f3a903986b422bb262e7d5fe51a `lvm2: 2.03.12 -> 2.03.14`. Build log:

```
$ nix build -f. lvm2-2_02 -L
lvm2> unpacking sources
lvm2> unpacking source archive /nix/store/1sb8x59vdw11lsba6l6mx0p77l9p3d17-LVM2.2.02.187.tgz
lvm2> source root is LVM2.2.02.187
lvm2> setting SOURCE_DATE_EPOCH to timestamp 1585074392 of file LVM2.2.02.187/udev/Makefile.in
lvm2> patching sources
lvm2> applying patch /nix/store/0c3wvi44fwf9jyx5p8hpjrgyg9bafzrn-fix-stdio-usage.patch
lvm2> patching file lib/commands/toolcontext.c
lvm2> Hunk #1 succeeded at 1869 (offset 250 lines).
lvm2> Hunk #2 succeeded at 2274 (offset 268 lines).
lvm2> patching file tools/lvmcmdline.c
lvm2> Hunk #1 succeeded at 3111 (offset -231 lines).
lvm2> Hunk #2 succeeded at 3121 (offset -231 lines).
lvm2> Hunk #3 succeeded at 3129 (offset -231 lines).
lvm2> applying patch /nix/store/cihmxan196pswp1avcaqi0xh507nnbvg-mallinfo.patch
lvm2> patching file lib/mm/memlock.c
lvm2> Hunk #1 succeeded at 159 (offset 22 lines).
lvm2> configuring
lvm2> substitute(): ERROR: file 'udev/69-dm-lvm.rules.in' does not exist
```
