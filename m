From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.cuda.cuda-{,library-}sample_*: Init at supported CUDA toolkit versions
Date: Sun, 14 Mar 2021 08:57:39 +0000
Message-ID: <115994.c798871865@nixpkgs.nixlore.dev>
In-Reply-To: <115994@nixpkgs.nixlore.dev>
References: <115994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115994#issuecomment-798871865
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @knedlsepp I don't think so? I've had some issues with the cuda-library-samples ones, but on both RHEL and nixos they ran with an LD_LIBRARY_PATH for NVidia proprietary things, not OpenGL.

The cuda libraries are put into `/run/opengl-driver/lib` on NixOS, which makes it possible to run software relying on CUDA without touching the LD_LIBRRARY_PATH. As for most things nixpkgs there's no right answer, but you can find that pattern of using the addOpenGLRunpath for most of the cuda-related packages. (Some incorrectly link against a hard-coded linuxPackages.nvidia_x11, which doesn't guarantee it matches the version installed globally on your system and then break. I've been trying to get a PR ready to get rid of that. https://github.com/knedlsepp/nixpkgs/commit/365e9a8d8de81e8d6ba70276379a80c941d6e6ee )
As for running on non-NixOS I've had good success with replicating the NixOS way und Putting the libcuda into the same directory.
(I want nix binaries to "just work" on my HPC system without users having to mess with LD_LIBRARY_PATH, which has caused me pain more often than not)

All of this works so well that I'd even be in favour of adding a hook to nixpkgs so that all programs that have cudatoolkit as a nativeBuildInput should receive the /run/opengl-driver/lib rpath similar to autopatchelfhook as soon as they have libcuda.so.1 somewhere in the binary (to catch all cases of dlopen)
