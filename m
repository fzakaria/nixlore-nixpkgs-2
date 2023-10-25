From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Wed, 25 Oct 2023 22:26:36 +0000
Message-ID: <122608.c1780142436@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#issuecomment-1780142436
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I've resolved merge conflicts locally but unfortunately it seems like `nix-build nixos/tests/docker-tools.nix` is currently failing on `master`

they pass for ca072c08a254 and 38c1400f67f6af73821d5be82f0ddab548e707e2 also seems to be file (not finished running yet, but the build error below has not manifested)

**EDIT**: same error as 19c5b430 and the commit just before it, so it must have been broken by some changes outside `pkgs/build-support/docker` between 38c1400f67f6af73821d5be82f0ddab548e707e2 and 19c5b430

```
tar: ./proc/sys/vm/drop_caches: Cannot open: Permission denied
tar: ./proc/sys/vm/mmap_rnd_bits: Cannot open: Permission denied
tar: ./proc/sys/vm/mmap_rnd_compat_bits: Cannot open: Permission denied
tar: ./proc/sys/vm/stat_refresh: Cannot open: Permission denied
tar: ./proc/sysrq-trigger: Cannot open: Permission denied
tar: ./proc/timer_list: Cannot open: Permission denied
tar: ./proc/tty/driver: Cannot open: Permission denied
tar: ./proc/vmallocinfo: Cannot open: Permission denied
tar: Exiting with failure status due to previous errors
building '/nix/store/b92hkdcgf7wqclv4xmp56gn80mlsiaq9-runtime-deps.drv'...
[    3.200305] reboot: Power down
error: builder for '/nix/store/avh0ka80ri60cf7rvcx72z3zzdjwfj3z-etc-customisation-layer.drv' failed with exit code 2;
       last 10 log lines:
       > tar: ./proc/sys/vm/compact_memory: Cannot open: Permission denied
       > tar: ./proc/sys/vm/drop_caches: Cannot open: Permission denied
       > tar: ./proc/sys/vm/mmap_rnd_bits: Cannot open: Permission denied
       > tar: ./proc/sys/vm/mmap_rnd_compat_bits: Cannot open: Permission denied
       > tar: ./proc/sys/vm/stat_refresh: Cannot open: Permission denied
       > tar: ./proc/sysrq-trigger: Cannot open: Permission denied
       > tar: ./proc/timer_list: Cannot open: Permission denied
       > tar: ./proc/tty/driver: Cannot open: Permission denied
       > tar: ./proc/vmallocinfo: Cannot open: Permission denied
       > tar: Exiting with failure status due to previous errors
       For full logs, run 'nix log /nix/store/avh0ka80ri60cf7rvcx72z3zzdjwfj3z-etc-customisation-layer.drv'.
error: builder for '/nix/store/j0rijnn2diczp3v8y09qx9v9paalwv08-image-via-fake-chroot-customisation-layer.drv' failed with exit code 2;
       last 10 log lines:
       > tar: ./proc/sys/vm/compact_memory: Cannot open: Permission denied
       > tar: ./proc/sys/vm/drop_caches: Cannot open: Permission denied
       > tar: ./proc/sys/vm/mmap_rnd_bits: Cannot open: Permission denied
       > tar: ./proc/sys/vm/mmap_rnd_compat_bits: Cannot open: Permission denied
       > tar: ./proc/sys/vm/stat_refresh: Cannot open: Permission denied
       > tar: ./proc/sysrq-trigger: Cannot open: Permission denied
       > tar: ./proc/timer_list: Cannot open: Permission denied
       > tar: ./proc/tty/driver: Cannot open: Permission denied
       > tar: ./proc/vmallocinfo: Cannot open: Permission denied
       > tar: Exiting with failure status due to previous errors
       For full logs, run 'nix log /nix/store/j0rijnn2diczp3v8y09qx9v9paalwv08-image-via-fake-chroot-customisation-layer.drv'.
error: 1 dependencies of derivation '/nix/store/26jj8z6mixsy9g8jwsb4n0napccj9219-etc-conf.json.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8yv8xk31f0lkjc4xrlr55sah40rwn9zc-image-via-fake-chroot-conf.json.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gnwpgasm59qy8ril01ippnd14ncsz8ms-stream-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z39kshy20znn5ihxslwlwcqyk5ca13fw-nixos-test-driver-docker-tools.drv' failed to build
error: 1 dependencies of derivation '/nix/store/an4f5jvrkmp71xmpdr5xvaq1h5kzlawi-vm-test-run-docker-tools.drv' failed to build
```
