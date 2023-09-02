From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.torch-geometric: init at 2.3.1
Date: Sat, 02 Sep 2023 04:17:32 +0000
Message-ID: <252880.c1703684157@nixpkgs.nixlore.dev>
In-Reply-To: <252880@nixpkgs.nixlore.dev>
References: <252880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252880#issuecomment-1703684157
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 252880` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.torch-geometric
- python310Packages.torch-geometric.dist
- python311Packages.torch-geometric
- python311Packages.torch-geometric.dist

  17 packages built:

- parallel-hashmap
- python310Packages.torch-cluster
- python310Packages.torch-cluster.dist
- python310Packages.torch-scatter
- python310Packages.torch-scatter.dist
- python310Packages.torch-sparse
- python310Packages.torch-sparse.dist
- python310Packages.torch-spline-conv
- python310Packages.torch-spline-conv.dist
- python311Packages.torch-cluster
- python311Packages.torch-cluster.dist
- python311Packages.torch-scatter
- python311Packages.torch-scatter.dist
- python311Packages.torch-sparse
- python311Packages.torch-sparse.dist
- python311Packages.torch-spline-conv
- python311Packages.torch-spline-conv.dist

Error Log
```
test/loader/test_dataloader.py .terminate called after throwing an instance of 'c10::Error'
  what():  [enforce fail at ThreadPool.cc:44] cpuinfo_initialize(). cpuinfo initialization failed
frame #0: c10::ThrowEnforceNotMet(char const*, int, char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, void const*) + 0x64 (0xffffee2eeb84 in /nix/store/c80vfzxhb5224yd4icls5k2dhwbidbbh-python3.10-torch-2.0.1/lib/python3.10/site-pa>
frame #1: c10::ThrowEnforceNotMet(char const*, int, char const*, char const*, void const*) + 0x60 (0xffffee2eed10 in /nix/store/c80vfzxhb5224yd4icls5k2dhwbidbbh-python3.10-torch-2.0.1/lib/python3.10/site-packages/torch/lib/libc10.so)
frame #2: <unknown function> + 0x2e0a0e8 (0xfffff115a0e8 in /nix/store/c80vfzxhb5224yd4icls5k2dhwbidbbh-python3.10-torch-2.0.1/lib/python3.10/site-packages/torch/lib/libtorch_cpu.so)
frame #3: <unknown function> + 0x2e0d414 (0xfffff115d414 in /nix/store/c80vfzxhb5224yd4icls5k2dhwbidbbh-python3.10-torch-2.0.1/lib/python3.10/site-packages/torch/lib/libtorch_cpu.so)
frame #4: at::set_num_threads(int) + 0x2c (0xffffef01133c in /nix/store/c80vfzxhb5224yd4icls5k2dhwbidbbh-python3.10-torch-2.0.1/lib/python3.10/site-packages/torch/lib/libtorch_cpu.so)
frame #5: <unknown function> + 0x50eac4 (0xfffff5a4eac4 in /nix/store/c80vfzxhb5224yd4icls5k2dhwbidbbh-python3.10-torch-2.0.1/lib/python3.10/site-packages/torch/lib/libtorch_python.so)
<omitting python frames>

Fatal Python error: Aborted
```
This may be a related issue. https://github.com/pytorch/cpuinfo/issues/143
