From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] KDE-frameworks: 5.85 -> 5.86
Date: Thu, 23 Sep 2021 21:21:36 +0000
Message-ID: <137669.c926170911@nixpkgs.nixlore.dev>
In-Reply-To: <137669@nixpkgs.nixlore.dev>
References: <137669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137669#issuecomment-926170911
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`kio` has multiple issues:

First, it fails completely to build:
```
-- Looking for include file attr/libattr.h
-- Looking for include file attr/libattr.h - not found
-- Looking for include file sys/xattr.h
-- Looking for include file sys/xattr.h - found
-- Looking for include file sys/acl.h
-- Looking for include file sys/acl.h - not found
-- Looking for include file acl/libacl.h
-- Looking for include file acl/libacl.h - not found
CMake Error at /nix/store/v0yinqwvnycdjl23ch1qkas9ifzjwl64-cmake-3.21.2/share/cmake-3.21/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
  Could NOT find LibMount (missing: LibMount_INCLUDE_DIRS LibMount_LIBRARIES)
Call Stack (most recent call first):
  /nix/store/v0yinqwvnycdjl23ch1qkas9ifzjwl64-cmake-3.21.2/share/cmake-3.21/Modules/FindPackageHandleStandardArgs.cmake:594 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/2rimj7mxvmdsakpk2y4agjf40x4ki8zp-extra-cmake-modules-5.86.0/share/ECM/find-modules/FindLibMount.cmake:50 (find_package_handle_standard_args)
  CMakeLists.txt:135 (find_package)
```

After adding `util-linuxMinimal`…
- it is still missing the `kded` runtime package
- doesn't have (optional) support for gssapi
- doesn't have (recommended) support for ACLs

This fixes most of those issues for me:
```diff
diff --git a/pkgs/development/libraries/kde-frameworks/kio/default.nix b/pkgs/development/libraries/kde-frameworks/kio/default.nix
index 47b958ea0b3..5a2fa7f30d3 100644
--- a/pkgs/development/libraries/kde-frameworks/kio/default.nix
+++ b/pkgs/development/libraries/kde-frameworks/kio/default.nix
@@ -1,8 +1,9 @@
 {
-  mkDerivation, fetchpatch,
+  stdenv, lib, mkDerivation, fetchpatch,
   extra-cmake-modules, kdoctools, qttools,
+  acl, attr, libkrb5, util-linuxMinimal ? null,
   karchive, kbookmarks, kcompletion, kconfig, kconfigwidgets, kcoreaddons,
-  kdbusaddons, ki18n, kiconthemes, kitemviews, kjobwidgets, knotifications,
+  kdbusaddons, kded, ki18n, kiconthemes, kitemviews, kjobwidgets, knotifications,
   kservice, ktextwidgets, kwallet, kwidgetsaddons, kwindowsystem, kxmlgui,
   qtbase, qtscript, qtx11extras, solid, kcrash
 }:
@@ -11,9 +12,13 @@ mkDerivation {
   name = "kio";
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
   buildInputs = [
+    libkrb5 # provides GSSAPI support, libheimdal would work as well
     karchive kconfigwidgets kdbusaddons ki18n kiconthemes knotifications
     ktextwidgets kwallet kwidgetsaddons kwindowsystem qtscript qtx11extras
     kcrash
+  ] ++ lib.lists.optionals stdenv.isLinux [
+    acl attr # both are needed for ACL support
+    util-linuxMinimal # provides libmount
   ];
   propagatedBuildInputs = [
     kbookmarks kcompletion kconfig kcoreaddons kitemviews kjobwidgets kservice
```

There's one remaining issue of which I'm not sure how to properly solve it. It complains about the `kded` runtime package:
```
-- The following RUNTIME packages have not been found:

 * KDED, Daemon providing session services
   KDED is used at runtime for proxy management and cookie storage
```

Adding it as `propagatedBuildInput` causes `error: infinite recursion encountered, at undefined position`. In practise, it might "just work" without explicitely adding it, because enough other components of an environment using `kio` might pull in `kded` at buildtime or runtime, but I'm not sure whether there might be other side-effects of such an undeclared runtime dependency.
