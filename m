From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.torch: "unbundle" git submodules
Date: Thu, 22 Jun 2023 15:02:53 +0000
Message-ID: <239211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239211
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Pytorch "vendors" a number of dependencies via [git-submodules](https://github.com/pytorch/pytorch/blob/37fd54751892f55b22463690cd13044484c4b694/.gitmodules). The bundled libraries are complex enough that they suffer from the "cabal hell"/the "diamond problem"[^1]. The Nixpkgs' pytorch expression currently keeps the submodules as is, which means that:

- ...we cannot configure or consistently apply patches to torch's dependencies,
- cannot control the bootstrap process,
- and potentially suffer the increased build times (as we cannot cache the built dependencies as separate store paths)
- and increased closure sizes.

Pytorch's CMakeLists implement a custom mechanism, [`USE_SYSTEM_LIBS`](https://github.com/pytorch/pytorch/blob/0d653730ce4314c4c48da0e336c1e1c6259ada28/setup.py#L204-L207), that partially recovers the ability for dependency injection. Nonetheless, unbundling _all_ of the vendored libraries apparently still takes substantial patching[^1][^2][^3][^4].


The Guix-HPC project has, apparently, made great progress addressing this issue[^1][^2]. Nixpkgs needs to catch up, but also we need to work with the upstream to render patching unnecessary.

[^1]: "What's in a package": https://hpc.guix.info/blog/2021/09/whats-in-a-package/
[^2]: "[PATCH 00/31] Unbundle and update python-pytorch": https://issues.guix.gnu.org/69591
[^3]: "PyTorch with ROCm": https://lists.gnu.org/archive/html/guix-devel/2024-03/msg00242.html
[^4]: https://codeberg.org/dtelsing/Guix-HPC/commit/5da1afd389d5a0adcca83538d50c0a785f81eb29

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239211
