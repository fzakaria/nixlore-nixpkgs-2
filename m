From: "Robert T. McGibbon" <rmcgibbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.sfepy: fix build for python3.10
Date: Sun, 09 Jan 2022 22:43:11 +0000
Message-ID: <154197.patch.7d70b5c06452@nixpkgs.nixlore.dev>
In-Reply-To: <154197@nixpkgs.nixlore.dev>
References: <154197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154197/commits/7d70b5c06452b5f47283277412be7f600c7fcb14
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sfepy/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/sfepy/default.nix b/pkgs/development/python-modules/sfepy/default.nix
index 3d895f4a3f36..85d62aa67dfb 100644
--- a/pkgs/development/python-modules/sfepy/default.nix
+++ b/pkgs/development/python-modules/sfepy/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, fetchpatch
 , numpy
 , scipy
 , matplotlib
@@ -28,6 +29,14 @@ buildPythonPackage rec {
     sha256 = "sha256-+wvFcME02la5JwzD5bvPgBBlkQKF5LWz5MC3+0s5jSs=";
   };
 
+  patches = [
+    # Fix for python3.10
+    (fetchpatch {
+      url = "https://github.com/sfepy/sfepy/commit/d8b595edbc234d5e3b9afee167bc755b3f9c9a57.patch";
+      sha256 = "sha256-NyJy+ddOpQnvA26ifJpZMBEB+yBy1HaGNTiGTsVmNbA=";
+    })
+  ];
+
   propagatedBuildInputs = [
     numpy
     cython
