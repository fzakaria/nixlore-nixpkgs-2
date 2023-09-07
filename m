From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages.nccl: provide split outputs in the same vein as the rest of cudaPackages
Date: Thu, 07 Sep 2023 19:37:25 +0000
Message-ID: <253900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253900
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

NCCL does not provide outputs in the same fashion as the rest of `cudaPackages`. For example, `dev` had a dependency on `out` and provides both headers and the static library.

This causes slight bloat when used in downstream derivations where it would be beneficial to separate the provided components. For example, PyTorch requires headers and either the dynamic or static library. In https://github.com/NixOS/nixpkgs/pull/249259, PyTorch switches to the `dev` output. While ideally this would pull only the static library and includes into the closure, due to `dev`'s dependency on `out` (the default unless the hook providing multiple outputs is overridden), the dynamic library is also pulled in.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253900
