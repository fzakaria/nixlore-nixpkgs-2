From: "Robin-Everaars" <Robin-Everaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dlib: CUDA builds ignore cudaCapabilities and fall back to nvcc's default arch
Date: Sun, 13 Dec 2026 13:31:26 +0000
Message-ID: <601856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/601856
X-GitHub-Login: Robin-Everaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

With `cudaSupport = true`, `dlib` and `python3Packages.dlib` are not built for `cudaCapabilities`. They get nvcc's default architecture instead.

`pkgs/by-name/dl/dlib/package.nix` passes `-DDLIB_USE_CUDA_COMPUTE_CAPABILITIES=...`, but dlib 20 no longer reads that variable: it only survives as a docstring in `dlib/CMakeLists.txt` (line 158, same on dlib master). dlib now takes the architecture from `CMAKE_CUDA_ARCHITECTURES` or the `CUDAARCHS` environment variable and otherwise sets `CMAKE_CUDA_ARCHITECTURES native`. The sandbox has no GPU, so the `python3Packages.dlib` build log shows:
```
-- Enabling CUDA support for dlib.  DLIB WILL USE CUDA using cuda arch native.  If you don't want to use that arch set the CUDAARCHS env var or CMAKE_CUDA_ARCHITECTURES cmake variable.
nvcc warning : Cannot find valid GPU for '-arch=native', default arch is used
```
For `python3Packages.dlib` the inherited `cmakeFlags` do not reach CMake at all today (the `Invoking CMake setup` line lists only setup.py's own `-D` flags). #601698 fixes that plumbing, but the flag it would forward is the one dlib ignores, so the architecture stays `native` after it lands.

On an RTX 5090 (`sm_120`) with `cudaPackages_12_9`, `cuobjdump --list-elf` on `_dlib_pybind11*.so` lists only `sm_52` cubins. Every dlib kernel is JIT-compiled from PTX on first use. With `CUDA_DISABLE_PTX_JIT=1` the first CNN detection fails:
```
RuntimeError: Error while calling cudaOccupancyMaxPotentialBlockSize(&num_blocks,&num_threads,K) in file /build/source/dlib/cuda/cuda_utils.h:164. code: 223, reason: PTX JIT compilation was disabled
```
The JIT costs seconds in every process that has no warm JIT cache. That was enough to make howdy face authentication time out, since its PAM helper runs without one. An earlier build against CUDA 13.4 failed outright at the same call with code 222, because the installed driver could not JIT that PTX.

### Steps to reproduce

1. Build `python3Packages.dlib` with `cudaSupport = true` and `cudaCapabilities = [ "12.0" ]` (here through an overlay: `dlib = prev.dlib.override { cudaSupport = true; cudaPackages = prev.cudaPackages_12_9; };`).
2. Run `cuobjdump --list-elf <out>/lib/python3.14/site-packages/_dlib_pybind11*.so`.
3. Only `sm_52` ELF files are listed.

### Expected behaviour

A cubin for every entry in `cudaCapabilities` (here `sm_120`).

### Workaround

This works for the Python package:
```nix
python3Packages.dlib.overridePythonAttrs (old: {
  env = (old.env or { }) // {
    CUDAARCHS = cudaPackages.flags.cmakeCudaArchitecturesString;
  };
})
```
The build log then says `using cuda arch 120`, `cuobjdump` lists `sm_120` cubins and the detection runs with `CUDA_DISABLE_PTX_JIT=1`.

For the package itself, replacing the `DLIB_USE_CUDA_COMPUTE_CAPABILITIES` flag with `(lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaPackages.flags.cmakeCudaArchitecturesString)` looks like the matching fix (not tested here). With #601698 it would reach the Python package as well.

### Additional context

dlib master keeps the same CMake logic, so the 20.1 update (#588406) does not change this.

### Metadata

- nixpkgs: 478c8314389ef60a6286b825d8ab363ab62f73bd, x86_64-linux
- dlib 20.0.1, `cudaPackages_12_9`, cuDNN 9.28.1.4, NVIDIA driver 620.85.02

### Notify maintainers

@christopherpoole @NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/601856
