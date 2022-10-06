From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] cudaPackages_11_8: init, with support for jetsons
Date: Thu, 06 Oct 2022 19:27:07 +0000
Message-ID: <194791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194791
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

CUDA 11.8 has been [released](https://developer.nvidia.com/blog/cuda-toolkit-11-8-new-features-revealed/), this time including redist packages for [jetsons](https://developer.nvidia.com/blog/simplifying-cuda-upgrades-for-nvidia-jetson-users/).
This PR adds cuda 11.8 redist packages with "x86_64-linux" and "aarch64-linux" platforms.
This also packages cudnn 8.6.0 (x86_64 only), since 8.4.0 doesn't officially support cuda 11.8.

Jetson support is still very limited in that there's still not redist packages for CUDNN on aarch64-linux (-> we cannot build pytorch).
I haven't meaningfully tested jetson support yet.


###### Things done

- `nix build --impure .#cudaPackages_11_8.libcublas` on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
- [Scheduled a nixpkgs-unfree rebuild](https://hercules-ci.com/github/SomeoneSerge/nixpkgs-unfree/jobs/2165)


###### Notify maintainers

@NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/194791
base-commit: 00fd6432482219941b7ee3d4669f707f5911e73d
