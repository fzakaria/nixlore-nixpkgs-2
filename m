From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: backport 9p-darwin to v6.2.0
Date: Wed, 09 Mar 2022 19:19:36 +0000
Message-ID: <162243.c1063272444@nixpkgs.nixlore.dev>
In-Reply-To: <162243@nixpkgs.nixlore.dev>
References: <162243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162243#issuecomment-1063272444
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais oh wait, I remember why I did this now. If I try to apply these patches on top of `9p-ignore-noatime`, they fail:

```
unpacking source archive /nix/store/1rnwb2yy7n64y86hakkb0acrkp65a9pf-qemu-6.2.0.tar.xz
source root is qemu-6.2.0
setting SOURCE_DATE_EPOCH to timestamp 1639514589 of file qemu-6.2.0/roms/edk2/UnitTestFrameworkPkg/Library/CmockaLib/cmocka/tests/test_wildcard.c
patching sources
applying patch /nix/store/9acf6z50qqingjpn8i6bw9r5d85nxzhg-fix-qemu-ga.patch
patching file qga/commands-posix.c
Hunk #1 succeeded at 109 with fuzz 2.
applying patch /nix/store/k5ncmjr0jf0rkkgb8ndml1f36knv3njv-9p-ignore-noatime.patch
patching file hw/9pfs/9p.c
Hunk #1 succeeded at 137 (offset 10 lines).
applying patch /nix/store/ra37ssglh8dds19fbr0ymq2qnizr5bxl-7e3e20d89129614f4a7b2451fe321cc6ccca3b76.diff
patching file include/ui/clipboard.h
Hunk #1 succeeded at 218 with fuzz 1 (offset 31 lines).
patching file ui/clipboard.c
Hunk #1 succeeded at 114 (offset 41 lines).
patching file ui/cocoa.m
applying patch /nix/store/0zbyxfcpbw93380jzfky5gkpayfzamdq-e0bd743bb2dd4985791d4de880446bdbb4e04fed.patch
patching file fsdev/file-op-9p.h
patching file hw/9pfs/9p-local.c
patching file hw/9pfs/9p.c
patching file include/qemu/xattr.h
applying patch /nix/store/nm69lx0icsnx7s0ad18yz8l38gml9mss-rename-9p-util.patch
patching file hw/9pfs/9p-util-linux.c (renamed from hw/9pfs/9p-util.c)
patching file hw/9pfs/meson.build
applying patch /nix/store/pqcdyn6gvkwndnsm5i9m43ykb0ahnpji-f41db099c71151291c269bf48ad006de9cbd9ca6.patch
patching file hw/9pfs/9p-proxy.c
patching file hw/9pfs/9p-synth.c
Hunk #1 succeeded at 427 (offset -12 lines).
patching file hw/9pfs/9p.c
Hunk #1 succeeded at 1312 (offset -1 lines).
Hunk #2 succeeded at 3524 (offset -1 lines).
applying patch /nix/store/05l0gl7zfpk9xin41srpcv8x8cdd5ja9-6b3b279bd670c6a2fa23c9049820c814f0e2c846.patch
patching file hw/9pfs/9p-local.c
patching file hw/9pfs/9p-proxy.c
patching file hw/9pfs/9p-synth.c
Hunk #1 succeeded at 222 with fuzz 2 (offset -12 lines).
patching file hw/9pfs/9p-util.h
patching file hw/9pfs/9p.c
Hunk #2 succeeded at 2281 (offset -1 lines).
Hunk #3 succeeded at 2420 (offset -1 lines).
Hunk #4 succeeded at 2481 (offset -1 lines).
patching file hw/9pfs/codir.c
Hunk #2 succeeded at 169 (offset 1 line).
applying patch /nix/store/2zi4jkf6apny80mjvsnysf9y39hkvcjh-67a71e3b71a2834d028031a92e76eb9444e423c6.patch
patching file hw/9pfs/9p-util.h
patching file hw/9pfs/9p.c
Hunk #1 FAILED at 138.
Hunk #2 succeeded at 170 (offset -1 lines).
1 out of 2 hunks FAILED -- saving rejects to file hw/9pfs/9p.c.rej
error: builder for '/nix/store/prrnyklwp6cbymighad5d8w6fk79q0qi-qemu-6.2.0.drv' failed with exit code 1;
       last 10 log lines:
       > Hunk #3 succeeded at 2420 (offset -1 lines).
       > Hunk #4 succeeded at 2481 (offset -1 lines).
       > patching file hw/9pfs/codir.c
       > Hunk #2 succeeded at 169 (offset 1 line).
       > applying patch /nix/store/2zi4jkf6apny80mjvsnysf9y39hkvcjh-67a71e3b71a2834d028031a92e76eb9444e423c6.patch
       > patching file hw/9pfs/9p-util.h
       > patching file hw/9pfs/9p.c
       > Hunk #1 FAILED at 138.
       > Hunk #2 succeeded at 170 (offset -1 lines).
       > 1 out of 2 hunks FAILED -- saving rejects to file hw/9pfs/9p.c.rej
       For full logs, run 'nix log /nix/store/prrnyklwp6cbymighad5d8w6fk79q0qi-qemu-6.2.0.drv'.
```

Is that patch going to keep being needed? If so, it's going to break with 7.0 too based on `9p-darwin`. If so, I can also update it to apply AFTER these ones, so you'll be able to retain it with the version bump.
