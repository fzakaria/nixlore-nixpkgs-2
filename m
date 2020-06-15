From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Silent runtime error due to not finding LLVMPolly.so
Date: Mon, 15 Jun 2020 11:05:50 +0000
Message-ID: <89954.c644061560@nixpkgs.nixlore.dev>
In-Reply-To: <89954@nixpkgs.nixlore.dev>
References: <89954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89954#issuecomment-644061560
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build itself is not the problem, but the placement of the resulting files. For example is it searching `libpocl-devices-basic.so` in the wrong place and one I symlink it, another file can't be found.
```
$ POCL_DEBUG=1 POCL_DEVICES=basic clinfo
```
Errors when using master:
```
[2020-05-15 10:58:48.388453966]POCL: in fn pocl_init_devices at line 571:
  |   GENERAL |  Installing SIGFPE handler...
[2020-05-15 10:58:48.388493568]POCL: in fn pocl_init_devices at line 602:
  |   WARNING |  Loading /tmp/pocl/build/lib/CL/pocl/libpocl-devices-basic.so failed.
[2020-05-15 10:58:48.388505846]POCL: in fn pocl_init_devices at line 602:
  |   WARNING |  Loading /tmp/pocl/build/lib/CL/pocl/libpocl-devices-pthread.so failed.
[2020-05-15 10:58:48.388509735]POCL: in fn pocl_init_devices at line 621:
  |     ERROR | CL_DEVICE_NOT_FOUND no devices found. POCL_DEVICES=basic
```
Errors when using v1.5:
```
[2020-05-15 11:03:24.708948525]POCL: in fn compile_and_link_program at line 634:
  |   GENERAL |  building from sources for device 0
1 error generated.
[2020-05-15 11:03:24.719180075]POCL: in fn void appendToProgramBuildLog(cl_program, unsigned int, std::string&) at line 140:
  |     ERROR |  error: <built-in>:1:10: '/tmp/pocl/build/lib/CL/../share/pocl/include/pocl_types.h' file not found
[2020-05-15 11:03:24.720767575]POCL: in fn compile_and_link_program at line 640:
  |     ERROR | build_error_code pocl_llvm_build_program() failed
=== CL_PROGRAM_BUILD_LOG ===
error: <built-in>:1:10: '/tmp/pocl/build/lib/CL/../share/pocl/include/pocl_types.h' file not found
[2020-05-15 11:03:24.720780354]POCL: in fn POclCreateKernel at line 59:
  |     ERROR | CL_INVALID_PROGRAM_EXECUTABLE Last BuildProgram() was not successful
```
