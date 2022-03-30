From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.pytorchWithCuda: uses unsupported cudatoolkit 10.1
Date: Wed, 30 Mar 2022 10:55:36 +0000
Message-ID: <166403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166403
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Since pytorch 1.10, `pytorchWithCuda` requires cuda `>= 10.2`.
Currently, `cudatooklit = cudatoolkit_10 = cudatooklit_10_1`.

Build log: [/nix/store/mdz5mgadv4bg86533g4s9i2diixrxl2z-python3.9-pytorch-1.10.2.drv](https://hercules-ci.com/accounts/github/SomeoneSerge/derivations/%2Fnix%2Fstore%2Fmdz5mgadv4bg86533g4s9i2diixrxl2z-python3.9-pytorch-1.10.2.drv?via-job=f5fc6166-1af1-4d2f-ae08-ad09efb62b6b)

### Steps To Reproduce
Steps to reproduce the behavior:

```nix
with (import ./. {
  config.allowUnfree = true;
  config.cudaSupport = true;
});

mkShell {
  buildInputs = [
    python3Packages.pytorch
  ];
}
```
### Expected behavior
Pytorch builds

### Additional context

```
CMake Error at cmake/public/cuda.cmake:42 (message):
  PyTorch requires CUDA 10.2 or above.
```

### Notify maintainers

- [cuda-maintainers](https://github.com/orgs/NixOS/teams/cuda-maintainers)
- @teh
- @thoughtpolice 
- @tscholak

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166403
