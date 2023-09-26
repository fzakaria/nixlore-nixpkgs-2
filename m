From: "thenbe" <thenbe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_ollama_0.0.17_=E2=86=92_0.0.19_(added_GPU_s?= =?utf-8?q?upport)?=
Date: Tue, 26 Sep 2023 22:15:19 +0000
Message-ID: <255934.c1736377757@nixpkgs.nixlore.dev>
In-Reply-To: <255934@nixpkgs.nixlore.dev>
References: <255934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255934#issuecomment-1736377757
X-GitHub-Login: thenbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the following error when trying to [build](https://github.com/jmorganca/ollama/blob/v0.1.0/docs/development.md#building-on-linux-with-gpu-support) `v0.1.0`:

```
$ go generate ./...
-- cuBLAS found
CMake Error: File /nix/store/g921h51w23s9vi573qrxzzwwf1srax8h-cudatoolkit-12.2.0-lib/lib/libcublas.so does not exist.
CMake Error at CMakeLists.txt:278 (configure_file):
  configure_file Problem configuring file


CMake Error: File /nix/store/g921h51w23s9vi573qrxzzwwf1srax8h-cudatoolkit-12.2.0-lib/lib/libcublasLt.so does not exist.
CMake Error at CMakeLists.txt:279 (configure_file):
  configure_file Problem configuring file
```

It's looking for the files (`libcublasLt.so` and `libcublasLt.so`) in the wrong location. Here is where it should be looking for them:

```bash
ls -la "$(nix eval --raw nixpkgs#cudaPackages_12_2.cudatoolkit --impure)/lib"
```

The paths are being set from these three [lines](https://github.com/jmorganca/ollama/blob/v0.1.0/llm/llama.cpp/patches/0001-copy-cuda-runtime-libraries.patch?plain=1#L18-L20). If we change them by hand, ollama will build successfully.

```diff
-+        configure_file(${CUDAToolkit_LIBRARY_DIR}/libcudart.so ${CMAKE_RUNTIME_OUTPUT_DIRECTORY}/libcudart.so.${CUDAToolkit_VERSION_MAJOR}.0 COPYONLY)
-+        configure_file(${CUDAToolkit_LIBRARY_DIR}/libcublas.so ${CMAKE_RUNTIME_OUTPUT_DIRECTORY}/libcublas.so.${CUDAToolkit_VERSION_MAJOR} COPYONLY)
-+        configure_file(${CUDAToolkit_LIBRARY_DIR}/libcublasLt.so ${CMAKE_RUNTIME_OUTPUT_DIRECTORY}/libcublasLt.so.${CUDAToolkit_VERSION_MAJOR} COPYONLY)
++        configure_file(/nix/store/g921h51w23s9vi573qrxzzwwf1srax8h-cudatoolkit-12.2.0-lib/lib/libcudart.so ${CMAKE_RUNTIME_OUTPUT_DIRECTORY}/libcudart.so.${CUDAToolkit_VERSION_MAJOR}.0 COPYONLY)
++        configure_file(/nix/store/s5zsq62j7sdwasv2dmfl84qgdgr8fgy7-cudatoolkit-12.2.0/lib/libcublas.so ${CMAKE_RUNTIME_OUTPUT_DIRECTORY}/libcublas.so.${CUDAToolkit_VERSION_MAJOR} COPYONLY)
++        configure_file(/nix/store/s5zsq62j7sdwasv2dmfl84qgdgr8fgy7-cudatoolkit-12.2.0/lib/libcublasLt.so ${CMAKE_RUNTIME_OUTPUT_DIRECTORY}/libcublasLt.so.${CUDAToolkit_VERSION_MAJOR} COPYONLY)
```

But I'm not sure what's the proper way to point it to the correct path, or how to best translate this into the existing ollama nix derivation.
