From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake incorrect absolute include/lib paths tracking issue
Date: Sat, 15 Apr 2023 00:46:09 +0000
Message-ID: <144170.c1509434905@nixpkgs.nixlore.dev>
In-Reply-To: <144170@nixpkgs.nixlore.dev>
References: <144170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144170#issuecomment-1509434905
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered one of these when setting up installing CMake config for one of my own projects today. That project is not in nixpkgs but might as well describe it here in case anyone else has to deal with something similar:

It happens for libraries ([like this one](https://git.dblsaiko.net/nucom/tree/nucomcore/CMakeLists.txt?id=5bf1369b224cf6d4d5740cd9a8da4adb745422ff)) that install headers via FILE_SET HEADERS and also install exported targets (the CMake-native mechanism, not pkgconfig). The generated *Targets.cmake file will have a section setting up the file set, which will look something like this, with the wrong paths (should be `FILES "${_IMPORT_PREFIX}/include/foo.h"`):

```

if(NOT CMAKE_VERSION VERSION_LESS "3.23.0")
  target_sources(foo
    INTERFACE
      FILE_SET "HEADERS"
      # ...
      FILES "${_IMPORT_PREFIX}//nix/store/.../include/foo.h"
  )
endif()
```

A [workaround](https://git.dblsaiko.net/nucom/tree/CMakeLists.txt?id=5bf1369b224cf6d4d5740cd9a8da4adb745422ff#n32) I found is to just set CMAKE_INSTALL_INCLUDEDIR to be relative to CMAKE_INSTALL_PREFIX if it's an absolute path. (This might actually be a bug in how CMake generates the file set section of the targets file, since it should probably leave away the `${_IMPORT_PREFIX}/` if the path that comes after is absolute, but I might just as well be doing something wrong that I didn't catch, since I don't know a lot about how this works.)
