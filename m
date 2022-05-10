From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musikcube: fix Darwin build
Date: Tue, 10 May 2022 05:57:48 +0000
Message-ID: <168173.c1121962144@nixpkgs.nixlore.dev>
In-Reply-To: <168173@nixpkgs.nixlore.dev>
References: <168173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168173#issuecomment-1121962144
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This MR seems to have broken musikcube on Linux:

```
-- Checking for module 'libsystemd'
--   No package 'libsystemd' found
CMake Error at /nix/store/483fbrh8qyby7ivqmvz09k54976zia92-cmake-3.22.3/share/cmake-3.22/Modules/FindPkgConfig.cmake:603 (message):
  A required package was not found
Call Stack (most recent call first):
  /nix/store/483fbrh8qyby7ivqmvz09k54976zia92-cmake-3.22.3/share/cmake-3.22/Modules/FindPkgConfig.cmake:825 (_pkg_check_modules_internal)
  src/plugins/mpris/CMakeLists.txt:6 (pkg_check_modules)


-- Configuring incomplete, errors occurred!
See also "/build/source/build/CMakeFiles/CMakeOutput.log".
```

I have no idea why, though - as far as I can tell, you didn't change anything about how systemd gets passed in.
