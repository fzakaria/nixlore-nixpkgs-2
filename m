From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: no split-output overrides
Date: Thu, 07 Sep 2023 14:29:53 +0000
Message-ID: <253867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253867
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Taking `libcusolver` as an example, which has a dependency on `libcublas` (and from CUDA 12.1 onwards, `libcusparse`):

https://github.com/NixOS/nixpkgs/blob/c1ad2e74a2bea3f2a83f1b188d0ac8e9673cb74c/pkgs/development/compilers/cudatoolkit/redist/overrides.nix#L28-L39

While the override adds the dependency on the library, it does so in a way that adds the dependency to *every* output. In reality, the dependency should only be injected into the `lib` output (which would propagate to `out`, a dependent of `lib`).

This creates unnecessary closure bloat.

@NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253867
