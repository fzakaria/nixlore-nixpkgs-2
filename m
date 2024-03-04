From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Mon, 04 Mar 2024 19:03:45 +0000
Message-ID: <248547.rc1511656740@nixpkgs.nixlore.dev>
In-Reply-To: <248547.patch.99d35e593714@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev> <248547.patch.99d35e593714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#discussion_r1511656740
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix

Just tested this patch on an Nvidia AGX Xavier, using this snippet: https://gist.github.com/SomeoneSerge/ea04b4fce1ff977f5675fad17e058f7a.

```
$ # An expected failure
$ ./result/bin/saxpy
Start
Runtime version: 12020
Driver version: 0
Host memory initialized, copying to the device
CUDA error at cudaMalloc(&xDevice, N * sizeof(float)): CUDA driver version is insufficient for CUDA runtime version
$ # Expected success
$ LD_FALLBACK_PATH=/usr/lib/aarch64-linux-gnu/tegra ./result/bin/saxpy
Start
Runtime version: 12020
Driver version: 12020
Host memory initialized, copying to the device
Scheduled a cudaMemcpy, calling the kernel
Scheduled a kernel call
Max error: 0.000000
```

No need  to manually instruct https://github.com/numtide/nix-gl-host/ about libcuda's transitive impure dependencies ❤️ As things should have been since the get go
