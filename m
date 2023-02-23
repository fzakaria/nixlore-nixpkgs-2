From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docs: Questions about maintaining CUDA-related packaging
Date: Thu, 23 Feb 2023 01:14:03 +0000
Message-ID: <217780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217780
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Asking these questions here because it may provide the opportunity for more people to see and contribute.

For context, I used docker to the point of tears a while back and don't ever want to go back. I like Nix and Nixpkgs, so I've been trying to contribute to the CUDA ecosystem to get things up to speed. I've made a number of PRs toward that end recently, and doing so has taught me a fair amount of Nix and about the state of CUDA support.

The following are a list of questions I've had knocking around while I've worked on the PRs. I figure this might be a good way to gather some knowledge, informally, before trying to write it up or otherwise synthesize it. I read through the big PR from last year which involved most of the CUDA refactoring (<https://github.com/NixOS/nixpkgs/pull/167016>) prior to writing this.

I apologize in advance if I've missed any obvious resources.

## Proposal

The following questions and answers should either make their way into a FAQ or be incorporated into the CUDA documentation.

### Table of Contents

- [Problem](#problem)
- [Proposal](#proposal)
  - [Table of Contents](#table-of-contents)
  - [`sha256` vs. `hash`](#sha256-vs-hash)
  - [`autoAddOpenGLRunpathHook`](#autoaddopenglrunpathhook)
  - [Multi-output derivations](#multi-output-derivations)
  - [Supporting multiple versions of CUDA](#supporting-multiple-versions-of-cuda)
  - [Version bounds within `cudaPackages`](#version-bounds-within-cudapackages)
  - [Version bounds for consumers of `cudaPackages`](#version-bounds-for-consumers-of-cudapackages)
  - [Storing "meta" information](#storing-meta-information)
  - [Misc questions to be organized better later](#misc-questions-to-be-organized-better-later)
- [Checklist](#checklist)

### `sha256` vs. `hash`

Nix expects hashes provided by the `hash` attribute (e.g., for `fetchurl`) to be SRI hashes[^sri-hash]. SRI hashes are self-describing, so it's not necessary to specify the hash algorithm via the attribute name. Where possible, it is preferable to use `hash` instead of `sha256` to avoid confusion and to avoid the need to specify the hash algorithm -- there is an ongoing, Nixpkgs-wide effort to do so!

[^sri-hash]: https://developer.mozilla.org/en-US/docs/Web/Security/Subresource_Integrity

### `autoAddOpenGLRunpathHook`

Background on `autoAddOpenGLRunpathHook`, why we need it, and answers, courtesy of @samuela:

> Back in the olden days, one had to manually call patchelf to repair executable RUNPATHs. `addOpenGLRunpath` and subsequently `autoAddOpenGLRunpathHook` automate this process and removes confusion. What does this mean and why is any of it necessary? Well, binaries that depend on nvidia gpu access dynamically load driver libraries at runtime, esp. `libcuda.so`. This file is part of the kernel driver installation. On most Linux systems the kernel driver is available in a fixed, globally accessible location. The RUNPATH/RPATH is a section in the binary itself that determines where the executable will search for library files when dynamically loading, like `LD_LIBRARY_PATH` but embedded in the binary. So on conventional systems you just add `/foo/bar/nvidia/` to RUNPATH and you're set to go.
>
> However, NixOS operates differently: drivers live in the Nix store no different than any other kind of package. So how do we load these libraries? The NixOS solution is to symlink a special directory, currently `/run/opengl-driver/lib`, which points to the current graphics driver. Then you can load `libcuda.so` from there. But because this differs from external convention, we need to add this path into RUNPATH in order to keep everything running smoothly.
>
> Once upon a time, each package had to do this manually with patchelf. Now we have `addOpenGLRunpath` and `autoAddOpenGLRunpathHook` to automate the process for us.

1. How will I know when I need to use `autoAddOpenGLRunpathHook`?
    > If your binaries are complaining about not being able to load libraries, you probably need one of the hooks.
2. Does the hook replace the need to manually invoke `addOpenGLRunpath`?
   > Hopefully yes. If you come across a case where it does not work, it's likely a bug and should be reported.

### Multi-output derivations

Part of the goal of multi-output derivations is to allow for more granular control over what is installed. For example, if you only need the static library, you can install that without installing the shared library. This is especially useful for CUDA, where libraries are often dozens, if not hundreds, of megabytes in size.

1. What name should be used for the output containing static libraries?
   - Is there a consistent way of organizing shared vs. static across Nixpkgs?
     - I've seen `static` and `dev` used for this purpose.
   - Are they used / can they be used within Nixpkgs without breaking things? See <https://github.com/NixOS/nixpkgs/pull/167016#discussion_r843185356>.
2. Where do include files go?
   - Should they be in `dev` or `out`? Does it make sense to split at that granular of a level?
3. Does it make sense for `out` to contain files which are available in other outputs?
   - Should `out` be standalone/able to run without being joined with other outputs from the derivation? For example, should library files required to run a CUDA program be in `out`, `lib`, or both?

Added challenges, pointed out by @SomeoneSerge:

- NVidia ships `pkg-config` files with each of the redistributables
- However, packages use `FindCUDAToolkit.cmake` (if we're lucky), `FindCUDA.cmake` (if we're less lucky), or bazel (if they positively decided to torture us) to find the toolkit
  - None of these are aware of the `pkg-config` files
  - All of these expect the toolkit to be installed in a single directory (e.g., `CUDAToolkit_ROOT` or `CUDA_HOME`)
- Due to the expectation the toolkit is installed in a single directory, the `symlinkJoin` pattern emerges

### Supporting multiple versions of CUDA

1. What is the impetus to maintain multiple versions of CUDA?
   - Nothing beyond the trade-off of a little extra work for a larger supported install-base.
2. Is there something Nixpkgs is committed to?
   - There is no established commitment.
3. Does the Nixpkgs community have a clear idea of which packages rely on which versions of CUDA?
   - It can be determined mechanically by looking at Nixpkgs.

### Version bounds within `cudaPackages`

1. Different CUDA versions support different compute capabilities. What is the desired way to handle keeping track of this?
   - The current approach has a list of GPUs and information about the first (and optionally last) CUDA version to support them: <https://github.com/NixOS/nixpkgs/blob/cfb7a2bc29d046f3ad6540cd7db9eed4eb6c7ad6/pkgs/development/compilers/cudatoolkit/gpus.nix>.
   - With that, we derive supported capabilities given a specific version of cudaPackages to use.
2. For the Nixpkgs community at large, is there a best practice of including information about packages in the derivation vs. auxiliary files?
   - There was mention of something similar (<https://github.com/NixOS/nixpkgs/pull/217363#pullrequestreview-1309820479>) on a PR I have adding the same functionality to `cudnn`.

### Version bounds for consumers of `cudaPackages`

1. The source of some packages have a hard-coded list of supported compute capabilities. How should we handle such packages?
   - Two examples are `torch` and `magma`.
     - `torch`: <https://github.com/pytorch/pytorch/blob/v1.13.1/torch/utils/cpp_extension.py#L1751>
     - `magma` for CUDA: <https://bitbucket.org/icl/magma/src/16ae283407366881829b5f6055e3a1179fdb89dd/CMakeLists.txt#lines-175>.
     - `magma` for ROCm: <https://bitbucket.org/icl/magma/src/16ae283407366881829b5f6055e3a1179fdb89dd/CMakeLists.txt#lines-386>.
   - It is entirely possible that those packages do not support every compute capability or architecture the CUDA version supports. How should we handle this?
   - The direction I have taken so far is to add information into the derivation about the supported compute capabilities and architectures. This is then used to generate the appropriate flags for the package.
     - `torch`: <https://github.com/NixOS/nixpkgs/pull/217367/files#diff-59c22b0fc67d897077e55030166ca816d19c80b7767b2ad486bc0aaa2a772115>.
     - `magma`: <https://github.com/NixOS/nixpkgs/pull/217410/files#diff-8477c70c80bcca19eae2995acb33196e4b6cb57588f3c6eb2cea0860e5be7633>.

@SomeoneSerge found that `magma` specifically allows us to set `CMAKE_CUDA_ARCHITECTURES` to use architectures outside those in the `CMakeLists.txt`: <https://github.com/NixOS/nixpkgs/pull/218265/files#diff-989b55d62898864bff7cbba951ccdcdf5ff604fc917498863d2fb567efde542fR137>.

### Storing "meta" information

1. Information about GPUs, compute capabilities, and which packages support what is extremely useful and critical to ensuring that packages are built correctly. How should we store this information?
   - In the case that we're mirroring a JSON file locally, it should stay a JSON file. (Example being NVIDIA's CUDA redistributable.)
   - In the case that we're generating the information ourselves, we should use Nix.

### Misc questions to be organized better later

1. When we do override the C/C++ compilers by setting the CC/CXX environment variables, that doesn't change binutils, so (in my case) I still see ar/ranlib/ld and friends from gcc12 being used. Is that a problem? I don't know if version bumps to those tools can cause as much damage as libraries compiled with different language standards.
2. If a package needs to link against `libcuda.so` specifically, what's the best way to make the linker aware of those stubs? I set `LIBRARY_PATH` and that seemed to do the trick: <https://github.com/NixOS/nixpkgs/pull/218166/files#diff-ab3fb67b115c350953951c7c5aa868e8dd9694460710d2a99b845e7704ce0cf5R76>
3. Is it better to set environment variables as `env.BLAG = "blarg"` (I saw a tree-wide change about using `env` because of "structuredAttrs") in the derivation or to export them in the shell, in something like `preConfigure`?
4. Do we have any infrastructure (like CI) besides cachix?
5. What populates our cachix?
6. What's the storage limit for our cachix (meaning, is the number of derivations we host a result of limited compute, storage, or both)?
7. If it's not CI populating the cache, what's the process for getting permissions to push to it?

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

cc @NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217780
