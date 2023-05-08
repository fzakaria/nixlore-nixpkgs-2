From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages: how to include dynamic libraries only? (in a closure)
Date: Mon, 08 May 2023 07:12:52 +0000
Message-ID: <230616.c1537869717@nixpkgs.nixlore.dev>
In-Reply-To: <230616@nixpkgs.nixlore.dev>
References: <230616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230616#issuecomment-1537869717
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not super familiar with CMake but I think modifying [this `install` in `add_llvm_library`](https://github.com/llvm/llvm-project/blob/6b55e9117ebbd32d66b6f6ad12326a6b2acaef58/llvm/cmake/modules/AddLLVM.cmake#L877-L881) would be a good place to start (i.e. introducing a `CMAKE_INSTALL_LIBDIR_STATIC` that's [defaulted to `CMAKE_INSTALL_LIBDIR`](https://github.com/waldheinz/nixpkgs/blob/aa96916e74939fead22e1f31e28ec06a578dea0c/pkgs/development/compilers/llvm/15/llvm/gnu-install-dirs.patch#L22-L26), using `SHARED` to select the right install location), though I [may be misunderstanding](https://github.com/llvm/llvm-project/blob/6b55e9117ebbd32d66b6f6ad12326a6b2acaef58/llvm/cmake/modules/AddLLVM.cmake#L569-L574) how `add_llvm_library` interacts with static libs.

Unfortunately I don't have the bandwidth to pursue this at the moment but @inclyc if you're interested in looking into this I'm happy to try to help debug stuff and to answer questions!

---

Alternatively if you're willing to rebuild stuff adding [`-DBUILD_SHARED_LIBS` to the LLVM package](https://github.com/llvm/llvm-project/blob/cb57b7a770ffff0d5a978403c29231bfd50c2816/llvm/CMakeLists.txt#L467C8-L468) instead of [`LLVM_LINK_LLVM_DYLIB`](https://github.com/waldheinz/nixpkgs/blob/aa96916e74939fead22e1f31e28ec06a578dea0c/pkgs/development/compilers/llvm/15/llvm/default.nix#L305-L306) (i.e. not building the static libraries) may solve your problem.
