From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cmake: make check-pc-files hook also check .cmake files
Date: Thu, 10 Aug 2023 22:20:54 +0000
Message-ID: <247474.c1673998956@nixpkgs.nixlore.dev>
In-Reply-To: <247474@nixpkgs.nixlore.dev>
References: <247474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247474#issuecomment-1673998956
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

broken paths in my store
`rg -g '*.cmake' '}//nix' /nix/store 2>/dev/null`


```
/nix/store/s26sdagqww1v1sibzsl01r0k461z6iq1-liblapack-3.11/lib/cmake/lapacke-3.11.0/lapacke-config.cmake
8:set(LAPACK_DIR "${_LAPACKE_PREFIX}//nix/store/s26sdagqww1v1sibzsl01r0k461z6iq1-liblapack-3.11/lib/cmake/lapack-3.11.0")


/nix/store/s26sdagqww1v1sibzsl01r0k461z6iq1-liblapack-3.11/lib/cmake/cblas-3.11.0/cblas-config.cmake
8:set(LAPACK_DIR "${_CBLAS_PREFIX}//nix/store/s26sdagqww1v1sibzsl01r0k461z6iq1-liblapack-3.11/lib/cmake/lapack-3.11.0")


/nix/store/ywzg1iaih3i6mlwlpikk49hnnsw9q0iy-rocm-comgr-5.4.4/lib/cmake/amd_comgr/amd_comgr-config.cmake
11:include("${AMD_COMGR_PREFIX}//nix/store/ywzg1iaih3i6mlwlpikk49hnnsw9q0iy-rocm-comgr-5.4.4/lib/cmake/amd_comgr/amd_comgr-targets.cmake")


/nix/store/mvzsvx0g7rwv8in2wvj50h3i1niq6hx5-llvm-11.1.0-dev/lib/cmake/llvm/LLVMConfig.cmake
240:set(LLVM_INCLUDE_DIRS "${LLVM_INSTALL_PREFIX}//nix/store/mvzsvx0g7rwv8in2wvj50h3i1niq6hx5-llvm-11.1.0-dev/include")
241:set(LLVM_LIBRARY_DIRS "${LLVM_INSTALL_PREFIX}//nix/store/b2rdsgmfippafvr9g1w8szj3rp54d0hh-llvm-11.1.0-lib/lib${LLVM_LIBDIR_SUFFIX}")
249:set(LLVM_INCLUDE_DIR "${LLVM_INSTALL_PREFIX}//nix/store/mvzsvx0g7rwv8in2wvj50h3i1niq6hx5-llvm-11.1.0-dev/include")
250:set(LLVM_MAIN_INCLUDE_DIR "${LLVM_INSTALL_PREFIX}//nix/store/mvzsvx0g7rwv8in2wvj50h3i1niq6hx5-llvm-11.1.0-dev/include")
251:set(LLVM_LIBRARY_DIR "${LLVM_INSTALL_PREFIX}//nix/store/b2rdsgmfippafvr9g1w8szj3rp54d0hh-llvm-11.1.0-lib/lib${LLVM_LIBDIR_SUFFIX}")
254:set(LLVM_CMAKE_DIR "${LLVM_INSTALL_PREFIX}//nix/store/mvzsvx0g7rwv8in2wvj50h3i1niq6hx5-llvm-11.1.0-dev/lib/cmake/llvm/")
256:set(LLVM_TOOLS_BINARY_DIR "${LLVM_INSTALL_PREFIX}//nix/store/0jwwzzk21216r8n5zgyqfxjvijrvq90z-llvm-11.1.0/bin")
258:set(LLVM_DEFAULT_EXTERNAL_LIT "${LLVM_INSTALL_PREFIX}//nix/store/0jwwzzk21216r8n5zgyqfxjvijrvq90z-llvm-11.1.0/bin/llvm-lit")
/nix/store/ivy87wayxz5akyvw7cqxwm3fs9qgnfii-llvm-12.0.1-dev/lib/cmake/llvm/LLVMConfig.cmake


253:set(LLVM_INCLUDE_DIRS "${LLVM_INSTALL_PREFIX}//nix/store/ivy87wayxz5akyvw7cqxwm3fs9qgnfii-llvm-12.0.1-dev/include")
254:set(LLVM_LIBRARY_DIRS "${LLVM_INSTALL_PREFIX}//nix/store/k9z2yx0bs8l6py9j7yvih2x5h005n7xj-llvm-12.0.1-lib/lib${LLVM_LIBDIR_SUFFIX}")
262:set(LLVM_INCLUDE_DIR "${LLVM_INSTALL_PREFIX}//nix/store/ivy87wayxz5akyvw7cqxwm3fs9qgnfii-llvm-12.0.1-dev/include")
263:set(LLVM_MAIN_INCLUDE_DIR "${LLVM_INSTALL_PREFIX}//nix/store/ivy87wayxz5akyvw7cqxwm3fs9qgnfii-llvm-12.0.1-dev/include")
264:set(LLVM_LIBRARY_DIR "${LLVM_INSTALL_PREFIX}//nix/store/k9z2yx0bs8l6py9j7yvih2x5h005n7xj-llvm-12.0.1-lib/lib${LLVM_LIBDIR_SUFFIX}")
267:set(LLVM_CMAKE_DIR "${LLVM_INSTALL_PREFIX}//nix/store/ivy87wayxz5akyvw7cqxwm3fs9qgnfii-llvm-12.0.1-dev/lib/cmake/llvm/")
269:set(LLVM_TOOLS_BINARY_DIR "${LLVM_INSTALL_PREFIX}//nix/store/235l9ns0b3912graghp49bww06zlb9fp-llvm-12.0.1/bin")
275:set(LLVM_DEFAULT_EXTERNAL_LIT "${LLVM_INSTALL_PREFIX}//nix/store/235l9ns0b3912graghp49bww06zlb9fp-llvm-12.0.1/bin/llvm-lit")
```


Gonna generate a bigger list https://github.com/NixOS/nixpkgs/pull/172150#issuecomment-1121332162
