From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.5.0 -> 2.13.0, switch build to bazel
Date: Fri, 07 Jul 2023 14:23:42 +0000
Message-ID: <240333.c1625492361@nixpkgs.nixlore.dev>
In-Reply-To: <240333@nixpkgs.nixlore.dev>
References: <240333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240333#issuecomment-1625492361
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### make the output look like the previous version if required (help needed)
> 
> The last successful build of `tensorflow-lite` [as determined by hydra](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.tensorflow-lite.x86_64-linux/latest) was `/nix/store/r2s21n0b4nws0sd664z1df9l3dr6xzyc-tensorflow-lite-2.5.0` which had the following output:
> 
> ```
> > tree -L 3 /nix/store/r2s21n0b4nws0sd664z1df9l3dr6xzyc-tensorflow-lite-2.5.0
> /nix/store/r2s21n0b4nws0sd664z1df9l3dr6xzyc-tensorflow-lite-2.5.0
> ├── bin
> │   ├── benchmark_model
> │   ├── benchmark_model_performance_options
> │   └── minimal
> ├── include
> │   └── tensorflow
> │       └── lite
> └── lib
>     ├── benchmark-lib.a
>     └── libtensorflow-lite.a
> ```
> 
> Do users need this to be replicated? Should the include files live in their own output instead? If those benchmark files are required how can we produce them with Bazel?

`minimal` and `benchmark-lib.a` are missing from the new output and `libtensorflow-lite.a` gets replaced by two `.so` files for the C and C++ APIs.

I think keeping everything in one output should be fine.
