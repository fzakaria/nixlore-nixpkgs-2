From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] python3Packages.torch: fix build with gcc 12
Date: Mon, 06 Feb 2023 09:48:31 +0000
Message-ID: <214887.c1418799556@nixpkgs.nixlore.dev>
In-Reply-To: <214887@nixpkgs.nixlore.dev>
References: <214887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214887#issuecomment-1418799556
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, log from the failure:
```
Performing C SOURCE FILE Test NNPACK_ARCH_IS_X86_32 failed with the following output:
Change Dir: /tmp/nix-build-python3.10-torch-1.13.1.drv-1/source/build/CMakeFiles/CMakeScratch/TryCompile-01Emo4

Run Build Command(s):/nix/store/0p0rgsa68yywqndpz3hbxi5ra8z560ig-ninja-1.11.1/bin/ninja cmTC_3f1b0 && [1/2] Building C object CMakeFiles/cmTC_3f1b0.dir/src.c.o
FAILED: CMakeFiles/cmTC_3f1b0.dir/src.c.o 
/nix/store/hkj2pn7z2v6rl5ifp98w2dgmdg7c33v1-clang-wrapper-11.1.0/bin/clang -DNNPACK_ARCH_IS_X86_32  -std=gnu11 -MD -MT CMakeFiles/cmTC_3f1b0.dir/src.c.o -MF CMakeFiles/cmTC_3f1b0.dir/src.c.o.d -o CMakeFiles/cmTC_3f1b0.dir/src.c.o -c /tmp/nix-build-python3.10-torch-1.13.1.drv-1/source/build/CMakeFiles/CMakeScratch/TryCompile-01Emo4/src.c
warning: unknown warning option '-Werror=maybe-uninitialized'; did you mean '-Werror=uninitialized'? [-Wunknown-warning-option]
/tmp/nix-build-python3.10-torch-1.13.1.drv-1/source/build/CMakeFiles/CMakeScratch/TryCompile-01Emo4/src.c:3:10: error: AVX only on x86_64
        #error AVX only on x86_64
         ^
1 warning and 1 error generated.
```
