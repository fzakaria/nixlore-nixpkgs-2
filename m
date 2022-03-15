From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudatoolkit: expose compute-sanitizer, nsys utilities
Date: Tue, 15 Mar 2022 01:18:55 +0000
Message-ID: <153542.c1067463062@nixpkgs.nixlore.dev>
In-Reply-To: <153542@nixpkgs.nixlore.dev>
References: <153542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153542#issuecomment-1067463062
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I managed to fix the issue with compute-sanitizer previously needing `LD_LIBRARY_PATH` in b705ef9 (the libs under `cuda_sanitizer_api/compute-sanitizer` needed patching with `addOpenGLRunpath`). This now works as expected:

```console
$ nix-shell -I nixpkgs=../nixpkgs -p cudatoolkit_11_6 --command "nvcc memcheck_demo.cu && compute-sanitizer a.out"
```

`nsys` had the same issue (fixed in 45ac41d) plus another one of needing to `patchelf --set-rpath` to include `$out/target-linux-x64` (f74d3c8).

Thanks for the tip about `LD_DEBUG=libs`. That was really useful to track down the issues.
