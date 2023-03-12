From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] pjsip: enable darwin support
Date: Sun, 12 Mar 2023 19:41:28 +0000
Message-ID: <220884.patch.9a46f516e393@nixpkgs.nixlore.dev>
In-Reply-To: <220884@nixpkgs.nixlore.dev>
References: <220884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220884/commits/9a46f516e393293640d98b4005246baddb3ee146
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the libraries in this package use relative paths for its dylib
references. This is solved by using fixDarwinDylibNames. With this
change the libraries and binaries are working fine on aarch64-darwin as
well as x86_64-darwin.
---
 pkgs/applications/networking/pjsip/default.nix | 18 ++++++++++++++----
 pkgs/top-level/all-packages.nix                |  2 +-
 2 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/pjsip/default.nix b/pkgs/applications/networking/pjsip/default.nix
index 33747e2d669b..4fc06d7819ba 100644
--- a/pkgs/applications/networking/pjsip/default.nix
+++ b/pkgs/applications/networking/pjsip/default.nix
@@ -6,7 +6,10 @@
 , libsamplerate
 , swig
 , alsa-lib
+, fixDarwinDylibNames
 , AppKit
+, CoreFoundation
+, Security
 , python3
 , pythonSupport ? true
 }:
@@ -37,11 +40,14 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs =
-    lib.optionals pythonSupport [ swig python3 ];
+    lib.optionals pythonSupport [ swig python3 ]
+    # Some of the .dylib files contain relative references. fixDarwinDylibNames
+    # fixes these.
+    ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
 
   buildInputs = [ openssl libsamplerate ]
     ++ lib.optional stdenv.isLinux alsa-lib
-    ++ lib.optional stdenv.isDarwin AppKit;
+    ++ lib.optionals stdenv.isDarwin [ AppKit CoreFoundation Security ];
 
   preConfigure = ''
     export LD=$CC
@@ -54,7 +60,10 @@ stdenv.mkDerivation rec {
   outputs = [ "out" ]
     ++ lib.optional pythonSupport "py";
 
-  configureFlags = [ "--enable-shared" ];
+  configureFlags = [ "--enable-shared" ]
+    # darwin-ssl is a deprecated SSL library that requires
+    # a more recent version of Apple SDK 10 which is not in nixpkgs.
+    ++ lib.optional stdenv.isDarwin "--disable-darwin-ssl";
 
   postInstall = ''
     mkdir -p $out/bin
@@ -65,13 +74,14 @@ stdenv.mkDerivation rec {
     (cd pjsip-apps/src/swig/python && \
       python setup.py install --prefix=$py
     )
+  '' + lib.optionalString (stdenv.isDarwin && pythonSupport) ''
+    install_name_tool -change libpjsua2.dylib.2 $out/lib/libpjsua2.dylib.2 $py/${python3.sitePackages}/*.so
   '';
 
   # We need the libgcc_s.so.1 loadable (for pthread_cancel to work)
   dontPatchELF = true;
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "A multimedia communication library written in C, implementing standard based protocols such as SIP, SDP, RTP, STUN, TURN, and ICE";
     homepage = "https://pjsip.org/";
     license = licenses.gpl2Plus;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ee5053358d9b..98ee1f06f7f1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38517,7 +38517,7 @@ with pkgs;
   physlock = callPackage ../misc/screensavers/physlock { };
 
   pjsip = callPackage ../applications/networking/pjsip {
-    inherit (darwin.apple_sdk.frameworks) AppKit;
+    inherit (darwin.apple_sdk.frameworks) AppKit CoreFoundation Security;
   };
 
   pounce = callPackage ../servers/pounce { };
