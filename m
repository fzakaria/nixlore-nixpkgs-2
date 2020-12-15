From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-index: Wrap an unwrapped derivation
Date: Tue, 15 Dec 2020 11:15:18 +0000
Message-ID: <106959.patch.4a87b3180962@nixpkgs.nixlore.dev>
In-Reply-To: <106959@nixpkgs.nixlore.dev>
References: <106959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106959/commits/4a87b31809625077317eb34e7f0923100099cfe2
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Essentially allow overriding the `nix` package used in the wrapping,
without rebuilding the rust package.
---
 .../package-management/nix-index/default.nix  | 13 ++--
 .../package-management/nix-index/wrapper.nix  | 72 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 81 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/tools/package-management/nix-index/wrapper.nix

diff --git a/pkgs/tools/package-management/nix-index/default.nix b/pkgs/tools/package-management/nix-index/default.nix
index 37a638c5670d..07c20d51d7eb 100644
--- a/pkgs/tools/package-management/nix-index/default.nix
+++ b/pkgs/tools/package-management/nix-index/default.nix
@@ -1,5 +1,10 @@
-{ stdenv, rustPlatform, fetchFromGitHub, pkgconfig, makeWrapper, openssl, curl
-, nix, Security
+{ stdenv
+, rustPlatform
+, fetchFromGitHub
+, pkgconfig
+, openssl
+, curl
+, Security
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -15,7 +20,7 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "0apdr9z18p6m4lfjv8k9zv2mqc7vssd2d536zfv1pns0pdqsfw50";
 
-  nativeBuildInputs = [ pkgconfig makeWrapper ];
+  nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ openssl curl ]
     ++ stdenv.lib.optional stdenv.isDarwin Security;
 
@@ -26,8 +31,6 @@ rustPlatform.buildRustPackage rec {
     cp ./command-not-found.sh $out/etc/profile.d/command-not-found.sh
     substituteInPlace $out/etc/profile.d/command-not-found.sh \
       --replace "@out@" "$out"
-    wrapProgram $out/bin/nix-index \
-      --prefix PATH : "${stdenv.lib.makeBinPath [ nix ]}"
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/tools/package-management/nix-index/wrapper.nix b/pkgs/tools/package-management/nix-index/wrapper.nix
new file mode 100644
index 000000000000..68fa5391cae7
--- /dev/null
+++ b/pkgs/tools/package-management/nix-index/wrapper.nix
@@ -0,0 +1,72 @@
+{ lib
+, darwin
+, callPackage
+# For the wrapper
+, symlinkJoin
+, makeWrapper
+, nix
+}:
+
+/*
+To override the `nix` used here, use the overlay:
+
+```
+self: super: {
+  nixUnstable-index = super.nix-index.override {
+    nix = super.nixUnstable;
+  };
+}
+```
+
+If you wish to override the unwrapped derivation, use:
+
+```
+self: super: {
+  nix-index-with-unwrapped-modified = super.nix-index.wrapper
+    (super.nix-index.unwrapped.override { curl = curl.override { ... }; })
+  ;
+}
+```
+
+Or if you need overrideAttrs then use:
+
+```
+self: super: {
+  nix-index-with-unwrapped-modified = super.nix-index.wrapper
+    (super.nix-index.unwrapped.overrideAttrs(oldAttrs: { 
+      src = super.fetchFromGitHub {
+        ...
+      };
+      version = ...;
+      patches = [
+       ...
+      ];
+    }))
+  ;
+}
+```
+
+*/
+
+let
+  unwrapped = callPackage ./default.nix {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
+  # A function that wraps the unwrapped derivation, and gets an optional
+  # argument "self" which exposes the function itself to others.
+  wrapper = unwrapped: {self ? null}: symlinkJoin {
+    paths = [ unwrapped ];
+    name = "${unwrapped.pname}-${unwrapped.version}";
+    inherit (unwrapped) meta;
+    buildInputs = [ makeWrapper ];
+    passthru = {
+      inherit unwrapped;
+      wrapper = self;
+    };
+
+    postBuild = ''
+      wrapProgram $out/bin/nix-index \
+        --prefix PATH : "${lib.makeBinPath [ nix ]}"
+    '';
+  };
+in wrapper unwrapped {self = wrapper;}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d861c494696..cc7b26408a8b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27979,9 +27979,7 @@ in
   nix-info = callPackage ../tools/nix/info { };
   nix-info-tested = nix-info.override { doCheck = true; };
 
-  nix-index = callPackage ../tools/package-management/nix-index {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
+  nix-index = callPackage ../tools/package-management/nix-index/wrapper.nix { };
 
   nix-linter = haskell.lib.justStaticExecutables (haskellPackages.callPackage ../development/tools/analysis/nix-linter { });
 
