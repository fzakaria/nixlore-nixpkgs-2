From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] more fucking garbage
Date: Fri, 08 Sep 2023 14:24:20 +0000
Message-ID: <254047.patch.07e164809388@nixpkgs.nixlore.dev>
In-Reply-To: <254047@nixpkgs.nixlore.dev>
References: <254047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254047/commits/07e164809388843e6f7d8bfc40744213d8a8f645
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cl/clipper-tls-sniffer/package.nix        |  5 +--
 pkgs/development/libraries/frida/default.nix  | 32 ++++++++++++++++---
 .../frida/devkit-py-use-env-var-path.patch    | 18 ++++++++++-
 .../libraries/frida/frida-gum/default.nix     |  5 +--
 .../libraries/frida/lib-wrapper.nix           |  8 ++---
 pkgs/development/libraries/glib/default.nix   | 13 ++++----
 6 files changed, 61 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/cl/clipper-tls-sniffer/package.nix b/pkgs/by-name/cl/clipper-tls-sniffer/package.nix
index 59b54d61ab24..08ce30791d5c 100644
--- a/pkgs/by-name/cl/clipper-tls-sniffer/package.nix
+++ b/pkgs/by-name/cl/clipper-tls-sniffer/package.nix
@@ -1,4 +1,4 @@
-{ rustPlatform, stdenv, lib, fridaPackages, slirp4netns, glib, pkg-config, protobuf, makeWrapper, openssl }:
+{ rustPlatform, stdenv, lib, fridaPackages, slirp4netns, pkg-config, protobuf, makeWrapper, openssl }:
 let
   wrapperArgs = lib.optionals stdenv.isLinux [
     "--prefix PATH ':' '${slirp4netns}/bin'"
@@ -25,6 +25,8 @@ rustPlatform.buildRustPackage {
   env = {
     # Avoid requiring nightly Rust.
     RUSTC_BOOTSTRAP = 1;
+  } // lib.optionalAttrs stdenv.isLinux {
+    NIX_LDFLAGS = "-L ${fridaPackages.frida-gum}";
   };
 
   preConfigure = ''
@@ -41,7 +43,6 @@ rustPlatform.buildRustPackage {
   buildInputs = [
     openssl
   ] ++ lib.optionals stdenv.isLinux [
-    glib
     fridaPackages.frida-gum
   ];
 
diff --git a/pkgs/development/libraries/frida/default.nix b/pkgs/development/libraries/frida/default.nix
index 90a4b692384e..633b4c2a2deb 100644
--- a/pkgs/development/libraries/frida/default.nix
+++ b/pkgs/development/libraries/frida/default.nix
@@ -1,14 +1,38 @@
-{ lib, pkgs, fetchFromGitHub }:
+{ lib, newScope, pcre2, libffi, glib }:
 
-lib.makeScope pkgs.newScope (self: with self; {
+let
+  staticfy = pkg: pkg.overrideAttrs (oldAttrs: {
+    pname = "${oldAttrs.pname}-static";
+    configureFlags = oldAttrs.configureFlags or [ ] ++ [ "--disable-shared" ];
+    mesonFlags = oldAttrs.mesonFlags or [ ] ++ [ "-Ddefault_library=static" ];
+  });
+in
+lib.makeScope newScope (self: with self; {
   # frida uses a "creative" structure in which they have a large repo with a
   # bunch of submodules, and they only tag the main repo, so we have to do
   # this.
   srcs = builtins.fromJSON (builtins.readFile ./versions.json);
 
-  capstone = callPackage ./capstone { inherit (self) srcs; };
+  # HACK: we want static libs that are dynamically linked to glibc. this is a
+  # *really* weird requirement, for which it seems like the best option is
+  # simply to hack the individual packages in question.
+  pcre2-static = staticfy pcre2;
 
-  frida-gum-unwrapped = callPackage ./frida-gum { inherit (self) srcs; };
+  libffi-static = (staticfy libffi).overrideAttrs (oldAttrs: {
+    doCheck = false;
+  });
+
+  glib-static = staticfy (glib.override (old: {
+    pcre2 = self.pcre2-static;
+    libffi = self.libffi-static;
+    # docs are not available in static builds and we don't need them anyway.
+    withDocs = false;
+  }));
+  capstone = staticfy (callPackage ./capstone { inherit (self) srcs; });
+
+  frida-gum-unwrapped = (callPackage ./frida-gum { inherit (self) srcs; }).overrideAttrs (oldAttrs: {
+    mesonFlags = oldAttrs.mesonFlags or [ ] ++ [ "-Ddefault_library=static" ];
+  });
   wrapFridaLib = callPackage ./lib-wrapper.nix { inherit (self) srcs platforms; };
   frida-gum = self.wrapFridaLib { unwrapped = self.frida-gum-unwrapped; devkitName = "frida-gum"; selfDerivation = self.frida-gum; };
 
diff --git a/pkgs/development/libraries/frida/devkit-py-use-env-var-path.patch b/pkgs/development/libraries/frida/devkit-py-use-env-var-path.patch
index 903891c54324..bfc6441ada40 100644
--- a/pkgs/development/libraries/frida/devkit-py-use-env-var-path.patch
+++ b/pkgs/development/libraries/frida/devkit-py-use-env-var-path.patch
@@ -1,5 +1,5 @@
 diff --git a/releng/devkit.py b/releng/devkit.py
-index 45a422a..4d06daf 100755
+index 45a422a..4fc4f10 100755
 --- a/releng/devkit.py
 +++ b/releng/devkit.py
 @@ -11,6 +11,7 @@ import shlex
@@ -35,3 +35,19 @@ index 45a422a..4d06daf 100755
  
      devkit_header_lines = []
      umbrella_header = header_files[0]
+@@ -424,11 +427,15 @@ def generate_library_unix(package, host, flavor, meson_config, output_dir, libra
+                              stderr=subprocess.STDOUT,
+                              encoding="utf-8").stdout
+     mri_supported = "-M [<mri-script]" in ar_help
++    print(library_dirs)
++    print(library_names)
++    print(library_paths)
+ 
+     if mri_supported:
+         mri = ["create " + str(output_path)]
+         mri += [f"addlib {path}" for path in library_paths]
+         mri += ["save", "end"]
++        print(mri)
+         subprocess.run(ar + ["-M"],
+                        input="\n".join(mri),
+                        encoding="utf-8",
diff --git a/pkgs/development/libraries/frida/frida-gum/default.nix b/pkgs/development/libraries/frida/frida-gum/default.nix
index f28b106d2919..f53cbca8a5cd 100644
--- a/pkgs/development/libraries/frida/frida-gum/default.nix
+++ b/pkgs/development/libraries/frida/frida-gum/default.nix
@@ -1,4 +1,4 @@
-{ srcs, stdenv, fetchFromGitHub, meson, glib, pkg-config, capstone, lzma, libunwind, libelf, libdwarf, ninja, lib }:
+{ srcs, stdenv, fetchFromGitHub, meson, glib-static, pcre2-static, pkg-config, capstone, lzma, libunwind, libelf, libdwarf, ninja, lib }:
 stdenv.mkDerivation {
   pname = "frida-gum-unwrapped";
   version = srcs.version;
@@ -14,7 +14,8 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
-    glib
+    glib-static
+    pcre2-static
     capstone
     lzma
     libunwind
diff --git a/pkgs/development/libraries/frida/lib-wrapper.nix b/pkgs/development/libraries/frida/lib-wrapper.nix
index f634ff58f78d..bee767e2065c 100644
--- a/pkgs/development/libraries/frida/lib-wrapper.nix
+++ b/pkgs/development/libraries/frida/lib-wrapper.nix
@@ -10,12 +10,12 @@
 , fetchFromGitHub
 , runCommandCC
 , pkg-config
-, pcre2
+, pcre2-static
 , util-linuxMinimal
 , libselinux
 , libsepol
 , pcre
-, glib
+, glib-static
 }:
 { unwrapped, devkitName, selfDerivation }:
 # NOTE: this can change to a direct clone of the newly (2024-01-25, frida commit e53a678b) split out
@@ -28,7 +28,7 @@ let
   # We need to include the transitive dependencies of everything required by pkg-config. I have no
   # idea why these aren't appropriately propagated.
   transitiveDependencies = [
-    pcre2
+    pcre2-static
   ] ++ lib.optionals stdenv.isLinux [
     util-linuxMinimal
     libselinux
@@ -118,7 +118,7 @@ stdenv.mkDerivation {
 
   # Include all includes within the unwrapped distribution and the build inputs
   # of the unwrapped distribution (chiefly glib).
-  env.FRIDA_LIB_ROOTS = builtins.concatStringsSep " " [ unwrapped glib.out glib.dev capstone ];
+  env.FRIDA_LIB_ROOTS = builtins.concatStringsSep " " [ unwrapped glib-static.out glib-static.dev capstone ];
 
   meta = unwrapped.meta;
 }
diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
index f92db5b0e5d6..84a3b500eab8 100644
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -12,9 +12,10 @@
 # use util-linuxMinimal to avoid circular dependency (util-linux, systemd, glib)
 , util-linuxMinimal ? null
 , buildPackages
+, withDocs ? stdenv.hostPlatform == stdenv.buildPlatform && !stdenv.hostPlatform.isStatic
 
 # this is just for tests (not in the closure of any regular package)
-, coreutils, dbus, libxml2, tzdata
+, dbus, libxml2, tzdata
 , desktop-file-utils, shared-mime-info
 , darwin
 , makeHardcodeGsettingsPatch
@@ -44,8 +45,6 @@ let
     done
     ln -sr -t "''${!outputInclude}/include/" "''${!outputInclude}"/lib/*/include/* 2>/dev/null || true
   '';
-
-  buildDocs = stdenv.hostPlatform == stdenv.buildPlatform && !stdenv.hostPlatform.isStatic;
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -113,7 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
     util-linuxMinimal # for libmount
   ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
     AppKit Carbon Cocoa CoreFoundation CoreServices Foundation
-  ]) ++ lib.optionals buildDocs [
+  ]) ++ lib.optionals withDocs [
     # Note: this needs to be both in buildInputs and nativeBuildInputs. The
     # Meson gtkdoc module uses find_program to look it up (-> build dep), but
     # glib's own Meson configuration uses the host pkg-config to find its
@@ -137,7 +136,7 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
     libxslt
     docbook_xsl
-  ] ++ lib.optionals buildDocs [
+  ] ++ lib.optionals withDocs [
     gtk-doc
     docbook_xml_dtd_45
     libxml2
@@ -148,7 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
   mesonFlags = [
     # Avoid the need for gobject introspection binaries in PATH in cross-compiling case.
     # Instead we just copy them over from the native output.
-    "-Dgtk_doc=${lib.boolToString buildDocs}"
+    "-Dgtk_doc=${lib.boolToString withDocs}"
     "-Dnls=enabled"
     "-Ddevbindir=${placeholder "dev"}/bin"
   ] ++ lib.optionals (!stdenv.isDarwin) [
@@ -209,7 +208,7 @@ stdenv.mkDerivation (finalAttrs: {
     for i in $dev/bin/*; do
       moveToOutput "share/bash-completion/completions/''${i##*/}" "$dev"
     done
-  '' + lib.optionalString (!buildDocs) ''
+  '' + lib.optionalString (!withDocs) ''
     cp -r ${buildPackages.glib.devdoc} $devdoc
   '';
 
