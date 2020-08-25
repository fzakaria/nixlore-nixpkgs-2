From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Tests broken in master and staging
Date: Tue, 25 Aug 2020 13:05:27 +0000
Message-ID: <96197.c680012470@nixpkgs.nixlore.dev>
In-Reply-To: <96197@nixpkgs.nixlore.dev>
References: <96197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96197#issuecomment-680012470
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not getting that problem.

NixOS machine (it succeeds):
```
patching /nix/store/5ggvfzxy42albgqm38qc2hx0b38cpk94-extra-utils/bin/tune2fs...
testing patched programs...
hello world
245
        linux-vdso.so.1 (0x00007ffff7fd2000)
        libdevmapper.so.1.02 => /nix/store/5ggvfzxy42albgqm38qc2hx0b38cpk94-extra-utils/lib/libdevmapper.so.1.02 (0x00007ffff7f46000)
        libc.so.6 => /nix/store/5ggvfzxy42albgqm38qc2hx0b38cpk94-extra-utils/lib/libc.so.6 (0x00007ffff7d87000)
        libudev.so.1 => /nix/store/5ggvfzxy42albgqm38qc2hx0b38cpk94-extra-utils/lib/libudev.so.1 (0x00007ffff7d55000)
        libblkid.so.1 => /nix/store/5ggvfzxy42albgqm38qc2hx0b38cpk94-extra-utils/lib/libblkid.so.1 (0x00007ffff7d03000)
        libm.so.6 => /nix/store/5ggvfzxy42albgqm38qc2hx0b38cpk94-extra-utils/lib/libm.so.6 (0x00007ffff7bc2000)
        libpthread.so.0 => /nix/store/5ggvfzxy42albgqm38qc2hx0b38cpk94-extra-utils/lib/libpthread.so.0 (0x00007ffff7ba1000)
        /nix/store/5ggvfzxy42albgqm38qc2hx0b38cpk94-extra-utils/lib/ld-linux-x86-64.so.2 => /nix/store/2pi6zgkwnr3zdslvlv16nixpzvbyjx1n-glibc-2.31/lib64/ld-linux-x86-64.so.2 (0x00007ffff7fd3000)
        librt.so.1 => /nix/store/5ggvfzxy42albgqm38qc2hx0b38cpk94-extra-utils/lib/librt.so.1 (0x00007ffff7b95000)
/dev/mapper: mkdir failed: Permission denied
Failure to communicate with kernel device-mapper driver.
Incompatible libdevmapper 1.02.173 (2020-08-09) and kernel driver (unknown version).
Command failed.
Library version:   1.02.173 (2020-08-09)
mdadm - v4.1 - 2018-10-01
[...]
/nix/store/6y1mxz5ljjz3w6dqnkwhxmyak0mlsxh7-extra-utils.drv
```

Non-NixOS machine (fails):
```
patching /nix/store/5ggvfzxy42albgqm38qc2hx0b38cpk94-extra-utils/bin/systemd-udevd...
testing patched programs...
hello world
245
        linux-vdso.so.1 (0x00007ffff7fd2000)
        libdevmapper.so.1.02 => /nix/store/5ggvfzxy42albgqm38qc2hx0b38cpk94-extra-utils/lib/libdevmapper.so.1.02 (0x00007ffff7f48000)
        libc.so.6 => /nix/store/5ggvfzxy42albgqm38qc2hx0b38cpk94-extra-utils/lib/libc.so.6 (0x00007ffff7d89000)
        libblkid.so.1 => /nix/store/5ggvfzxy42albgqm38qc2hx0b38cpk94-extra-utils/lib/libblkid.so.1 (0x00007ffff7d37000)
        libm.so.6 => /nix/store/5ggvfzxy42albgqm38qc2hx0b38cpk94-extra-utils/lib/libm.so.6 (0x00007ffff7bf6000)
        libpthread.so.0 => /nix/store/5ggvfzxy42albgqm38qc2hx0b38cpk94-extra-utils/lib/libpthread.so.0 (0x00007ffff7bd5000)
        /nix/store/5ggvfzxy42albgqm38qc2hx0b38cpk94-extra-utils/lib/ld-linux-x86-64.so.2 => /nix/store/2pi6zgkwnr3zdslvlv16nixpzvbyjx1n-glibc-2.31/lib64/ld-linux-x86-64.so.2 (0x00007ffff7fd3000)
/nix/store/5ggvfzxy42albgqm38qc2hx0b38cpk94-extra-utils/bin/dmsetup: symbol lookup error: /nix/store/5ggvfzxy42albgqm38qc2hx0b38cpk94-extra-utils/bin/dmsetup: undefined symbol: dm_udev_create_cookie, version Base
builder for '/nix/store/6y1mxz5ljjz3w6dqnkwhxmyak0mlsxh7-extra-utils.drv' failed with exit code 1
```

A difference I notice is that the "patching" (first shown line) happens in a different order.
