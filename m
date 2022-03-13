From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudatoolkit: expose compute-sanitizer, nsys utilities
Date: Sun, 13 Mar 2022 21:04:20 +0000
Message-ID: <153542.c1066181768@nixpkgs.nixlore.dev>
In-Reply-To: <153542@nixpkgs.nixlore.dev>
References: <153542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153542#issuecomment-1066181768
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried patching the compute-sanitizer binary using `addOpenGLRunpath` ([82aa570](https://github.com/NixOS/nixpkgs/commit/82aa57071a5106790fb08c0087189241693f456d)), but it seems like something else might be needed. Even after the change, the following fails
> 
> ```
> $ nix-shell -I nixpkgs=. -p cudatoolkit_11_6 --command "nvcc memcheck_demo.cu && compute-sanitizer a.out"
> ```
> 
> but this succeeds when setting `LD_LIBRARY_PATH`:
> 
> ```
> $ nix-shell -I nixpkgs=. -p cudatoolkit_11_6 --command "nvcc memcheck_demo.cu && LD_LIBRARY_PATH=/run/opengl-driver/lib compute-sanitizer a.out"
> ```
> 
> I'm not sure if it makes sense, but I also tried patching the binary produced by `nvcc`, which also fails:
> 
> ```
> $ nix-shell -I nixpkgs=. -p cudatoolkit_11_6 addOpenGLRunpath --command "nvcc memcheck_demo.cu && addOpenGLRunpath a.out && compute-sanitizer a.out"
> ```

Hmm this is interesting... I'm not surprised that (1) fails, but I am surprised that (3) fails.

Brain dump of random things that I would take a look at:
* `patchelf --print-rpath` on `compute-sanitizer` and `a.out`
* `strace` on `compute-sanitizer a.out`
* `LD_DEBUG=all compute-sanitizer a.out`
