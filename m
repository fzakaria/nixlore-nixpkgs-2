From: "Nicholas von Klitzing" <nicholas.v.klitzing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] Added myself as a maintainer
Date: Mon, 30 Nov 2020 21:28:54 +0000
Message-ID: <105496.patch.237d092fb8ec@nixpkgs.nixlore.dev>
In-Reply-To: <105496@nixpkgs.nixlore.dev>
References: <105496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105496/commits/237d092fb8eca212db065e9b160a85223332677d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../applications/misc/etesync-dav/default.nix |  2 +-
 .../python-modules/etebase/default.nix        | 32 +++++++++----------
 3 files changed, 23 insertions(+), 17 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9ac1350ad4b6..13c6bcd96ab8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -64,6 +64,12 @@
     githubId = 791309;
     name = "Jan Hrnko";
   };
+  _3699n = {
+    email = "nicholas@nvk.pm";
+    github = "3699n";
+    githubId = 7414843;
+    name = "Nicholas von Klitzing";
+  };
   a1russell = {
     email = "adamlr6+pub@gmail.com";
     github = "a1russell";
diff --git a/pkgs/applications/misc/etesync-dav/default.nix b/pkgs/applications/misc/etesync-dav/default.nix
index 01c24f5cfa34..14491a84b2cb 100644
--- a/pkgs/applications/misc/etesync-dav/default.nix
+++ b/pkgs/applications/misc/etesync-dav/default.nix
@@ -23,7 +23,7 @@ python3Packages.buildPythonApplication rec {
 
   doCheck = false;
   doInstallCheck = false;
-  
+
   meta = with lib; {
     homepage = "https://www.etesync.com/";
     description = "Secure, end-to-end encrypted, and privacy respecting sync for contacts, calendars and tasks";
diff --git a/pkgs/development/python-modules/etebase/default.nix b/pkgs/development/python-modules/etebase/default.nix
index a73b4a379d68..617697f60f3f 100644
--- a/pkgs/development/python-modules/etebase/default.nix
+++ b/pkgs/development/python-modules/etebase/default.nix
@@ -1,15 +1,15 @@
-{ lib,
-  wheel,
-  rustPlatform,
-  pipInstallHook,
-  setuptools-rust,
-  python,
-  msgpack,
-  requests,
-  openssl,
-  perl,
-  rustfmt,
-  fetchFromGitHub
+{ lib
+, wheel
+, rustPlatform
+, pipInstallHook
+, setuptools-rust
+, python
+, msgpack
+, requests
+, openssl
+, perl
+, rustfmt
+, fetchFromGitHub
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage rec {
     fetchSubmodules = true;
   };
 
-    
+
   cargoSha256 = "0w8ypl6kj1mf6ahbdiwbd4jw6ldxdaig47zwk91jjsww5lbyx4lf";
 
   nativeBuildInputs = [
@@ -43,7 +43,7 @@ rustPlatform.buildRustPackage rec {
 
   doCheck = false;
   doInstallCheck = true;
-  
+
   buildPhase = ''
     ${python.interpreter} setup.py bdist_wheel
   '';
@@ -56,7 +56,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://www.etebase.com/";
     description = "A Python client library for Etebase";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ 3699n ];
+    maintainers = with maintainers; [ _3699n ];
   };
-  
+
 }
