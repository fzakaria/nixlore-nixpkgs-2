From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Mon, 04 Dec 2023 09:28:55 +0000
Message-ID: <256324.c1838152184@nixpkgs.nixlore.dev>
In-Reply-To: <256324@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#issuecomment-1838152184
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ConnorBaker : I get the following error when trying to run `nix-cuda-test`:

```console
$ nom build .#nix-cuda-test
error: Package ‘cuda_nvcc-12.1.105’ in /nix/store/wh5alkx15svzswpvfj804i2zw1rx16bl-source/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix:167 is not available on the requested hostPlatform:
         hostPlatform.config = "aarch64-unknown-linux-gnu"
         package.meta.platforms = [
           "x86_64-linux"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.
[...]
```

If I set the usual flags to disregard the warning, I get a build failure for `nccl-2.18.5-1`, with CMake error 126, but which seems to come from:

```
/nix/store/5manmilmar3d8209ggbshm1hpg5ps9px-bash-5.2-p15/bin/bash: line 1: /nix/store/4djm1fq1l9jxr4w2zjks9gm8fw1j4wwb-cuda_nvcc-11.8.89/bin/nvcc: cannot execute binary file: Exec format error
```

Indeed I get the same error if I try to run this `nvcc` directly from the store. So it sounds like `nvcc` is compiled for the wrong architecture?
