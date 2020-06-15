From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Silent runtime error due to not finding LLVMPolly.so
Date: Mon, 15 Jun 2020 12:21:47 +0000
Message-ID: <89954.c644098889@nixpkgs.nixlore.dev>
In-Reply-To: <89954@nixpkgs.nixlore.dev>
References: <89954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89954#issuecomment-644098889
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following your instructions, it searches `open-cl-cbase.h` in the wrong directory (should be clang not clang-wrapped).
```
error: <built-in>:3:10: '/nix/store/hk7rk8p5nzxl1jxr0q5y1fjjz659zyqs-clang-wrapper-10.0.0/lib/clang/10.0.0/include/opencl-c-base.h' file not found
```
With my package you can just execute `nix-shell` and are dropped in an environment with pocl installed and the `OCL_ICD_VENDORS` variable set accodingly , so you just need to execute `clinfo` to test it.

I retried my package and found these missing symbols: `clSetProgramSpecializationConstant`, `clIcdGetPlatformIDsKHR` and `clGetPlatformInfo` resulting in these warnings:
```
[2020-05-15 12:18:22.086227973]POCL: in fn cl_context POclCreateContextFromType(const cl_context_properties *, cl_device_type, void (*)(const char *, const void *, size_t, void *), void *, cl_int *) at line 87:
  |   WARNING |  Couldn't find any device of type 4; returning a dummy context with 0 devices
  clCreateContextFromType(NULL, CL_DEVICE_TYPE_GPU)  No devices found in platform
[2020-05-15 12:18:22.086239039]POCL: in fn cl_context POclCreateContextFromType(const cl_context_properties *, cl_device_type, void (*)(const char *, const void *, size_t, void *), void *, cl_int *) at line 87:
  |   WARNING |  Couldn't find any device of type 8; returning a dummy context with 0 devices
  clCreateContextFromType(NULL, CL_DEVICE_TYPE_ACCELERATOR)  No devices found in platform
[2020-05-15 12:18:22.086245013]POCL: in fn cl_context POclCreateContextFromType(const cl_context_properties *, cl_device_type, void (*)(const char *, const void *, size_t, void *), void *, cl_int *) at line 87:
  |   WARNING |  Couldn't find any device of type 16; returning a dummy context with 0 devices
```
