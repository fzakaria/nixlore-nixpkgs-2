From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Update ROCm to 3.7.0
Date: Fri, 21 Aug 2020 09:30:00 +0000
Message-ID: <95489.c678141380@nixpkgs.nixlore.dev>
In-Reply-To: <95489@nixpkgs.nixlore.dev>
References: <95489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95489#issuecomment-678141380
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Two things I noticed:
> `clinfo` does not seem to run by default: `clinfo: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory`
> Setting `set -x LD_LIBRARY_PATH (nix-build -E 'import <nixpkgs>' -A 'gcc.cc.lib')/lib64` makes it work. That does not seem to
be a problem of this PR, `nix-shell -p rocm-opencl-runtime` shows the same behavior.

Odd, I haven't bumped into that problem. `clinfo` doesn't seem to link against libstdc++:
```
$ ldd /nix/store/za5hzhbrvddyc7c29w7rpr9wqcr25l8m-clinfo-2.2.18.04.06/bin/clinfo
	linux-vdso.so.1 (0x00007ffd1d39d000)
	libOpenCL.so.1 => /nix/store/a483z5di2217hp57klm4rss49fhih0y6-ocl-icd-2.2.10/lib/libOpenCL.so.1 (0x00007fecbdaca000)
	libdl.so.2 => /nix/store/mh78fk3x12q2a77srgkzv16h0irl8r61-glibc-2.31/lib/libdl.so.2 (0x00007fecbdac5000)
	libc.so.6 => /nix/store/mh78fk3x12q2a77srgkzv16h0irl8r61-glibc-2.31/lib/libc.so.6 (0x00007fecbd906000)
	/nix/store/mh78fk3x12q2a77srgkzv16h0irl8r61-glibc-2.31/lib/ld-linux-x86-64.so.2 => /nix/store/mh78fk3x12q2a77srgkzv16h0irl8r61-glibc-2.31/lib64/ld-linux-x86-64.so.2 (0x00007fecbdaed000)
```
Is the loader `dlopen()`ing something that requires libstdc++? The ROCm OpenCL runtime seems to be properly linked:
```
ldd /nix/store/z0yjba7iwzs782sa74ay8khwkpdy9kyj-rocm-opencl-runtime-3.7.0/lib/libamdocl64.so | grep stdc
	libstdc++.so.6 => /nix/store/v589pqjhvxrj73g3r0xb41yr84z5pwb7-gcc-9.3.0-lib/lib/libstdc++.so.6 (0x00007f7c528f7000)
```
> I tried to run the same OpenCL samples as last time, though it seems like they hang my GPU now (`set -x OCL_ICD_VENDORS ~/.cache/nixpkgs-review/pr-95489/results/rocm-opencl-icd/etc/OpenCL/vendors/` hangs while `set -x OCL_ICD_VENDORS (nix-build -E 'import <nixpkgs>' -A 'rocm-opencl-icd')/etc/OpenCL/vendors/` works fine). I’m on navi/gfx10 tough, which is not yet officially supported by ROCm, so I guess it’s ok, if it doesn’t run there.

Which sample hangs? I'd like to try out if it is fine on my RX580.
