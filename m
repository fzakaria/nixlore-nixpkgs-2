From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Mon, 04 Apr 2022 19:52:36 +0000
Message-ID: <167016.c1087950460@nixpkgs.nixlore.dev>
In-Reply-To: <167016@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#issuecomment-1087950460
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is lovely! It removes so many pain points of the current packaging. I built a couple of them (`cudaPackages.cuda_demo_suite`, `cudaPackages.cuda_gdb`, `cudaPackages.cuda_memcheck`).
My major comment on this PR is that I think we should be more generous with the `addOpenGLRunpath`. There's a lot of executables and libraries in there that do load `libcuda.so.1` via `dlopen()` and won't function properly if the `addOpenGLRunpath` is missing. I'm not aware of any way to check that in advance. Best approximation is to grep for `"libcuda.so.1"` in the binary.
This seems to "work" for the demo programs. In the case of cuda-gdb the `grep` doesn't work, but I'm still 90% sure that if `cuda-gdb` doesn't get the `/run/opengl-driver/lib` in the RUNPATH then it won't work as expected.

Anyway what do you think about just unconditionally running `addOpenGLRunpath` on all elf binaries that we can find? Then it's less likely something will slip through. I doubt it will hurt if we add one too many.
