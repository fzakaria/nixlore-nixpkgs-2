From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] xmrig-cuda: init at 6.17.0; add CUDA options to xmrig
Date: Thu, 06 Apr 2023 12:10:51 +0000
Message-ID: <224848.c1498962414@nixpkgs.nixlore.dev>
In-Reply-To: <224848@nixpkgs.nixlore.dev>
References: <224848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224848#issuecomment-1498962414
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It builds, but error is the same.

I see

> Basicaully we need to add libnvrtc-builtins.11.7 to /run/opengl-driver/lib

Not exactly, `/run/opengl-driver/lib` is for impure deployments, like `libcuda.so` which depends on the system's driver.
On the other hand, libnvrtc can be linked to directly through xmrig-cuda's Runpath. Libnvrtc comes from `cudaPackages.cuda_nvrtc`, e.g. `/nix/store/x5b7mrnq6wfvwii13vd25617rfrv20bl-cuda_nvrtc-11.7.50/lib/libnvrtc-builtins.so.11.7.50`

In fact from what I see `xmrig-cuda.so` already knows where to find `libnvrtc-builtins.so`

```
❯ patchelf --print-rpath /nix/store/jajvck75b8vd9s440wvdj852pzlmz3d4-xmrig-cuda-6.17.0/lib/libxmrig-cuda.so
/run/opengl-driver/lib:/nix/store/1xiffg9sw6c3pmy79yx5f01hgd4ya8mk-cuda_nvrtc-11.7.50/lib:/nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224/lib:/nix/store/dljgf52wslagfl3qdkd3dpk9a7lakd1g-gcc-11.3.0-lib/lib
```

And it doesn't declare it needed:

```
❯ ldd /nix/store/jajvck75b8vd9s440wvdj852pzlmz3d4-xmrig-cuda-6.17.0/lib/libxmrig-cuda.so
ldd: warning: you do not have execution permission for `/nix/store/jajvck75b8vd9s440wvdj852pzlmz3d4-xmrig-cuda-6.17.0/lib/libxmrig-cuda.so'
        linux-vdso.so.1 (0x00007ffaa1210000)
        libdl.so.2 => /nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224/lib/libdl.so.2 (0x00007ffaa1205000)
        librt.so.1 => /nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224/lib/librt.so.1 (0x00007ffaa1200000)
        libcuda.so.1 => /run/opengl-driver/lib/libcuda.so.1 (0x00007ffa9ee00000)
        libnvrtc.so.11.2 => /nix/store/1xiffg9sw6c3pmy79yx5f01hgd4ya8mk-cuda_nvrtc-11.7.50/lib/libnvrtc.so.11.2 (0x00007ffa9be00000)
        libstdc++.so.6 => /nix/store/dljgf52wslagfl3qdkd3dpk9a7lakd1g-gcc-11.3.0-lib/lib/libstdc++.so.6 (0x00007ffa9ba00000)
        libm.so.6 => /nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224/lib/libm.so.6 (0x00007ffaa111e000)
        libgcc_s.so.1 => /nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224/lib/libgcc_s.so.1 (0x00007ffaa1104000)
        libc.so.6 => /nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224/lib/libc.so.6 (0x00007ffa9b600000)
        /nix/store/76l4v99sk83ylfwkz8wmwrm4s8h73rhd-glibc-2.35-224/lib64/ld-linux-x86-64.so.2 (0x00007ffaa1212000)
        libpthread.so.0 => /nix/store/76l4v99sk83ylfwkz8wmwrm4s8h73rhd-glibc-2.35-224/lib/libpthread.so.0 (0x00007ffaa10fd000)
```

From your logs, the library is indeed being looked up by `xmrig-cuda.so` (I think there must be a `dlopen()` involved), but the paths look all wrong:

```
      4144:        find library=libnvrtc-builtins.so.11.7 [0]; searching
      4144:         search path=/run/opengl-driver/lib:glibc-hwcaps/x86-64-v2:tls/x86_64/x86_64:tls/x86_64:tls/x86_64:tls:x86_64/x86_64:x86_64:x86_64:                (RUNPATH from file /nix/store/2gb51nxzzwrnd72nnx2c95i1y2pcr3q9-xmrig-cuda-6.17.0/lib/libxmrig-cuda.so)
```
