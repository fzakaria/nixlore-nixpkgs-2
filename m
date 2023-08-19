From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-burn: unstable-2021-04-29 -> unstable-2023-04-13
Date: Sat, 19 Aug 2023 14:01:44 +0000
Message-ID: <249554.c1684959916@nixpkgs.nixlore.dev>
In-Reply-To: <249554@nixpkgs.nixlore.dev>
References: <249554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249554#issuecomment-1684959916
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 249554 --extra-nixpkgs-config '{ cudaCapabilities = [ "8.6" ]; cudaSupport = true; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gpu-burn

EDIT: runtime:
```
❯ ./results/gpu-burn/bin/gpu_burn
Run length not specified in the command line. Using compare file: /nix/store/0kfs1iy7cdqyrsk2lm9n7im7zb38wkan-gpu-burn-unstable-2023-04-13/share/compare.ptx
Burning for 10 seconds.
GPU 0: NVIDIA GeForce RTX 3090 (UUID: ...)
Initialized device 0 with 24256 MB of memory (23051 MB available, using 20746 MB of it), using FLOATS
Results are 268435456 bytes each, thus performing 79 iterations
40.0%  proc'd: 79 (22687 Gflop/s)   errors: 0   temps: 50 C
        Summary at:   Sat Aug 19 05:12:40 PM EEST 2023

80.0%  proc'd: 158 (24999 Gflop/s)   errors: 0   temps: 61 C
        Summary at:   Sat Aug 19 05:12:44 PM EEST 2023

100.0%  proc'd: 158 (24999 Gflop/s)   errors: 0   temps: 61 C
        Summary at:   Sat Aug 19 05:12:46 PM EEST 2023

100.0%  proc'd: 237 (24893 Gflop/s)   errors: 0   temps: 63 C
Killing processes with SIGTERM (soft kill)
Freed memory for dev 0
Uninitted cublas
done

Tested 1 GPUs:
        GPU 0: OK
```
Compilation line from the logs:

`PATH="/nix/store/j1q06cyrmmlwr3kkbqlwd06z03zchh8b-patchelf-0.15.0/bin:/nix/store/j2w3dpkig708jma66ya8j8cjfpdfc0yp-gcc-wrapper-11.4.0/bin:/nix/store/xfrmkgj1q084xblh03blhlnx3x5pmp89-gcc-11.4.0/bin:/nix/store/zz9xg4dp3miyv5w6ss9a1ww622rf73hf-glibc-2.37-8-bin/bin:/nix/store/>
g++ -o gpu_burn gpu_burn-drv.o -O3 -L/nix/store/vnva3dij9fvanqxh1ll54szbsqgpdzpc-cuda_cudart-11.8.89/lib/stubs -lcuda -L/does-not-exist/lib64 -L/does-not-exist/lib -Wl,-rpath=/does-not-exist/lib64 -Wl,-rpath=/does-not-exist/lib -lcublas -lcudart`

Ldd showing that libcublas&c are indeed linked:
```
❯ ldd ./results/gpu-burn/bin/gpu_burn
        linux-vdso.so.1 (0x00007fff0ff5a000)
        libcuda.so.1 => /run/opengl-driver/lib/libcuda.so.1 (0x00007fe833e00000)
        libcublas.so.11 => /nix/store/cy5hxkh4y2vi83imsxz84nb7z39q0pvz-libcublas-11.11.3.6/lib/libcublas.so.11 (0x00007fe82e000000)
        libcudart.so.11.0 => /nix/store/vnva3dij9fvanqxh1ll54szbsqgpdzpc-cuda_cudart-11.8.89/lib/libcudart.so.11.0 (0x00007fe82dc00000)
        libstdc++.so.6 => /nix/store/4igdc32rmnijcra8y3r1h42987ghzag2-gcc-12.3.0-lib/lib/libstdc++.so.6 (0x00007fe82d800000)
        libm.so.6 => /nix/store/ibp4camsx1mlllwzh32yyqcq2r2xsy1a-glibc-2.37-8/lib/libm.so.6 (0x00007fe833d20000)
        libgcc_s.so.1 => /nix/store/4igdc32rmnijcra8y3r1h42987ghzag2-gcc-12.3.0-lib/lib/libgcc_s.so.1 (0x00007fe835a39000)
        libc.so.6 => /nix/store/ibp4camsx1mlllwzh32yyqcq2r2xsy1a-glibc-2.37-8/lib/libc.so.6 (0x00007fe82d61a000)
        libdl.so.2 => /nix/store/ibp4camsx1mlllwzh32yyqcq2r2xsy1a-glibc-2.37-8/lib/libdl.so.2 (0x00007fe835a34000)
        libpthread.so.0 => /nix/store/ibp4camsx1mlllwzh32yyqcq2r2xsy1a-glibc-2.37-8/lib/libpthread.so.0 (0x00007fe835a2d000)
        librt.so.1 => /nix/store/ibp4camsx1mlllwzh32yyqcq2r2xsy1a-glibc-2.37-8/lib/librt.so.1 (0x00007fe835a28000)
        libcublasLt.so.11 => /nix/store/cy5hxkh4y2vi83imsxz84nb7z39q0pvz-libcublas-11.11.3.6/lib/libcublasLt.so.11 (0x00007fe809000000)
        /nix/store/ibp4camsx1mlllwzh32yyqcq2r2xsy1a-glibc-2.37-8/lib/ld-linux-x86-64.so.2 => /nix/store/ibp4camsx1mlllwzh32yyqcq2r2xsy1a-glibc-2.37-8/lib64/ld-linux-x86-64.so.2 (0x00007fe835a5e000)
```
---

EDIT: I'm unsure about the necessity of certain pieces of code, but this PR is definitely an improvement on the previous state anyway, nor does it break anything, so I think it's already fine to merge it
