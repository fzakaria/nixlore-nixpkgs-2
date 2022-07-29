From: "haizaar" <haizaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flameshot doesn't build
Date: Fri, 29 Jul 2022 12:51:04 +0000
Message-ID: <183658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183658
X-GitHub-Login: haizaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Here is my diff (trying to fix shortcuts support: https://github.com/flameshot-org/flameshot/issues/2773#issuecomment-1199181421)
```
$ git diff
diff --git a/pkgs/tools/misc/flameshot/default.nix b/pkgs/tools/misc/flameshot/default.nix
index 4bbe0508c12..fc987fc7801 100644
--- a/pkgs/tools/misc/flameshot/default.nix
+++ b/pkgs/tools/misc/flameshot/default.nix
@@ -28,6 +28,8 @@ mkDerivation rec {
   nativeBuildInputs = [ cmake qttools qtsvg ];
   buildInputs = [ qtbase ];
 
+  cmakeFlags = [ "-DUSE_WAYLAND_CLIPBOARD=1" ];
+
   meta = with lib; {
     description = "Powerful yet simple to use screenshot software";
     homepage = "https://github.com/flameshot-org/flameshot";

```
2. Trying to build it with `nix-shell -p flameshot -I nixpkgs=~/dev/nixpkgs` fails with the below log. It doesn't matter what flags I add - it fails with that KF5GuiAddonsConfig issue.

### Notify maintainers
CC @scode @oxalica 


### Build log
```
this derivation will be built:
  /nix/store/fmyx6i5wdv7ax58k82n1r1lxhb4r7k3c-flameshot-12.0.0.drv
building '/nix/store/fmyx6i5wdv7ax58k82n1r1lxhb4r7k3c-flameshot-12.0.0.drv'...
qtPreHook
unpacking sources
unpacking source archive /nix/store/x4i8365i3vw6khmb3224z2qn65xwn72m-source
source root is source
patching sources
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/k618g10ka6bgkskhna03fphicfmjh14f-flameshot-12.0.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/k618g10ka6bgkskhna03fphicfmjh14f-flameshot-12.0.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/k618g10ka6bgkskhna03fphicfmjh14f-flameshot-12.0.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/k618g10ka6bgkskhna03fphicfmjh14f-flameshot-12.0.0/share/doc/flameshot -DCMAKE_INSTALL_INFODIR=/nix/store/k618g10ka6bgkskhna03fphicfmjh14f-flameshot-12.0.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/k618g10ka6bgkskhna03fphicfmjh14f-flameshot-12.0.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/k618g10ka6bgkskhna03fphicfmjh14f-flameshot-12.0.0/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/k618g10ka6bgkskhna03fphicfmjh14f-flameshot-12.0.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/k618g10ka6bgkskhna03fphicfmjh14f-flameshot-12.0.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/k618g10ka6bgkskhna03fphicfmjh14f-flameshot-12.0.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/k618g10ka6bgkskhna03fphicfmjh14f-flameshot-12.0.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/aq67a6bzcjyh6rcjj78miirqjl9rav72-gcc-wrapper-11.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/9izhv7bayzj8sr7m5n7c4qw1qk2fhq9s-binutils-2.38/bin/ranlib -DCMAKE_AR=/nix/store/9izhv7bayzj8sr7m5n7c4qw1qk2fhq9s-binutils-2.38/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/k618g10ka6bgkskhna03fphicfmjh14f-flameshot-12.0.0 -DUSE_WAYLAND_CLIPBOARD=1 
-- The CXX compiler identification is GNU 11.3.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/aq67a6bzcjyh6rcjj78miirqjl9rav72-gcc-wrapper-11.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Warning at cmake/Cache.cmake:28 (message):
  ccache is enabled but was not found.  Not using it
Call Stack (most recent call first):
  CMakeLists.txt:80 (include)


-- Performing Test Wall_FLAG_SUPPORTED
-- Performing Test Wall_FLAG_SUPPORTED - Success
-- Performing Test pedantic_FLAG_SUPPORTED
-- Performing Test pedantic_FLAG_SUPPORTED - Success
-- Performing Test Wextra_FLAG_SUPPORTED
-- Performing Test Wextra_FLAG_SUPPORTED - Success
CMake Warning at src/CMakeLists.txt:14 (find_package):
  By not providing "FindKF5GuiAddons.cmake" in CMAKE_MODULE_PATH this project
  has asked CMake to find a package configuration file provided by
  "KF5GuiAddons", but CMake did not find one.

  Could not find a package configuration file provided by "KF5GuiAddons" with
  any of the following names:

    KF5GuiAddonsConfig.cmake
    kf5guiaddons-config.cmake

  Add the installation prefix of "KF5GuiAddons" to CMAKE_PREFIX_PATH or set
  "KF5GuiAddons_DIR" to a directory containing one of the above files.  If
  "KF5GuiAddons" provides a separate development package or SDK, be sure it
  has been installed.


Flameshot predefined color palette large: false
-- Could NOT find Git (missing: GIT_EXECUTABLE) 
git command is not found
-- Configuring done
CMake Error at src/CMakeLists.txt:63 (add_executable):
  Target "flameshot" links to target "KF5::GuiAddons" but the target was not
  found.  Perhaps a find_package() call is missing for an IMPORTED target, or
  an ALIAS target is missing?


-- Generating done
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_C_COMPILER
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025


CMake Generate step failed.  Build files cannot be regenerated correctly.
error: builder for '/nix/store/fmyx6i5wdv7ax58k82n1r1lxhb4r7k3c-flameshot-12.0.0.drv' failed with exit code 1;
       last 10 log lines:
       > CMake Warning:
       >   Manually-specified variables were not used by the project:
       >
       >     BUILD_TESTING
       >     CMAKE_C_COMPILER
       >     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
       >     CMAKE_POLICY_DEFAULT_CMP0025
       >
       > 
       > CMake Generate step failed.  Build files cannot be regenerated correctly.
       For full logs, run 'nix log /nix/store/fmyx6i5wdv7ax58k82n1r1lxhb4r7k3c-flameshot-12.0.0.drv'.

```


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.12, NixOS, 22.11 (Raccoon), 22.11pre393395.2d372784634`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(haizaar): `""`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/183658
