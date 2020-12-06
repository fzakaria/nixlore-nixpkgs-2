From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update idevicerestore to 1.0.0 (+ required libraries to latest stable releases)
Date: Sun, 06 Dec 2020 02:04:50 +0000
Message-ID: <105846.r545663651@nixpkgs.nixlore.dev>
In-Reply-To: <105846@nixpkgs.nixlore.dev>
References: <105846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105846#pullrequestreview-545663651
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I finally have it all passing.

Nice!

My individual suggestions as a full diff:

```diff
% g --no-pager d
diff --git a/pkgs/development/libraries/libgpod/default.nix b/pkgs/development/libraries/libgpod/default.nix
index 6e1d45ac9b6..be23340d0ee 100644
--- a/pkgs/development/libraries/libgpod/default.nix
+++ b/pkgs/development/libraries/libgpod/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, lib, fetchurl, gettext, perlPackages, intltool, autoconf, automake,
-  libtool, pkgconfig, glib, libxml2, sqlite, zlib, sg3_utils, gdk-pixbuf, taglib,
+{ stdenv, lib, fetchurl, perlPackages, intltool, autoreconfHook,
+  pkgconfig, glib, libxml2, sqlite, zlib, sg3_utils, gdk-pixbuf, taglib,
   libimobiledevice,
   monoSupport ? false, mono, gtk-sharp-2_0
 }:
@@ -20,14 +20,10 @@ stdenv.mkDerivation rec {
     substituteInPlace configure.ac --replace 'libplist >= 1.0' 'libplist-2.0 >= 2.2'
   '';
 
-  preConfigure = ''
-    configureFlagsArray=( --with-udev-dir=$out/lib/udev )
-    autoreconf -vi
-  '';
-
   configureFlags = [
     "--without-hal"
     "--enable-udev"
+    "--with-udev-dir=${placeholder "out"}/lib/udev"
   ] ++ lib.optionals monoSupport [ "--with-mono" ];
 
   dontStrip = true;
@@ -35,7 +31,7 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = [ glib libxml2 sqlite zlib sg3_utils
     gdk-pixbuf taglib libimobiledevice ];
 
-  nativeBuildInputs = [ automake autoconf gettext intltool libtool pkgconfig ]
+  nativeBuildInputs = [ autoreconfHook intltool pkgconfig ]
     ++ (with perlPackages; [ perl XMLParser ])
     ++ lib.optionals monoSupport [ mono gtk-sharp-2_0 ];
```

---

Also, unfortunetly for us, with your fixes `nixpkgs-review` points out two more cases where the updated pkg-config of `libplist` needs adjustment:

```
builder for '/nix/store/cgyj4n7y5vfp2vjzzb3mmakkvd9pvwpg-ifuse-2018-10-08.drv' failed with exit code 1; last 10 log lines:
  
  No package 'libplist' found
```
```
builder for '/nix/store/9bhc3hwgbq3hhy7pgw55xv4kv7d1x0s3-ideviceinstaller-2018-10-01.drv' failed with exit code 1; last 10 log lines:
  
  No package 'libplist' found
```

These `libimobiledevice` people seem to be quite productive :D
