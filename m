From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.5.0 -> 2.13.0, switch build to bazel
Date: Mon, 17 Jul 2023 15:02:45 +0000
Message-ID: <240333.c1638329847@nixpkgs.nixlore.dev>
In-Reply-To: <240333@nixpkgs.nixlore.dev>
References: <240333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240333#issuecomment-1638329847
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## About cross-compilation
> 
> The code is a bit more complicated to support cross-compilation with the ARM-toolchain that is built into the Bazel project, but unfortunately `nix build .#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.tensorflow-lite` does not work because the cross-compiler binary is missing during the build.

Actually what's holding up cross compilation for Android seems to be that the toolchain which Bazel downloads from ARM would need `libstdc++.so.6` to run. So this file is missing and not the compiler itself.

```
[nixbld@localhost:/var/lib/cntr/build/output/external/aarch64_linux_toolchain/bin]$ ldd aarch64-none-linux-gnu-gcc
	linux-vdso.so.1 (0x00007ffdf65c8000)
	libstdc++.so.6 => not found
	libm.so.6 => /nix/store/1nyg1fvhpz8bx3vn3r9f18zhra2rpbx9-glibc-2.37-8/lib/libm.so.6 (0x00007fa31dcf3000)
	libgcc_s.so.1 => /nix/store/kni8lkj9hnyfvrnag648f35misbi5gja-xgcc-12.2.0-libgcc/lib/libgcc_s.so.1 (0x00007fa31dcd2000)
	libc.so.6 => /nix/store/1nyg1fvhpz8bx3vn3r9f18zhra2rpbx9-glibc-2.37-8/lib/libc.so.6 (0x00007fa31daec000)
	/lib64/ld-linux-x86-64.so.2 => /nix/store/1nyg1fvhpz8bx3vn3r9f18zhra2rpbx9-glibc-2.37-8/lib64/ld-linux-x86-64.so.2 (0x00007fa31ddd5000)
```

Sadly I did not manage to figure out how to pass in that library so that it can be picked up from within Bazel.
