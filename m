From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: split outputs
Date: Mon, 03 Apr 2023 21:12:39 +0000
Message-ID: <224533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224533
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

A tracking issue, redirected from https://github.com/NixOS/nixpkgs/issues/217780
 
Currently our `build-cuda-redist-package.nix` puts static archives, executables, and headers with shared libraries into the same output. This means we cannot meaningfully separate `buildInputs` from `nativeBuildInputs`, and that  CUDAToolkit's static archives end up in runtime closures for packages like jax and pytorch.

Splitting the outputs should be trivial: add an output in `build-cuda-redist-package.nix`, move `.a` files to the new output.
There is a chance of breaking discovery for downstream packages though, which may take time to fix

CC @NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224533
