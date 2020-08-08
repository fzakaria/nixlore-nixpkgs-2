From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CMake: Set CMAKE_OSX_ only on Darwin?
Date: Sat, 08 Aug 2020 17:46:54 +0000
Message-ID: <94952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94952
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 68513e40711cd942144a1da9c9e434b378c2c762 (part of #77632) `CMAKE_OSX_ARCHITECTURES=x86_64` was moved from `pkgs/stdenv/darwin/default.nix` to `pkgs/development/tools/build-managers/cmake/setup-hook.sh`. As a result `-DCMAKE_OSX_ARCHITECTURES=x86_64` is since then set on Linux as well.
Until now this wasn't a problem as https://cmake.org/cmake/help/v3.18/variable/CMAKE_OSX_ARCHITECTURES.html states that:
> This variable is ignored on platforms other than Apple.

Unfortunately that behaviour changed in CMake 3.18:
- Nixpkgs issue: https://github.com/NixOS/nixpkgs/issues/94905
- CMake issue: https://gitlab.kitware.com/cmake/cmake/-/issues/21072

To avoid such regressions in the future it might be a good idea to set the following two CMake flags ([source](https://github.com/NixOS/nixpkgs/blob/68513e40711cd942144a1da9c9e434b378c2c762/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L53)) only on Darwin:
```
    # on macOS i686 was only relevant for 10.5 or earlier.
    cmakeFlags="-DCMAKE_OSX_ARCHITECTURES=x86_64 $cmakeFlags"

    # we never want to use the global macOS SDK
    cmakeFlags="-DCMAKE_OSX_SYSROOT= $cmakeFlags"
```

cc CMake maintainers: @ttuegel @lnl7
cc @orivej (found this regression)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94952
