From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudatoolkit: expose compute-sanitizer, nsys utilities
Date: Sun, 13 Mar 2022 20:58:31 +0000
Message-ID: <153542.c1066180952@nixpkgs.nixlore.dev>
In-Reply-To: <153542@nixpkgs.nixlore.dev>
References: <153542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153542#issuecomment-1066180952
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried patching the compute-sanitizer binary using `addOpenGLRunpath` (82aa570), but it seems like something else might be needed. Even after the change, the following fails
``` console
$ nix-shell -I nixpkgs=. -p cudatoolkit_11_6 --command "nvcc memcheck_demo.cu && compute-sanitizer a.out"
```
but this succeeds when setting `LD_LIBRARY_PATH`:
``` console
$ nix-shell -I nixpkgs=. -p cudatoolkit_11_6 --command "nvcc memcheck_demo.cu && LD_LIBRARY_PATH=/run/opengl-driver/lib compute-sanitizer a.out"
```
I'm not sure if it makes sense, but I also tried patching the binary produced by `nvcc`, which also fails:
``` console
$ nix-shell -I nixpkgs=. -p cudatoolkit_11_6 addOpenGLRunpath --command "nvcc memcheck_demo.cu && addOpenGLRunpath a.out && compute-sanitizer a.out"
```
