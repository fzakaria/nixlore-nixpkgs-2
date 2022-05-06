From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: add CUDALink support
Date: Fri, 06 May 2022 18:37:03 +0000
Message-ID: <164333.c1119901454@nixpkgs.nixlore.dev>
In-Reply-To: <164333@nixpkgs.nixlore.dev>
References: <164333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164333#issuecomment-1119901454
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@herberteuler `/run/opengl-driver` is a "special directory". It links to the current kernel driver -- either in /nix/store on NixOS systems, or elsewhere on non-NixOS systems. The canonical approach is for packages to add `/run/opengl-driver` to their RUNPATH, usually via `addOpenGLRunpath`, so that the dynamic linker puts everything together at runtime. On non-NixOS systems nixGL helps to make this flow work.

I would recommend trying something like (untested)
```
  cudaEnv = runCommand "mathematica-cuda" {} ''
    mkdir -p $out
    ${lndir}/bin/lndir ${cudatoolkit} $out
    ln -s /run/opengl-driver/lib/libcuda.so.1 $out/lib
  '';
```
The symlink will be broken at build time but hopefully it would later work at run time. If that doesn't work, there's always the option of creating a small wrapper program to handle all of the nasty linking before invoking Mathematica.

I would also suggest debugging how Mathematica works on officially supported systems. AFAIU it is not normally the case that CUDA and the driver directories are intermingled in other OSes either, so it's not clear to me how it works on eg Ubuntu. (Though cudatoolkit does contain a stub version of `libcuda.so`.)

Mathematica sure seems to have some strange ideas about CUDA and NVIDIA drivers :P
