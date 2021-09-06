From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatoolkit_11_{3,4}: init at 11.{3,4}.1
Date: Mon, 06 Sep 2021 00:11:56 +0000
Message-ID: <136655.c913253207@nixpkgs.nixlore.dev>
In-Reply-To: <136655@nixpkgs.nixlore.dev>
References: <136655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136655#issuecomment-913253207
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I added tests for the new cudatoolkit versions in https://github.com/NixOS/nixpkgs/pull/136655/commits/803b04246498f2731ead99d22703fdcf5a16f31b. Some of the tests relied on cutensor which required adding new cutensor versions in https://github.com/NixOS/nixpkgs/pull/136655/commits/6f9f432136bd5e1515479348cc416d77a887fcab.

The builds of both of all new tests -- cuda-samples_cudatoolkit_11_3, cuda-samples_cudatoolkit_10_4, cuda-library-samples_cudatoolkit_11_3, and cuda-library-samples_cudatoolkit_11_4 -- are passing. Along the way though I noticed that the `cuda-samples_cudatoolkit_10_2` has a pre-existing failure:
```
$ nix-build -A tests.cuda.cuda-samples_cudatoolkit_10_2
...
strip is /nix/store/v8imx1nvyz0hgvx9cbcmh6gp4ngw3ffj-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/x0n95ddxf00v1ffzjl88k00nm00z1nvz-cuda-samples-10.2/bin
patching script interpreter paths in /nix/store/x0n95ddxf00v1ffzjl88k00nm00z1nvz-cuda-samples-10.2
checking for references to /build/ in /nix/store/x0n95ddxf00v1ffzjl88k00nm00z1nvz-cuda-samples-10.2...
patchelf: unsupported overlap of SHT_NOTE and PT_NOTE
builder for '/nix/store/fafbfzyqw0v8in3cfl8c1ydr7bazvk8y-cuda-samples-10.2.drv' failed with exit code 1
error: build of '/nix/store/fafbfzyqw0v8in3cfl8c1ydr7bazvk8y-cuda-samples-10.2.drv' failed
```

I have not updated the `cutensor_cudatoolkit_11` alias since python3Packages.cupy, the only reverse dependency of cutensor_cudatoolkit_11, is currently at v8.4.0 which supports at most cutensor v1.2. Upgrading cupy to the latest, v9.4, should resolve that issue.

As a side note, how are tests that require CUDA/GPU access handled in the nix testing ecosystem? I've found that the nix build environment blocks access to the GPU, which really inhibits writing tests for GPU-enabled code.

I think this PR should be more or less ready to go now.
