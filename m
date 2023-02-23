From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docs: Questions about maintaining CUDA-related packaging
Date: Thu, 23 Feb 2023 21:51:39 +0000
Message-ID: <217780.c1442477719@nixpkgs.nixlore.dev>
In-Reply-To: <217780@nixpkgs.nixlore.dev>
References: <217780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217780#issuecomment-1442477719
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @ConnorBaker, thanks for your interest in CUDA development and contributions so far! These are all fair questions. I'll try to answer as many as possible.

First of all, for some context the @NixOS/cuda-maintainers team [was created here](https://discourse.nixos.org/t/announcing-the-nixos-cuda-maintainers-team-and-a-call-for-maintainers/18074). We maintain a few things: Thanks to the generosity of @domenkozar and Cachix we have a [build cache](https://app.cachix.org/cache/cuda-maintainers#pull). @SomeoneSerge has built some great infrastructure that regularly builds packages like TF/JAX/PyTorch/etc with `cudaSupport = true` and pushes the results into the cache. I maintain [nixpkgs-upkeep](https://github.com/samuela/nixpkgs-upkeep), a CI system that fills in some gaps left by Hydra, nixpkgs flagship CI. Since cuda does not fall under the strict definition of "free" software, Hydra refuses to test any packages that use it. nixpkgs-upkeep regularly builds a subset of packages with `cudaSupport = true` and auto-reports failures (which are more common than you'd think!). Most importantly we review PRs, write documentation, and provide support.

Folks can reach us via @NixOS/cuda-maintainers or on matrix chat in the #cuda:nixos.org channel.

Onto the questions!

> On sha256 vs. hash

There is an ongoing, Nixpkgs-wide migration to using SRI hashes and the `hash` argument, which is intended to be more future-proof. More info here: https://nixos.wiki/wiki/Nix_Hash

> How will I know when I need to use autoAddOpenGLRunpathHook?

Back in the olden days, one had to manually call patchelf to repair executable RUNPATHs. `addOpenGLRunpath` and subsequently `autoAddOpenGLRunpathHook` automate this process and removes confusion. What does this mean and why is any of it necessary? Well, binaries that depend on nvidia gpu access dynamically load driver libraries at runtime, esp. `libcuda.so`. This file is part of the kernel driver installation. On most Linux systems the kernel driver is available in a fixed, globally accessible location. The RUNPATH/RPATH is a section in the binary itself that determines where the executable will search for library files when dynamically loading, like `LD_LIBRARY_PATH` but embedded in the binary. So on conventional systems you just add `/foo/bar/nvidia/` to RUNPATH and you're set to go. 

However, NixOS operates differently: drivers live in the Nix store no different than any other kind of package. So how do we load these libraries? The NixOS solution is to symlink a special directory, currently `/run/opengl-driver/lib`, which points to the current graphics driver. Then you can load `libcuda.so` from there. But because this differs from external convention, we need to add this path into RUNPATH in order to keep everything running smoothly.

Once upon a time, each package had to do this manually with patchelf. Now we have `addOpenGLRunpath` and `autoAddOpenGLRunpathHook` to automate the process for us. tl;dr if your binaries are complaining about not being able to load libraries, you probably need one of the hooks.

> Does the hook replace the need to manually invoke addOpenGLRunpath?

Hopefully yes. If you come across a case where it does not work, it's likely a bug and should be reported.

> Are there cases where it should not be used? See last comment on https://github.com/NixOS/nixpkgs/pull/167016#issuecomment-1087950460.

I'm not sure if I understand what you mean by the link... the last is comment is from @nixos-discourse. In any case, if your package build and runs without it, then no need.

> On multi-output derivations

These are good questions, but outside my wheelhouse... I wonder if nixpkgs has a recommended path for these things?

> What is the impetus to maintain multiple versions of CUDA? Is there something Nixpkgs is committed to? Does the Nixpkgs community have a clear idea of which packages rely on which versions of CUDA?

Personally I'm in favor of culling old versions of CUDA, but previously there was some pushback that the cost of keeping them was relatively small. You can find out which packages use which versions by searching the nixpkgs dependency tree (or source). As much as possible we try to keep packages on mainline `cudaPackages`. So older CUDA versions should not have any consumers.

> Different CUDA versions support different compute capabilities. What is the desired way to handle keeping track of this?

Prior art is to just keep a list, but we're open to different solutions here. We're always looking for refactors that simplify things.

> Information about GPUs, compute capabilities, and which packages support what is extremely useful and critical to ensuring that packages are built correctly. How should we store this information?

This is constantly evolving. Just having everything written down in code is an improvement to begin with. I believe Nix to be the best language for that, keeping it Nix-all-the-way-down. We'll prob keep refactoring and refining things here over time. I'm sure that more opportunities for refactors will present themselves down the road!
