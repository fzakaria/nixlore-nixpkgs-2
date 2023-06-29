From: "drsk0" <drsk0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Thu, 29 Jun 2023 12:30:08 +0000
Message-ID: <225513.c1613081621@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1613081621
X-GitHub-Login: drsk0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested on a rented GPU instance. I fails to find libcuda:

```
Precompiling project...
  62 dependencies successfully precompiled in 128 seconds
     Testing Running tests...
ERROR: LoadError: UndefVarError: `libcuda` not defined
Stacktrace:
 [1] macro expansion
   @ ~/.julia/packages/CUDA/pCcGc/lib/cudadrv/libcuda.jl:2876 [inlined]
 [2] #151
   @ ~/.julia/packages/CUDA/pCcGc/lib/utils/call.jl:27 [inlined]
 [3] check(f::CUDA.var"#151#152"{Base.RefValue{Int32}})
   @ CUDA ~/.julia/packages/CUDA/pCcGc/lib/cudadrv/libcuda.jl:32
 [4] cuDeviceGetCount(count::Base.RefValue{Int32})
   @ CUDA ~/.julia/packages/CUDA/pCcGc/lib/utils/call.jl:26
 [5] ndevices()
   @ CUDA ~/.julia/packages/CUDA/pCcGc/lib/cudadrv/devices.jl:159
 [6] top-level scope
   @ ~/.julia/packages/CUDA/pCcGc/test/runtests.jl:62
 [7] include(fname::String)
   @ Base.MainInclude ./client.jl:478
 [8] top-level scope
   @ none:6
in expression starting at /root/.julia/packages/CUDA/pCcGc/test/runtests.jl:62
```
