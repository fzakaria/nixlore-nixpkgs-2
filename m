From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openimageio2: 2.2.17.0 -> 2.4.6.1
Date: Sat, 31 Dec 2022 11:10:43 +0000
Message-ID: <208013.c1368201566@nixpkgs.nixlore.dev>
In-Reply-To: <208013@nixpkgs.nixlore.dev>
References: <208013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208013#issuecomment-1368201566
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically it LGTM:

Result of `nixpkgs-review pr 208013` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built:

- blender
- blender-hip
- linphone
- minizip-ng
- opencolorio
- openimageio2
- osl
- python310Packages.bpycv
- python39Packages.bpycv

But opencolorio fails for pkgsCross.aarch64-multiplatform.opencolorio. Maybe this would work on a native aarch64-linux and it is an upstream cross-compilation issue.
```
CMake Error at /nix/store/blqlkgmvs12h8m8rhbv7pmyj7jyxxp37-cmake-3.24.3/share/cmake-3.24/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
  Could NOT find Python (missing: Python_EXECUTABLE Python_INCLUDE_DIRS
  Interpreter Development.Module) (found version "3.10.9")
Call Stack (most recent call first):
  /nix/store/blqlkgmvs12h8m8rhbv7pmyj7jyxxp37-cmake-3.24.3/share/cmake-3.24/Modules/FindPackageHandleStandardArgs.cmake:594 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/blqlkgmvs12h8m8rhbv7pmyj7jyxxp37-cmake-3.24.3/share/cmake-3.24/Modules/FindPython.cmake:561 (find_package_handle_standard_args)
  share/cmake/modules/FindExtPackages.cmake:91 (find_package)
  CMakeLists.txt:261 (include)
```
