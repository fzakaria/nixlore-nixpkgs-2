From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pianotrans: Use torch-bin on darwin
Date: Tue, 07 Mar 2023 10:54:53 +0000
Message-ID: <219104.c1457960917@nixpkgs.nixlore.dev>
In-Reply-To: <219104@nixpkgs.nixlore.dev>
References: <219104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219104#issuecomment-1457960917
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azuwis the third test (with LD_PRELOAD) disables cuda

EDIT: Ok, I'm guessing for m1 we can compare the logs of

https://github.com/pytorch/pytorch/actions/runs/4351922118/jobs/7604082983 (sanity check: are arm64 and aarch64 the same thing, and is m1 of that kind?)
against  https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.torch.aarch64-darwin

EDIT2:
Idk what mpsgraph is, but this already looks suspicious:
```diff
< -- sdk version: 12.3, mps supported: ON
< -- MPSGraph framework found
> -- MPS: unable to get MacOS sdk version
> -- MPSGraph framework not found
```
EDIT3:
Upstreams' arm64 build log also mentions MKL We don't seem to provide MKL for `aarch64-darwin`, and I didn't know it exists. This could be noise, because they're cross-compiling x86_64 to aarch64

EDIT4:
Apple-specific BLAS?
```diff
< -- Found a library with BLAS API (accelerate). Full path: (/Applications/Xcode_13.3.1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX12.3.sdk/System/Library/Frameworks/Accelerate.framework)
> -- Found a library with BLAS API (open). Full path: (/nix/store/c4ls0pz9xk2j1am77lxpapz1l3z21a18-openblas-0.3.21/lib/libopenblas.dylib)
```
EDIT5:
Unrelated to perf, but looks wrong:
```diff
< --   USE_PYTORCH_METAL_EXPORT     : 1
< --   USE_MPS               : ON
> --   USE_PYTORCH_METAL_EXPORT     : OFF
> --   USE_MPS               : OFF
```
EDIT6:
```diff
< --   USE_COREML_DELEGATE     : 1
> --   USE_COREML_DELEGATE     : OFF
```
