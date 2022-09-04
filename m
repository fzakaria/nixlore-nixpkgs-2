From: "0x715C" <0x715C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: CEMU
Date: Sun, 04 Sep 2022 04:17:38 +0000
Message-ID: <188187.c1236256398@nixpkgs.nixlore.dev>
In-Reply-To: <188187@nixpkgs.nixlore.dev>
References: <188187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188187#issuecomment-1236256398
X-GitHub-Login: 0x715C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried overriding imgui,
```
(imgui.overrideAttrs(old: rec {
      cmakeSrc = fetchurl {
        url = "https://raw.githubusercontent.com/microsoft/vcpkg/master/ports/imgui/CMakeLists.txt";
        sha256 = "sha256-Ji+u1QcUnImqt1cv0sKpaPhDyikABD4wqcM5c17Qio8=";
        };
      imguiConfigSrc = fetchurl {
        url = "https://raw.githubusercontent.com/microsoft/vcpkg/master/ports/imgui/imgui-config.cmake.in";
        sha256 = "sha256-kVKPYMypPTvOBC0qwWpjFpAl7CWjRFO0mAMSbtGRU64=";
        };
      prePatch = old.installPhase + ''
        cp "${cmakeSrc}" CMakeLists.txt
        cp "${imguiConfigSrc}" imgui-config.cmake.in
      '';
      installPhase = ''
      '';
      buildInputs = [cmake];
      dontBuild = false;
      }))
```
It stopped whining about imgui, but now it tries to find glslang.
> CMake Error at CMakeLists.txt:83 (find_package):
>   By not providing "Findglslang.cmake" in CMAKE_MODULE_PATH this project has
>   asked CMake to find a package configuration file provided by "glslang", but
>   CMake did not find one.
>
>   Could not find a package configuration file provided by "glslang" with any
>   of the following names:
>
>     glslangConfig.cmake
>     glslang-config.cmake
>
>   Add the installation prefix of "glslang" to CMAKE_PREFIX_PATH or set
>   "glslang_DIR" to a directory containing one of the above files.  If
>   "glslang" provides a separate development package or SDK, be sure it has
>   been installed.
