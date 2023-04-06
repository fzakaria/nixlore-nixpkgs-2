From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.cudatoolkit: use nix-built dependencies to avoid spurious failures
Date: Thu, 06 Apr 2023 11:54:57 +0000
Message-ID: <224646.c1498945232@nixpkgs.nixlore.dev>
In-Reply-To: <224646@nixpkgs.nixlore.dev>
References: <224646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224646#issuecomment-1498945232
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @aaronmondal! Yup, that's my fault, I should've tested `cudaPackages_12` when we were merging https://github.com/NixOS/nixpkgs/pull/178440. Will try and fix that in https://github.com/NixOS/nixpkgs/pull/224986

Note that we are trying to get rid of the legacy `cudaPackages.cudatoolkit` and switch to the redistributable `cudaPackages.{lib,cuda_}*` packages (e.g. `cuda_cudart` or `libcublas`)

> I'm a bit confused because grepping not found in the log below doesn't even find libcuda itself

Oh 🙃 this is actually intended! Libcuda is the userspace driver which has to go hand in hand with the system's `.ko` module. For this reason we never link `libcuda.so` directly, but we deploy current driver's `libcuda.so` impurely at `/run/opengl-driver/lib/libcuda.so` in NixOS, and we add `/run/opengl-driver/lib` to all our binaries' Runpaths using `addOpenGLRunpath` or `cudaPackages.autoAddOpenGLRunpathHook`. This is also why we never use `nvidia_x11` directly either
