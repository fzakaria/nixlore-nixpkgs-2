From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Tracking] ROCm packages
Date: Wed, 26 Oct 2022 10:38:47 +0000
Message-ID: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking issue for [ROCm](https://github.com/RadeonOpenCompute/ROCm) derivations.

https://user-images.githubusercontent.com/93990818/203688591-27e82976-e396-4e01-9de8-f60432ba8ab1.jpg</img>

## Key
- Package
  - Dependencies

## WIP
-

## Ready
-

## TODO

- [ ] Add CUDA options to all derivations that can use a CUDA backend
- [ ] Implement tests using a system like #200757
  - Use the solution from #261155
- [ ] Implement building any missed documentation
- [ ] Implement ROCm into tensorflow
- [ ] Add [hipBLASLt](https://github.com/ROCm/hipBLASLt) (required by https://github.com/NixOS/nixpkgs/pull/288644#issuecomment-2045283055)
- [ ] Optimize closures
  - [ ] https://github.com/NixOS/nixpkgs/issues/276846
  - [ ] https://github.com/NixOS/nixpkgs/issues/242401
- [ ] https://github.com/NixOS/nixpkgs/issues/301937

## Merged
- [x] #197838
- [x] #198770
- [x] #199324
- [x] #200705
- [x] #199574
- [x] #202373
- [x] #202649
- [x] #202685
- [x] #203235
- [x] #202476
- [x] #203412
- [x] #204378
- [x] #206421
- [x] #206995
- [x] #213208
- [x] #214339
- [x] #214606
- [x] #258328
- [x] #260299
- [x] #261180
- [x] #261578
- [x] #262823
- [x] #262750
- [x] #262798
- [x] #274980

## ROCm-related
- #261155
- #263048

## Notes
- Update command: ``nix-shell maintainers/scripts/update.nix --argstr commit true --argstr keep-going true --arg predicate '(path: pkg: builtins.elem (pkg.pname or null) [ "rocm-llvm-llvm" "rocm-core" "rocm-cmake" "rocm-thunk" "rocm-smi" "rocm-device-libs" "rocm-runtime" "rocm-comgr" "rocminfo" "clang-ocl" "rdc" "rocm-docs-core" "hip-common" "hipcc" "clr" "hipify" "rocprofiler" "roctracer" "rocgdb" "rocdbgapi" "rocr-debug-agent" "rocprim" "rocsparse" "rocthrust" "rocrand" "rocfft" "rccl" "hipcub" "hipsparse" "hipfort" "hipfft" "tensile" "rocblas" "rocsolver" "rocwmma" "rocalution" "rocmlir" "hipsolver" "hipblas" "miopengemm" "composable_kernel" "half" "miopen" "migraphx" "rpp-hip" "mivisionx-hip" "hsa-amd-aqlprofile-bin" ])'``

## Won't implement
- [ROCmValidationSuite](https://github.com/ROCm-Developer-Tools/ROCmValidationSuite)
  - Too many assumptions, not going to rewrite half the cmake files
- [rocm_bandwidth_test](https://github.com/RadeonOpenCompute/rocm_bandwidth_test)
  - Not really needed, will implement on request
- [atmi](https://github.com/RadeonOpenCompute/atmi)
  - Out-of-date
- [aomp](https://github.com/ROCm-Developer-Tools/aomp)
  - We basically already do this
- Implement ``strictDeps`` for all derivations
  - Seems pointless now and I don't see many other derivations doing this

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197885
