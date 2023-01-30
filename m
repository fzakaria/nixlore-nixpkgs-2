From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xgboost: R Package Support
Date: Mon, 30 Jan 2023 23:08:46 +0000
Message-ID: <208446.c1409496822@nixpkgs.nixlore.dev>
In-Reply-To: <208446@nixpkgs.nixlore.dev>
References: <208446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208446#issuecomment-1409496822
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The R library in this branch builds on linux with and without CUDA support on x86 linux, but not on aarch64-darwin due to an issue with FindLibR.cmake:

```
...
-- Performing Test SUPPORT_MSSE2 - Success
CMake Error at /nix/store/l36kwcsnba2fmfhjlas4vshrdav3jcwz-cmake-3.24.3/share/cmake-3.24/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
  Could NOT find LibR (missing: LIBR_HOME LIBR_CORE_LIBRARY)
Call Stack (most recent call first):
  /nix/store/l36kwcsnba2fmfhjlas4vshrdav3jcwz-cmake-3.24.3/share/cmake-3.24/Modules/FindPackageHandleStandardArgs.cmake:594 (_FPHSA_FAILURE_MESSAGE)
  cmake/modules/FindLibR.cmake:183 (find_package_handle_standard_args)
  R-package/CMakeLists.txt:1 (find_package)
...
```

Since CUDA support on Linux is the point of this build outside CRAN, I think it's fine to proceed. I suspect there's a simple patch for FindLibR.cmake if anyone cares to try. @trivialfis

The R package version builds, runs, and handles library paths correctly, and the CLI version and shared library for python continue to work as expected. I'm squashing the commits and submitting a PR as is.

Thanks @jbedo
