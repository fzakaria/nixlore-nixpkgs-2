From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torch: Fix performance problem on darwin
Date: Wed, 08 Mar 2023 11:07:51 +0000
Message-ID: <220017.rc1129270195@nixpkgs.nixlore.dev>
In-Reply-To: <220017.patch.0d758c2aa116@nixpkgs.nixlore.dev>
References: <220017@nixpkgs.nixlore.dev> <220017.patch.0d758c2aa116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220017#discussion_r1129270195
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -1,6 +1,6 @@
>  { stdenv, lib, fetchFromGitHub, fetchpatch, buildPythonPackage, python,
>    cudaSupport ? false, cudaPackages, magma,
> -  mklDnnSupport ? true, useSystemNccl ? true,
> +  mklDnnSupport ? stdenv.isLinux, useSystemNccl ? true,

Hmm, this poses the question of whether we should touch `x86_64-darwin`, if we were only looking at `aarch64-darwin` so far.

1. Does `x86_64-darwin` lose performance too, with mkldnn on?
2. If there's an Apple-specific library that provides the same functionality as mkldnn and that pytorch ends up consuming in your build, we should probably always use it.


I'm looking at `'wheel-py3_10-cpu-build/10_Build PyTorch binary.txt'` from one of the x86 darwin actions upstream, they seem to have these flags set:

```
--   USE_MKL               : ON
--   USE_MKLDNN            : ON
--   USE_MKLDNN_ACL        : OFF
--   USE_MKLDNN_CBLAS      : OFF
```

Ultimately, if we can manually check that, having the rest of your change merged, `mklDnnSupport = false` doesn't harm performance on `x86_64-darwin`, I think we're good to keep `isLinux`
