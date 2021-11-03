From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glog: 0.4.0 -> 0.5.0, also enable tests
Date: Wed, 03 Nov 2021 23:37:29 +0000
Message-ID: <144561.c960296043@nixpkgs.nixlore.dev>
In-Reply-To: <144561@nixpkgs.nixlore.dev>
References: <144561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144561#issuecomment-960296043
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` reveaals build failures of packages that depend on `glog`.

Example `ceres`:

```
-- No preference for use of exported glog CMake configuration set, and no hints for include/library directories provided. Defaulting to preferring an installed/exported glog CMake configuration if available.
CMake Error at /nix/store/40y5r3nqm0w3qb6jin75vlqnzn4fmjd3-glog-0.5.0/lib/cmake/glog/glog-config.cmake:22 (include):
  include could not find requested file:

    /nix/store/40y5r3nqm0w3qb6jin75vlqnzn4fmjd3-glog-0.5.0/lib/cmake/glog/glog-modules.cmake
Call Stack (most recent call first):
  cmake/FindGlog.cmake:208 (find_package)
  CMakeLists.txt:430 (find_package)


-- Found installed version of glog: /nix/store/40y5r3nqm0w3qb6jin75vlqnzn4fmjd3-glog-0.5.0/lib/cmake/glog
-- Detected glog version: 0.5.0
-- Found Glog: glog::glog  
-- Found Google Log (glog). Assuming glog was built with gflags support as gflags was found. This will make gflags a public dependency of Ceres.
```

The sought file was built but apparently not installed:

```
# find /tmp/nix-build-glog-0.5.0.drv-4 | grep glog-module
/tmp/nix-build-glog-0.5.0.drv-4/source/build/glog-modules.cmake
/tmp/nix-build-glog-0.5.0.drv-4/source/glog-modules.cmake.in
```

Indeed it's missing in here:

```
Install the project...
-- Install configuration: "Release"
-- Installing: /nix/store/40y5r3nqm0w3qb6jin75vlqnzn4fmjd3-glog-0.5.0/lib/libglog.so.0.5.0
-- Installing: /nix/store/40y5r3nqm0w3qb6jin75vlqnzn4fmjd3-glog-0.5.0/lib/libglog.so.0
-- Installing: /nix/store/40y5r3nqm0w3qb6jin75vlqnzn4fmjd3-glog-0.5.0/lib/libglog.so
-- Installing: /nix/store/40y5r3nqm0w3qb6jin75vlqnzn4fmjd3-glog-0.5.0/include/glog/export.h
-- Installing: /nix/store/40y5r3nqm0w3qb6jin75vlqnzn4fmjd3-glog-0.5.0/include/glog/logging.h
-- Installing: /nix/store/40y5r3nqm0w3qb6jin75vlqnzn4fmjd3-glog-0.5.0/include/glog/raw_logging.h
-- Installing: /nix/store/40y5r3nqm0w3qb6jin75vlqnzn4fmjd3-glog-0.5.0/include/glog/stl_logging.h
-- Installing: /nix/store/40y5r3nqm0w3qb6jin75vlqnzn4fmjd3-glog-0.5.0/include/glog/vlog_is_on.h
-- Installing: /nix/store/40y5r3nqm0w3qb6jin75vlqnzn4fmjd3-glog-0.5.0/include/glog/log_severity.h
-- Installing: /nix/store/40y5r3nqm0w3qb6jin75vlqnzn4fmjd3-glog-0.5.0/lib/pkgconfig/libglog.pc
-- Installing: /nix/store/40y5r3nqm0w3qb6jin75vlqnzn4fmjd3-glog-0.5.0//nix/store/40y5r3nqm0w3qb6jin75vlqnzn4fmjd3-glog-0.5.0/lib/cmake/glog/glog-modules.cmake
-- Installing: /nix/store/40y5r3nqm0w3qb6jin75vlqnzn4fmjd3-glog-0.5.0/lib/cmake/glog/glog-config.cmake
-- Installing: /nix/store/40y5r3nqm0w3qb6jin75vlqnzn4fmjd3-glog-0.5.0/lib/cmake/glog/glog-config-version.cmake
-- Installing: /nix/store/40y5r3nqm0w3qb6jin75vlqnzn4fmjd3-glog-0.5.0/lib/cmake/glog/glog-targets.cmake
-- Installing: /nix/store/40y5r3nqm0w3qb6jin75vlqnzn4fmjd3-glog-0.5.0/lib/cmake/glog/glog-targets-release.cmake
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
```

**That looks wrong:**

`-- Installing: /nix/store/40y5r3nqm0w3qb6jin75vlqnzn4fmjd3-glog-0.5.0//nix/store/40y5r3nqm0w3qb6jin75vlqnzn4fmjd3-glog-0.5.0/lib/cmake/glog/glog-modules.cmake`

This looks like a related workaround in another package:

https://github.com/NixOS/nixpkgs/blob/38f6e71ab59afc39fa97e8ac7ca35cb4c916f868/pkgs/development/libraries/science/biology/bpp-seq/default.nix#L22-L28

But for our `glog` that doesn't work, because the install target path itself is wrong. It comes from here:

https://github.com/google/glog/blob/17e7679fd9beb95277ccd0708056ba85363f892b/CMakeLists.txt#L1007-L1011

```cmake
# Directory containing the find modules relative to the config install
# directory.
file (RELATIVE_PATH glog_REL_CMake_MODULES
  ${_PREFIX}/${_glog_CMake_INSTALLDIR}
  ${_PREFIX}/${_glog_CMake_DATADIR}/glog-modules.cmake)
```
