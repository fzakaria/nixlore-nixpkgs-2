From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 2.93.5 -> 3.0.0, keep old as blender_2_93, refactor, support wayland
Date: Mon, 06 Dec 2021 06:47:17 +0000
Message-ID: <148550.c986485993@nixpkgs.nixlore.dev>
In-Reply-To: <148550@nixpkgs.nixlore.dev>
References: <148550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148550#issuecomment-986485993
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Bad news:
OptiX support has to be removed (for now)

blender 3.0 requires OptiX 7.3 or later, but to download it one has to register on the nvidia developer portal, and we won't be able to redistribute it.
Archlinux removed it: https://github.com/archlinux/svntogit-community/blob/packages/blender/trunk/PKGBUILD#L57

Perhaps we could package blender-bin in the future with it added.

#### Good news:
You can run blender without cudaSupport and have cuda support.
That option is extremely misleading, it took long to figure out for me.
What it does is makes blender compile all the cuda kernels at the compile time.

By default blender compiles itself with dynload cuda support, it will try to dlopen the libcuda.so on the runtime, then will try to compile cuda kernel using nvcc first time you try to render with cuda (takes some time).

I was able to run blender with cuda like this:
```
NIXPKGS_ALLOW_UNFREE=1 nix shell n#cudatoolkit_11 --impure
export CYCLES_CUDA_EXTRA_CFLAGS="-I$(NIXPKGS_ALLOW_UNFREE=1 nix eval --raw n#cudatoolkit_11 --impure)/include"
export LD_LIBRARY_PATH=/run/opengl-driver/lib 
blender
```

So only thing have left is to figure out what to do so that blender won't be rebuilt.
I believe it is possible to spilt blender into two derivations, wrapped and unwrapped, then blender itself wont be rebuilt when you want to use cuda.
