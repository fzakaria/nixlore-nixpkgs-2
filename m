From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamermm: 1.10.0 -> unstable-2022-05-03
Date: Mon, 02 May 2022 21:36:20 +0000
Message-ID: <171274.c1115393843@nixpkgs.nixlore.dev>
In-Reply-To: <171274@nixpkgs.nixlore.dev>
References: <171274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171274#issuecomment-1115393843
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gave it a try but did not manage to get any further than @austinbutler.
I am still not sure what part is supposed to generate Makefile targets for the cc files, none of the following looks promising:

- https://gitlab.gnome.org/GNOME/gstreamermm/-/blob/dfd80ddb4eac02ae6c48a076a9cd9a1dc9e7bed2/gstreamer/src/Makefile.am
- https://gitlab.gnome.org/GNOME/mm-common/-/blob/1e163f565e907d71cbec98728aaa74ce2241adaf/am_include/generate-binding.am
- https://gitlab.gnome.org/GNOME/gstreamermm/-/blob/dfd80ddb4eac02ae6c48a076a9cd9a1dc9e7bed2/gstreamer/gstreamermm/Makefile.am
- https://gitlab.gnome.org/GNOME/mm-common/-/blob/1e163f565e907d71cbec98728aaa74ce2241adaf/am_include/compile-binding.am
- https://gitlab.gnome.org/GNOME/gstreamermm/-/blob/dfd80ddb4eac02ae6c48a076a9cd9a1dc9e7bed2/gstreamer/gstreamermm/filelist.am

The `files_built_cc` defined in the last file only seem to be used in dependencies side of the rules.

This is what I tried:

```patch
diff --git a/pkgs/development/libraries/glibmm/default.nix b/pkgs/development/libraries/glibmm/default.nix
index f409935372e..49c39a8e353 100644
--- a/pkgs/development/libraries/glibmm/default.nix
+++ b/pkgs/development/libraries/glibmm/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, pkg-config, gnum4, glib, libsigcxx, gnome, darwin, meson, ninja }:
+{ lib, stdenv, fetchurl, pkg-config, gnum4, perl, glib, libsigcxx, gnome, darwin, meson, ninja }:
 
 stdenv.mkDerivation rec {
   pname = "glibmm";
@@ -22,7 +22,15 @@ stdenv.mkDerivation rec {
   buildInputs = lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
     Cocoa
   ]);
-  propagatedBuildInputs = [ glib libsigcxx ];
+  propagatedBuildInputs = [
+    glib
+    libsigcxx
+
+    # For gmmproc
+    (perl.withPackages (p: [
+      p.XMLParser
+    ]))
+  ];
 
   doCheck = false; # fails. one test needs the net, another /etc/fstab
 
diff --git a/pkgs/development/libraries/gstreamer/gstreamermm/default.nix b/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
index 3eb8a002c93..3953502ad5b 100644
--- a/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
+++ b/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
@@ -1,8 +1,24 @@
-{ lib, stdenv, fetchFromGitLab, fetchurl, pkg-config, file, glibmm, gst_all_1, gnome }:
+{ lib
+, stdenv
+, fetchFromGitLab
+, fetchurl
+, autoconf
+, automake
+, libtool
+, mm-common
+, pkg-config
+, file
+, glibmm
+, gst_all_1
+, nix-update-script
+}:
+
 stdenv.mkDerivation rec {
   pname = "gstreamermm";
   version = "unstable-2021-09-15";
 
+  outputs = [ "out" "dev" ];
+
   src = fetchFromGitLab {
     # https://gitlab.gnome.org/GNOME/gstreamermm
     domain = "gitlab.gnome.org";
@@ -12,29 +28,34 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-4VwVyu0RzvtsTq/UWZ3//KCY0qxfMrdqDCpMnEGe9YA=";
   };
 
-  srcStable = let version = "1.10.0"; in fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "0q4dx9sncqbwgpzma0zvj6zssc279yl80pn8irb95qypyyggwn5y";
-  };
 
-  # add generated sources from tarball release: allocator.cc ...
-  postUnpack = ''
-    tar -x --skip-old-files -C source/ --strip-components=1 -f $srcStable
-  '';
+  nativeBuildInputs = [
+    autoconf
+    automake
+    libtool
+    mm-common
+    pkg-config
+    file
+  ];
 
-  outputs = [ "out" "dev" ];
+  propagatedBuildInputs = [
+    glibmm
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+  ];
 
-  nativeBuildInputs = [ pkg-config file ];
+  # enableParallelBuilding = true;
 
-  propagatedBuildInputs = [ glibmm gst_all_1.gst-plugins-base ];
+  preConfigure = ''
+    makeFlagsArray+=("PERL=$(type -P perl)")
+    NOCONFIGURE=1 ./autogen.sh
+  '';
 
-  enableParallelBuilding = true;
+  makeFlags = "V=1";
 
   passthru = {
-    updateScript = gnome.updateScript {
+    updateScript = nix-update-script {
       attrPath = "gst_all_1.gstreamermm";
-      packageName = "gstreamermm";
-      versionPolicy = "odd-unstable";
     };
   };
 
```
