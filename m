From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.pytorchWithCuda` build failure on x86_64-linux as of `3058e76a`
Date: Fri, 25 Feb 2022 19:06:55 +0000
Message-ID: <161843.c1051118666@nixpkgs.nixlore.dev>
In-Reply-To: <161843@nixpkgs.nixlore.dev>
References: <161843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161843#issuecomment-1051118666
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the end of the log
```
error: builder for '/nix/store/bpqfxqvs6q25gagcqbrpzgf7fjrvcxk6-python3.9-pytorch-1.10.2.drv' failed with exit code 1;
[21681](https://github.com/samuela/nixpkgs-upkeep/runs/5333167907?check_suite_focus=true#step:10:21681)
       last 10 log lines:
[21682](https://github.com/samuela/nixpkgs-upkeep/runs/5333167907?check_suite_focus=true#step:10:21682)
       > /build/source/aten/src/ATen/native/cuda/EmbeddingBag.cu(178): here
[21683](https://github.com/samuela/nixpkgs-upkeep/runs/5333167907?check_suite_focus=true#step:10:21683)
       >
[21684](https://github.com/samuela/nixpkgs-upkeep/runs/5333167907?check_suite_focus=true#step:10:21684)
       > 41 errors detected in the compilation of "/build/source/aten/src/ATen/native/cuda/EmbeddingBag.cu".
[21685](https://github.com/samuela/nixpkgs-upkeep/runs/5333167907?check_suite_focus=true#step:10:21685)
       > CMake Error at torch_cuda_generated_EmbeddingBag.cu.o.Release.cmake:281 (message):
[21686](https://github.com/samuela/nixpkgs-upkeep/runs/5333167907?check_suite_focus=true#step:10:21686)
       >   Error generating file
[21687](https://github.com/samuela/nixpkgs-upkeep/runs/5333167907?check_suite_focus=true#step:10:21687)
       >   /build/source/build/caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/native/cuda/./torch_cuda_generated_EmbeddingBag.cu.o
[21688](https://github.com/samuela/nixpkgs-upkeep/runs/5333167907?check_suite_focus=true#step:10:21688)
       >
[21689](https://github.com/samuela/nixpkgs-upkeep/runs/5333167907?check_suite_focus=true#step:10:21689)
       >
[21690](https://github.com/samuela/nixpkgs-upkeep/runs/5333167907?check_suite_focus=true#step:10:21690)
       > [5553/6183] Building NVCC (Device) object caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/native/cuda/torch_cuda_generated_BinaryRemainderKernel.cu.o
[21691](https://github.com/samuela/nixpkgs-upkeep/runs/5333167907?check_suite_focus=true#step:10:21691)
       > ninja: build stopped: subcommand failed.
[21692](https://github.com/samuela/nixpkgs-upkeep/runs/5333167907?check_suite_focus=true#step:10:21692)
```
It's not 100% clear to me why it's failing... FWIW I'm building with this [overlay](https://github.com/samuela/nixpkgs-upkeep/blob/a2b5db7aa617277134620ed701df81f8321cf661/overlay.nix).
