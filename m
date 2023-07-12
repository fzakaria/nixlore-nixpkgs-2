From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.setupCudaHook: init
Date: Wed, 12 Jul 2023 19:21:40 +0000
Message-ID: <233581.c1633085072@nixpkgs.nixlore.dev>
In-Reply-To: <233581@nixpkgs.nixlore.dev>
References: <233581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233581#issuecomment-1633085072
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still a little unclear about the role CMAKE_INSTALL_RPATH plays 

Paths from `CMAKE_INSTALL_RPATH` are forcefully recorded in the installed targets. Prior to that, CMake strips clean the headers of the built libraries and executables right before the installation, and before that the linker puts local (build machine's) paths to the dependencies in the Runpath. CMake presumes that these paths are going to be different on the host machine. Nixpkgs' hooks, otoh, know exactly where these dependencies are going to be at run-time, so it reconstructs the correct Runpath afterwards

> how it compares with adding paths to redistributables to NVCC_APPEND_FLAGS

Adding search paths directly to `NVCC_APPEND_FLAGS` is more or less equivalent to adding them to `CUDAToolkit_ROOT` and `CUDAToolkit_INCLUDE_DIR`: nvcc would know where to find the headers and the libraries if the user (the program being built) asks for them, and then it would be nixpkgs' hooks' responsibility to look at `DT_NEEDED` and reconstruct the Runpath.

This approach would've been more general than handling just CMake, but for the same reason it's also more likely to cause conflicts. In fact, my feeling is that the proposed hook is already doing too much without asking (e.g. I suspect that more often than not it'd have been OK _not_ to specify the abs-path `-ccbin`, and to rely on the correct CC/CXX set up by the stdenv instead). Maybe we should split this hook later, and add a hook that takes on the the `NVCC_APPEND_FLAGS` approach instead. Or maybe we can have a single hook taking a bunch of conditionals.

> Some packages (like PyTorch) vendor their own copy of FindCUDAToolkit and use that instead of the one CMake provides.

IIRC (I didn't check), pytorch vendors a (partial?) copy of FindCUDA which it falls back to if FindCUDAToolkit fails. I've got a PoC confirming that changes in this PR are compatible with the way torch uses FindCUDAToolkit.cmake
