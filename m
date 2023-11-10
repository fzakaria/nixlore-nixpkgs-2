From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5: fix static build
Date: Fri, 10 Nov 2023 15:12:09 +0000
Message-ID: <244630.c1805911775@nixpkgs.nixlore.dev>
In-Reply-To: <244630@nixpkgs.nixlore.dev>
References: <244630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244630#issuecomment-1805911775
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build switched to cmake, `pkgsStatic.hdf5` works on master, so this PR isn't needed now

`pkgsCross.aarch64-multiplatform.hdf5` fails with

```
hdf5-aarch64-unknown-linux-gnu> CMake Error: try_run() invoked in cross-compiling mode, please set the following cache variables appropriately:
hdf5-aarch64-unknown-linux-gnu>    H5_LDOUBLE_TO_LONG_SPECIAL_RUN (advanced)
hdf5-aarch64-unknown-linux-gnu>    H5_LDOUBLE_TO_LONG_SPECIAL_RUN__TRYRUN_OUTPUT (advanced)
hdf5-aarch64-unknown-linux-gnu> For details see /build/hdf5-1.14.2/build/TryRunResults.cmake
hdf5-aarch64-unknown-linux-gnu> CMake Error: try_run() invoked in cross-compiling mode, please set the following cache variables appropriately:
hdf5-aarch64-unknown-linux-gnu>    H5_LONG_TO_LDOUBLE_SPECIAL_RUN (advanced)
hdf5-aarch64-unknown-linux-gnu>    H5_LONG_TO_LDOUBLE_SPECIAL_RUN__TRYRUN_OUTPUT (advanced)
hdf5-aarch64-unknown-linux-gnu> For details see /build/hdf5-1.14.2/build/TryRunResults.cmake
hdf5-aarch64-unknown-linux-gnu> CMake Error: try_run() invoked in cross-compiling mode, please set the following cache variables appropriately:
hdf5-aarch64-unknown-linux-gnu>    H5_LDOUBLE_TO_LLONG_ACCURATE_RUN (advanced)
hdf5-aarch64-unknown-linux-gnu>    H5_LDOUBLE_TO_LLONG_ACCURATE_RUN__TRYRUN_OUTPUT (advanced)
hdf5-aarch64-unknown-linux-gnu> For details see /build/hdf5-1.14.2/build/TryRunResults.cmake
hdf5-aarch64-unknown-linux-gnu> CMake Error: try_run() invoked in cross-compiling mode, please set the following cache variables appropriately:
hdf5-aarch64-unknown-linux-gnu>    H5_LLONG_TO_LDOUBLE_CORRECT_RUN (advanced)
hdf5-aarch64-unknown-linux-gnu>    H5_LLONG_TO_LDOUBLE_CORRECT_RUN__TRYRUN_OUTPUT (advanced)
hdf5-aarch64-unknown-linux-gnu> For details see /build/hdf5-1.14.2/build/TryRunResults.cmake
hdf5-aarch64-unknown-linux-gnu> CMake Error: try_run() invoked in cross-compiling mode, please set the following cache variables appropriately:
hdf5-aarch64-unknown-linux-gnu>    H5_DISABLE_SOME_LDOUBLE_CONV_RUN (advanced)
hdf5-aarch64-unknown-linux-gnu>    H5_DISABLE_SOME_LDOUBLE_CONV_RUN__TRYRUN_OUTPUT (advanced)
hdf5-aarch64-unknown-linux-gnu> For details see /build/hdf5-1.14.2/build/TryRunResults.cmake
```
