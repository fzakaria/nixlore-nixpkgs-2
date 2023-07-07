From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] cudaPackages: add jetson support
Date: Fri, 07 Jul 2023 12:01:56 +0000
Message-ID: <242050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242050
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

It's a pretty small patch recovering jetson support as originally attempted in https://github.com/NixOS/nixpkgs/pull/194791, hopefully can be merged without any extra effort once ofborg goes through. I successfully built `cuda_nvcc` on an nvidia jetson host. One prerequisite for getting more complex stuff to work (like pytorch) would be https://github.com/NixOS/nixpkgs/pull/233581

CC https://github.com/NixOS/nixpkgs/pull/158350 @NixOS/cuda-maintainers 

###### Things done


- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

```
❯ nix eval .#cudaPackages.cuda_nvcc.manifestAttribute
"linux-x86_64"
❯ nix eval .#cudaPackages.cuda_nvcc.meta.platforms
[ "aarch64-linux" "powerpc64le-linux" "x86_64-linux" ]
❯ nix eval .#pkgsCross.aarch64-multiplatform.cudaPackages.cuda_nvcc.manifestAttribute
"linux-aarch64"
❯ nix eval .#pkgsCross.aarch64-multiplatform.cudaPackages.cuda_nvcc.meta.platforms
[ "aarch64-linux" "powerpc64le-linux" "x86_64-linux" ]
```

###### What doesn't work

Idk how to use cross, but I tried this on an x86-64 host and it failed:

```
❯ NIXPKGS_ALLOW_UNFREE=1 nix build --impure .#pkgsCross.aarch64-multiplatform.cudaPackages.cuda_nvcc
...
       > error: auto-patchelf could not satisfy dependency libstdc++.so.6 wanted by /nix/store/9kv83k8nnnaxhv7wy2h27k15ww61xc75-cuda_nvcc-aarch64-unknown-linux-gnu-11.8.89/bin/__nvcc_device_query
       > error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/9kv83k8nnnaxhv7wy2h27k15ww61xc75-cuda_nvcc-aarch64-unknown-linux-gnu-11.8.89/bin/__nvcc_device_query
...
       > auto-patchelf failed to find all the required dependencies.
...
       For full logs, run 'nix log /nix/store/rmb71904ksdm8sbkn8wscnrzihvp5nkb-cuda_nvcc-aarch64-unknown-linux-gnu-11.8.89.drv'.
```

It's a shot in the dark, but I think this might be related to https://github.com/NixOS/nixpkgs/issues/226165

---
GitHub: https://github.com/NixOS/nixpkgs/pull/242050
base-commit: 876247c5f4732d49b18484f6dcd8a5fbff0891db
