From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: 1.0.0 -> 1.1.0
Date: Sat, 15 Apr 2023 21:18:33 +0000
Message-ID: <226265.c1509973034@nixpkgs.nixlore.dev>
In-Reply-To: <226265@nixpkgs.nixlore.dev>
References: <226265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226265#issuecomment-1509973034
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those hacks are not there to fix builds but to provide useful error messages when upgrading them and they try to install new files to other store paths.

But can confirm it is not necessary – with Meson 1.0.0:
```
[0/1] Installing files.
Installing src/power-profiles-daemon to /nix/store/dr7n7iv00ydz10p6dmnh6zvgmcnhfayl-power-profiles-daemon-0.12/libexec
Installing /build/source/build/src/powerprofilesctl to /nix/store/dr7n7iv00ydz10p6dmnh6zvgmcnhfayl-power-profiles-daemon-0.12/bin
Installation failed due to insufficient permissions.
Attempting to use polkit to gain elevated privileges...
pkexec must be setuid root
FAILED: meson-internal__install 
/nix/store/vs8pgydqp4jrmm0hy0lblaxd2rzph91v-meson-1.0.0/bin/meson install --no-rebuild
```
With Meson 1.1.0:
```
Installing /build/source/data/net.hadess.PowerProfiles.policy to /nix/store/p9phjbr3scmlhzm521rp79axd9k84013-polkit-122/share/polkit-1/actions
Installation failed due to insufficient permissions.
Traceback (most recent call last):
  File "/nix/store/q86dqxx6fh7f19zv865iicwf13pvn3fm-meson-1.1.0/lib/python3.10/site-packages/mesonbuild/minstall.py", line 547, in do_install
    self.install_data(d, dm, destdir, fullprefix)
  File "/nix/store/q86dqxx6fh7f19zv865iicwf13pvn3fm-meson-1.1.0/lib/python3.10/site-packages/mesonbuild/minstall.py", line 620, in install_data
    if self.do_copyfile(fullfilename, outfilename, makedirs=(dm, outdir)):
  File "/nix/store/q86dqxx6fh7f19zv865iicwf13pvn3fm-meson-1.1.0/lib/python3.10/site-packages/mesonbuild/minstall.py", line 422, in do_copyfile
    self.copy2(from_file, to_file)
  File "/nix/store/q86dqxx6fh7f19zv865iicwf13pvn3fm-meson-1.1.0/lib/python3.10/site-packages/mesonbuild/minstall.py", line 322, in copy2
    shutil.copy2(*args, **kwargs)
  File "/nix/store/fdqpyj613dr0v1l1lrzqhzay7sk4xg87-python3-3.10.10/lib/python3.10/shutil.py", line 434, in copy2
    copyfile(src, dst, follow_symlinks=follow_symlinks)
  File "/nix/store/fdqpyj613dr0v1l1lrzqhzay7sk4xg87-python3-3.10.10/lib/python3.10/shutil.py", line 256, in copyfile
    with open(dst, 'wb') as fdst:
PermissionError: [Errno 13] Permission denied: '/nix/store/p9phjbr3scmlhzm521rp79axd9k84013-polkit-122/share/polkit-1/actions/net.hadess.PowerProfiles.policy'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/q86dqxx6fh7f19zv865iicwf13pvn3fm-meson-1.1.0/lib/python3.10/site-packages/mesonbuild/mesonmain.py", line 194, in run
    return options.run_func(options)
  File "/nix/store/q86dqxx6fh7f19zv865iicwf13pvn3fm-meson-1.1.0/lib/python3.10/site-packages/mesonbuild/minstall.py", line 835, in run
    installer.do_install(datafilename)
  File "/nix/store/q86dqxx6fh7f19zv865iicwf13pvn3fm-meson-1.1.0/lib/python3.10/site-packages/mesonbuild/minstall.py", line 568, in do_install
    s.register(sys.stdin, selectors.EVENT_READ)
  File "/nix/store/fdqpyj613dr0v1l1lrzqhzay7sk4xg87-python3-3.10.10/lib/python3.10/selectors.py", line 360, in register
    self._selector.register(key.fd, poller_events)
PermissionError: [Errno 1] Operation not permitted

ERROR: Unhandled python OSError. This is probably not a Meson bug, but an issue with your build environment.
FAILED: meson-internal__install 
/nix/store/q86dqxx6fh7f19zv865iicwf13pvn3fm-meson-1.1.0/bin/meson install --no-rebuild
```
Patch used to test this
```patch
diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
index fb0c5d45fb9..846c45ba139 100644
--- a/pkgs/development/tools/build-managers/meson/default.nix
+++ b/pkgs/development/tools/build-managers/meson/default.nix
@@ -13,15 +13,16 @@
 , AppKit
 , Cocoa
 , libxcrypt
+, version ? "1.0.0"
+, hash ? "sha256-qlCkukVXwl59SERqv96FeVfc31g4X/++Zwug6O+szgU="
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "meson";
-  version = "1.1.0";
+  inherit version;
 
   src = python3.pkgs.fetchPypi {
-    inherit pname version;
-    hash = "sha256-2WFsRM1sU2if+PBfxpWKaT8uF8NHKo2vg87lXav/gp8=";
+    inherit pname version hash;
   };
 
   patches = [
@@ -72,6 +73,14 @@ python3.pkgs.buildPythonApplication rec {
         "docs/yaml/objects/dep.yaml"
       ];
     })
+
+  ] ++ lib.optionals (lib.versionOlder version "1.1.0") [
+    # tests: avoid unexpected failure when cmake is not installed
+    # https://github.com/mesonbuild/meson/pull/11321
+    (fetchpatch {
+      url = "https://github.com/mesonbuild/meson/commit/a38ad3039d0680f3ac34a6dc487776c79c48acf3.patch";
+      hash = "sha256-9YaXwc+F3Pw4BjuOXqva4MD6DAxX1k5WLbn0xzwuEmw=";
+    })
   ];
 
   setupHook = ./setup-hook.sh;
diff --git a/pkgs/os-specific/linux/power-profiles-daemon/default.nix b/pkgs/os-specific/linux/power-profiles-daemon/default.nix
index 648442ad757..05bbd1fc765 100644
--- a/pkgs/os-specific/linux/power-profiles-daemon/default.nix
+++ b/pkgs/os-specific/linux/power-profiles-daemon/default.nix
@@ -41,7 +41,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
-    meson
+    (meson.override {
+      version = "1.1.0";
+      hash = "sha256-2WFsRM1sU2if+PBfxpWKaT8uF8NHKo2vg87lXav/gp8=";
+    })
     ninja
     gettext
     gtk-doc
@@ -73,8 +76,6 @@ stdenv.mkDerivation rec {
     umockdev
   ];
 
-  strictDeps = true;
-
   # for cli tool
   pythonPath = [
     python3.pkgs.pygobject3
@@ -93,8 +94,6 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  PKG_CONFIG_POLKIT_GOBJECT_1_POLICYDIR = "${placeholder "out"}/share/polkit-1/actions";
-
   # Avoid double wrapping
   dontWrapGApps = true;
 
```
