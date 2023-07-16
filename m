From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023-08-02
Date: Sun, 16 Jul 2023 23:30:08 +0000
Message-ID: <240543.c1637215963@nixpkgs.nixlore.dev>
In-Reply-To: <240543@nixpkgs.nixlore.dev>
References: <240543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240543#issuecomment-1637215963
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can try to ask about manifest-mode, but I'm not sure that it's cause of the issue?

I tried your suggestion (thank you) but it still fails with the sentry error or with an vcpkg-root not found error when I tried to set the VCPKG_ROOT to the nix-store version instead of the submodule one because I (in all cases) have to use the one in the nix-store as the other one is not executable:
```
zsh: no such file or directory: /home/sebtm/Projects/proton-bridge/internal/frontend/bridge-gui/bridge-gui/../../../../extern/vcpkg/vcpkg
```

Build errors:
```
CMake Error at /home/sebtm/Projects/proton-bridge/extern/vcpkg/scripts/buildsystems/vcpkg.cmake:853 (_find_package):
  Could not find a package configuration file provided by "sentry" with any
  of the following names:

    sentryConfig.cmake
    sentry-config.cmake

  Add the installation prefix of "sentry" to CMAKE_PREFIX_PATH or set
  "sentry_DIR" to a directory containing one of the above files.  If "sentry"
  provides a separate development package or SDK, be sure it has been
  installed.
Call Stack (most recent call first):
  CMakeLists.txt:86 (find_package)
```

```
CMake Error at /nix/store/qghnj7px7cznsdkakilw6c40cbp7mgyh-vcpkg-2023-06-22/share/vcpkg/scripts/buildsystems/vcpkg.cmake:893 (message):
  Could not find .vcpkg-root
Call Stack (most recent call first):
  /nix/store/zhq7gd56lja5c4sxmsppbjx6k387c33v-cmake-3.26.4/share/cmake-3.26/Modules/CMakeDetermineSystem.cmake:148 (include)
  CMakeLists.txt:29 (project)
```

I hope it's fine for you to discuss here otherwise I'm open to move this to an issue but I thought maybe it's a vcpkg issue with Nix we can figure out. Also I'm not very familiar with the toolchain so happy for any input ✌🏻
