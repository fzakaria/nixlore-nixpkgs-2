From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] python3Packages.opensfm: fetch patches from PRs
Date: Fri, 31 Dec 2021 15:49:37 +0000
Message-ID: <152957.patch.5be8b36a81cd@nixpkgs.nixlore.dev>
In-Reply-To: <152957@nixpkgs.nixlore.dev>
References: <152957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152957/commits/5be8b36a81cd4e1656f024aeaced0629a2626a8e
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/opensfm/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
index 7d801509222a..fc8a793a8d81 100644
--- a/pkgs/development/python-modules/opensfm/default.nix
+++ b/pkgs/development/python-modules/opensfm/default.nix
@@ -1,4 +1,5 @@
 { lib
+, fetchurl
 , buildPythonPackage
 , fetchFromGitHub
 , cmake
@@ -33,7 +34,12 @@
 , fpdf
 }:
 
-buildPythonPackage rec {
+let
+  pendingPRs.fixReports = fetchurl {
+    url = "https://github.com/mapillary/OpenSfM/commit/7c4477c6416417a935dd8cfb59e6e7e60cc2ba37.patch";
+    sha256 = "sha256-i6p/K2vIKouY8Fmp9iKdc7Xk2u7o51PQT5fhnKzqmhs=";
+  };
+in buildPythonPackage rec {
   pname = "OpenSfM";
   version = "0.5.2";
   src = fetchFromGitHub {
@@ -83,7 +89,7 @@ buildPythonPackage rec {
   patches = [
     ./fix-cmake.patch
     ./fix-scripts.patch
-    ./fix-report-generation.patch
+    (toString pendingPRs.fixReports)
   ];
   postPatch = ''
     # Use upstream means of discovery instead
