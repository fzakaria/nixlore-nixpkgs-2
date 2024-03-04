From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Mon, 04 Mar 2024 20:38:57 +0000
Message-ID: <248547.rc1511763071@nixpkgs.nixlore.dev>
In-Reply-To: <248547.rc1511656740@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev> <248547.rc1511656740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#discussion_r1511763071
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix

Oh yes, and of course it does fail with `LD_LIBRARY_PATH` because it ends up loading the wrong driver (sorry, the example is quite convoluted, cf. "cuda_compat" for details and the ldd trace in the other thread; the basic thought is that LD_FALLBACK_PATH is exactly the right hammer here):

```
$ LD_FALLBACK_PATH=/usr/lib/aarch64-linux-gnu/tegra ./result/bin/saxpy
...
Runtime version: 12020
Driver version: 12020
...
Max error: 0.000000
$ LD_LIBRARY_PATH=/usr/lib/aarch64-linux-gnu/tegra ./result/bin/saxpy
...
Runtime version: 12020
Driver version: 11040
...
CUDA error at cudaMalloc(&xDevice, N * sizeof(float)): CUDA driver version is insufficient for CUDA runtime version
$ ls /usr/lib/aarch64-linux-gnu/tegra/libc*
/usr/lib/aarch64-linux-gnu/tegra/libcuda.so  /usr/lib/aarch64-linux-gnu/tegra/libcuda.so.1  /usr/lib/aarch64-linux-gnu/tegra/libcuda.so.1.1
```
