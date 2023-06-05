From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11_beta: 530.41.03 -> 535.43.02
Date: Mon, 05 Jun 2023 16:55:01 +0000
Message-ID: <235036.c1577145456@nixpkgs.nixlore.dev>
In-Reply-To: <235036@nixpkgs.nixlore.dev>
References: <235036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235036#issuecomment-1577145456
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran the above-mentioned blender workload and inspected the resulting coredump, it looks like the crash is coming from `libnvidia-ml`.

```c++
#6  0x00007f62bb4afe83 in free () from /nix/store/yaz7pyf0ah88g2v505l38n0f3wg2vzdj-glibc-2.37-8/lib/libc.so.6
#7  0x00007f617df2d66b in ?? ()
   from /nix/store/bgwmmq11inblnmljsz5zqqlgr6si29va-nvidia-x11-535.43.02-6.3.1/lib/libnvidia-ml.so.1
#8  0x00007f617de190b1 in nvmlInitWithFlags ()
   from /nix/store/bgwmmq11inblnmljsz5zqqlgr6si29va-nvidia-x11-535.43.02-6.3.1/lib/libnvidia-ml.so.1
#9  0x00007f617de19e98 in nvmlInit ()
   from /nix/store/bgwmmq11inblnmljsz5zqqlgr6si29va-nvidia-x11-535.43.02-6.3.1/lib/libnvidia-ml.so.1
#10 0x00007f61ac85189b in ?? () from /run/opengl-driver/lib/libnvoptix.so.1
#11 0x00007f61ac850d34 in ?? () from /run/opengl-driver/lib/libnvoptix.so.1
#12 0x00007f61ac850de4 in ?? () from /run/opengl-driver/lib/libnvoptix.so.1
#13 0x00007f61ac9e25f9 in ?? () from /run/opengl-driver/lib/libnvoptix.so.1
#14 0x00007f61ac9d786c in ?? () from /run/opengl-driver/lib/libnvoptix.so.1
#15 0x00007f61ac9d991e in ?? () from /run/opengl-driver/lib/libnvoptix.so.1
#16 0x00007f61ac9dd739 in ?? () from /run/opengl-driver/lib/libnvoptix.so.1
#17 0x0000000002600dbe in ccl::OptiXDevice::OptiXDevice(ccl::DeviceInfo const&, ccl::Stats&, ccl::Profiler&) ()
```

The actual freed address appears to be `0x3250` which doesn't look like any valid address, so I'll probably need to post on nvidia's forum to determine the issue.

**EDIT:** https://forums.developer.nvidia.com/t/regression-535-43-02-breaks-cuda-blender-etc/255092/3
> I tracked this down to an incompatibility between libjemalloc and libraries that are loaded with the RTLD_DEEPBIND flag. 

Running blender with `LD_PRELOAD=/run/opengl-driver/lib/libnvidia-ml.so.1` fixes the crash, but the test file renders without issue even without the data file in `/usr/share/nvidia` so I don't think the blender renderer uses the ML features.
