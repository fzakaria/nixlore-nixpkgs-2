From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cmake: fixCmakeFiles string-replace is too greedy for /opt and /usr
Date: Mon, 30 Jan 2023 13:37:04 +0000
Message-ID: <213585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213585
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the string-replace in fixCmakeFiles is too greedy

https://github.com/NixOS/nixpkgs/blob/33d98d1407908781e55aef0674f8d0bad3bcd779/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L5-L13

this breaks cmake files like [this](https://github.com/flashlight/flashlight/blob/a97cf69db1a2d8a10b61dbf7f900ed3804525e77/flashlight/fl/tensor/backend/jit/CMakeLists.txt#L7)

```cmake
include(${CMAKE_CURRENT_LIST_DIR}/opt/CMakeLists.txt)  # opt
```

where `/opt` is replaced by `/var/empty`, so the include fails

```
CMake Error at flashlight/fl/tensor/backend/jit/CMakeLists.txt:14 (include):
  include could not find requested file:

    /build/source/flashlight/fl/tensor/backend/jit/var/empty/CMakeLists.txt
```

workaround: override fixCmakeFiles

```nix
{
  # workaround: dont patch cmake files
  preConfigure = ''
    fixCmakeFiles() { return; }
  '';
}
```

simple fix: remove `fixCmakeFiles`

hard fix: patch (or sandbox) cmake to block access to `/usr` and `/opt`

git blame: @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213585
