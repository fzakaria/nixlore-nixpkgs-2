From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Package.gdcm: 3.0.6 -> 3.0.7
Date: Mon, 06 Jul 2020 04:49:29 +0000
Message-ID: <92377.rc449981951@nixpkgs.nixlore.dev>
In-Reply-To: <92377.patch.8831dc3c1afc@nixpkgs.nixlore.dev>
References: <92377@nixpkgs.nixlore.dev> <92377.patch.8831dc3c1afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92377#discussion_r449981951
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -777,6 +777,11 @@ in {
>  
>    glom = callPackage ../development/python-modules/glom { };
>  
> +  gdcm = toPythonModule (pkgs.gdcm.override {

```suggestion
  gdcm = disabledIf isPy27 (toPythonModule (pkgs.gdcm.override {
```
```
CMake Error at /nix/store/chym796aj801mr50hy0yy0cjqljsyrm3-cmake-3.17.3/share/cmake-3.17/Modules/FindPackageHandleStandardArgs.cmake:164 (message):
  Could NOT find PythonInterp: Found unsuitable version "2.7.18", but
  required is at least "3.2" (found
  /nix/store/l7qqqls96q6x7wgvii6p0chin5ni74yz-python-2.7.18/bin/python)
Call Stack (most recent call first):
  /nix/store/chym796aj801mr50hy0yy0cjqljsyrm3-cmake-3.17.3/share/cmake-3.17/Modules/FindPackageHandleStandardArgs.cmake:443 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/chym796aj801mr50hy0yy0cjqljsyrm3-cmake-3.17.3/share/cmake-3.17/Modules/FindPythonInterp.cmake:169 (FIND_PACKAGE_HANDLE_STANDARD_ARGS)
  Wrapping/Python/CMakeLists.txt:51 (find_package)
```
