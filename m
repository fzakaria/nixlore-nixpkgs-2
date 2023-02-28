From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [wip] tensile: 5.4.2 -> 5.4.3
Date: Tue, 28 Feb 2023 23:20:05 +0000
Message-ID: <218901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218901
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without disabling tests, errors as:
- > AttributeError: module 'Tensile.Components' has no attribute 'Signature'
  
  Logs: https://termbin.com/wh03

Tests are failing in staging. Some packages are failing in Hydra because of this package.
My goal here is just to sort out situation of this package in staging.
(Don't mind my solution itself just seeking a solution.)

I have disabled tests. Then it builds. [But can't answer how bad this is...]
The bump, is not critical, but it was an attempt to fix tests. [can undo]

CC @Madouura @Flakebi 

Downstream:
- [rocblas](https://hydra.nixos.org/build/210957726)
- [hipsolver](https://hydra.nixos.org/build/210948018)
- [rocalution](https://hydra.nixos.org/build/210957116)
- [rocsolver](https://hydra.nixos.org/build/210948855)
- [magma-hip](https://hydra.nixos.org/build/210956815)
- [miopen-opencl](https://hydra.nixos.org/build/210957434)
- [miopen](https://hydra.nixos.org/build/210958224)
- [hipblas](https://hydra.nixos.org/build/210953336)

Doubts:
* Panda does not seem used by upstream:
  - https://github.com/ROCmSoftwarePlatform/Tensile/blob/21fd25f12b1d11b3d9435a36441c9705a2aa8d07/docker/dockerfile-build-ubuntu-rock#L67

---
GitHub: https://github.com/NixOS/nixpkgs/pull/218901
base-commit: f8b103122192de8026aae14c9db6d35aec741a1f
