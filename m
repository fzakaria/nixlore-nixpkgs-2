From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-glib: init at 8.0.0
Date: Wed, 20 Jul 2022 20:19:35 +0000
Message-ID: <182148.c1190716517@nixpkgs.nixlore.dev>
In-Reply-To: <182148@nixpkgs.nixlore.dev>
References: <182148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182148#issuecomment-1190716517
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be used to enable tests
```diff
diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
index 64fc6a165c4..93ac8912438 100644
--- a/pkgs/development/libraries/arrow-cpp/default.nix
+++ b/pkgs/development/libraries/arrow-cpp/default.nix
@@ -2,6 +2,7 @@
 , lib
 , fetchurl
 , fetchFromGitHub
+, fetchpatch
 , fixDarwinDylibNames
 , abseil-cpp
 , autoconf
@@ -110,6 +111,14 @@ stdenv.mkDerivation rec {
   patches = [
     # patch to fix python-test
     ./darwin.patch
+
+    # fix some breakage caused by multiple-outputs cmake options
+    (fetchpatch {
+      url = "https://github.com/apache/arrow/commit/a242eb17362c0352fc3291213542c48abfe18669.diff";
+      hash = "sha256-y2YBHNaWtMy/LJXT83uJjekKvckABAibYbxJuRYjlrA=";
+      stripLen = 2;
+      extraPrefix = "";
+    })
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/development/libraries/arrow-glib/default.nix b/pkgs/development/libraries/arrow-glib/default.nix
index 9c396f89d11..84c15d43c26 100644
--- a/pkgs/development/libraries/arrow-glib/default.nix
+++ b/pkgs/development/libraries/arrow-glib/default.nix
@@ -7,6 +7,8 @@
 , meson
 , ninja
 , pkg-config
+, ruby
+, rubyPackages
 }:
 
 stdenv.mkDerivation rec {
@@ -26,6 +28,18 @@ stdenv.mkDerivation rec {
     gobject-introspection
   ];

+  doInstallCheck = true;
+  dontUseNinjaCheck = true;
+  installCheckPhase = "ninjaCheckPhase";
+  installCheckInputs = [
+    ruby
+    rubyPackages.gobject-introspection
+  ];
+
   meta = with lib; {
     inherit (arrow-cpp.meta) license platforms;
     description = "GLib bindings for Apache Arrow";

````
