From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] faiss: use the redistributable cuda
Date: Tue, 12 Apr 2022 23:02:10 +0000
Message-ID: <168380.c1097324008@nixpkgs.nixlore.dev>
In-Reply-To: <168380@nixpkgs.nixlore.dev>
References: <168380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168380#issuecomment-1097324008
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried building with the `symlinkJoin` version and got errors like
```
nvlink error   : Undefined reference to 'cudaOccupancyMaxActiveBlocksPerMultiprocessorWithFlags' in 'CMakeFiles/thrust.test.cuda.inner_product.dir/inner_product.cu.o' (target: sm_86)
nvlink error   : Undefined reference to 'cudaGetParameterBuffer' in 'CMakeFiles/thrust.test.cuda.inner_product.dir/inner_product.cu.o' (target: sm_86)
nvlink error   : Undefined reference to 'cudaLaunchDevice' in 'CMakeFiles/thrust.test.cuda.inner_product.dir/inner_product.cu.o' (target: sm_86)
nvlink error   : Undefined reference to 'cudaPeekAtLastError' in 'CMakeFiles/thrust.test.cuda.inner_product.dir/inner_product.cu.o' (target: sm_86)
nvlink error   : Undefined reference to 'cudaGetDevice' in 'CMakeFiles/thrust.test.cuda.inner_product.dir/inner_product.cu.o' (target: sm_86)
nvlink error   : Undefined reference to 'cudaDeviceGetAttribute' in 'CMakeFiles/thrust.test.cuda.inner_product.dir/inner_product.cu.o' (target: sm_86)
nvlink error   : Undefined reference to 'cudaGetLastError' in 'CMakeFiles/thrust.test.cuda.inner_product.dir/inner_product.cu.o' (target: sm_86)
nvlink error   : Undefined reference to 'cudaGetErrorName' in 'CMakeFiles/thrust.test.cuda.inner_product.dir/inner_product.cu.o' (target: sm_86)
nvlink error   : Undefined reference to 'cudaGetErrorString' in 'CMakeFiles/thrust.test.cuda.inner_product.dir/inner_product.cu.o' (target: sm_86)
nvlink error   : Undefined reference to 'cudaDeviceSynchronize' in 'CMakeFiles/thrust.test.cuda.inner_product.dir/inner_product.cu.o' (target: sm_86)
make[2]: *** [testing/cuda/CMakeFiles/thrust.test.cuda.inner_product.dir/build.make:98: testing/cuda/CMakeFiles/thrust.test.cuda.inner_product.dir/cmake_device_link.o] Error 255
make[1]: *** [CMakeFiles/Makefile2:11884: testing/cuda/CMakeFiles/thrust.test.cuda.inner_product.dir/all] Error 2
```
Is this the same thing that you were describing @SomeoneSerge? It's not clear to me that this is a result of the directory layout though. How does that work?

Could it just be that we're missing a dependency with these symbols?
