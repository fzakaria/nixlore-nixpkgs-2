From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tiny-cuda-nn: Build fails due to unquoted environment variable export
Date: Mon, 19 Jun 2023 16:22:16 +0000
Message-ID: <238617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238617
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Originally spotted by @nviets (thank you!).

### Steps To Reproduce

Steps to reproduce the behavior (assuming `allowUnfree` and `cudaSupport` are both `true`):

`nix build .#tiny-cuda-nn`

### Build log

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/v6q53k8zlkm2ccd8dlms65fwm65xzp0k-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
/nix/store/j0xzghjmynydvw37zihdbw598j0iwly9-stdenv-linux/setup: line 127: 61: command not found
/nix/store/j0xzghjmynydvw37zihdbw598j0iwly9-stdenv-linux/setup: line 144: pop_var_context: head of shell_variables not a function context
```

### Additional context

The `TCNN_CUDA_ARCHITECTURES` environment variable contains semicolons and must be quoted, otherwise bash will interpret the semicolons as command separators.

https://github.com/NixOS/nixpkgs/blob/6764cc2a0909396c435ee4c915c72c7db1be6bae/pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix#L83-L85

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238617
