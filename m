From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Tue, 11 Jul 2023 16:51:45 +0000
Message-ID: <201562.rc1260006823@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1256474716@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1256474716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1260006823
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +
> +  buildInputs = [
> +    llvmPackages.libunwind
> +  ];
> +  nativeBuildInputs = [
> +    cmake
> +    git

The version is already specified as a Cmake variable.

I just tried to remove git and git is not only used for the version. The build fails on an finding a rpmlib (this doesn't seem to be optionnal):
```
CMake Error at /nix/store/f8inixjb36rcxvjwsghqlqqxgbrdrvly-cmake-3.26.4/share/cmake-3.26/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
  Could NOT find Git (missing: GIT_EXECUTABLE)
Call Stack (most recent call first):
  /nix/store/f8inixjb36rcxvjwsghqlqqxgbrdrvly-cmake-3.26.4/share/cmake-3.26/Modules/FindPackageHandleStandardArgs.cmake:600 (_FPHSA_FAILURE_MESSAGE
)
  /nix/store/f8inixjb36rcxvjwsghqlqqxgbrdrvly-cmake-3.26.4/share/cmake-3.26/Modules/FindGit.cmake:128 (find_package_handle_standard_args)
  libraries/cmake/source/modules/utils.cmake:77 (find_package)
  libraries/cmake/source/modules/utils.cmake:154 (patchSubmoduleSourceCode)
  libraries/cmake/source/modules/Findlibrpm.cmake:10 (importSourceSubmodule)
  CMakeLists.txt:161 (find_package)
  CMakeLists.txt:57 (importLibraries)
  CMakeLists.txt:211 (main)
```
