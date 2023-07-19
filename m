From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.setupCudaHook: init
Date: Wed, 19 Jul 2023 20:15:20 +0000
Message-ID: <233581.c1642694135@nixpkgs.nixlore.dev>
In-Reply-To: <233581@nixpkgs.nixlore.dev>
References: <233581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233581#issuecomment-1642694135
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure I understand what each of these hooks does and why they are all necessary. Do you think you could give a quick breakdown of what's happening here and how these 3 new hooks interface with CMAKE?

There's now just one "public" hook, namely `setupCudaHook`.

Its main purpose is to scan through the new package's `buildInputs` and extend `CUDAToolkit_ROOT` and `CUDAToolkit_INCLUDE_DIR` environment variables whenever it finds a dependency from cudatoolkit. The way it distinguishes between cuda and non-cuda dependencies is it checks for existence of `"$package/nix-support/include-in-cudatoolkit-root"`. The latter is created for `cudaPackages.cudatoolkit` and the redist `cudaPackages` by means of an internal hook, `markForCudatoolkitRootHook`. This is kind of ugly but works

The main hook also sets some nvcc flags, mostly to make `enable_language(CUDA)` work in CMake. I think, though, we can implement the support for non-CMake workflows in this same hook later as well.

EDIT: Because of bootstrapping issues, I temporarily moved parts of  `setupCudaHook` to `cuda_nvcc.setupHook`. These are still `enable_language(CUDA)`-related. I think in future we should drop `depsTargetTargetPropagated`, and then we can merge everything into one hook again
