From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synergy: 1.13.1.41 -> 1.14.1.32
Date: Tue, 02 Nov 2021 19:10:48 +0000
Message-ID: <144267.rc741390470@nixpkgs.nixlore.dev>
In-Reply-To: <144267.patch.88e9dfdbecd8@nixpkgs.nixlore.dev>
References: <144267@nixpkgs.nixlore.dev> <144267.patch.88e9dfdbecd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144267#discussion_r741390470
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
> @@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = lib.optional (!withGUI) "-DSYNERGY_BUILD_LEGACY_GUI=OFF";

looks like this has changed:
```
CMake Warning at src/lib/arch/CMakeLists.txt:46 (find_package):
  By not providing "FindQt5.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "Qt5", but
  CMake did not find one.

  Could not find a package configuration file provided by "Qt5" with any of
  the following names:

    Qt5Config.cmake
    qt5-config.cmake
```
