From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fonttools: avoid deprecation warnings from fontTools.misc.py23
Date: Mon, 20 Dec 2021 13:27:40 +0000
Message-ID: <151415.patch.d51619ba69f2@nixpkgs.nixlore.dev>
In-Reply-To: <151415@nixpkgs.nixlore.dev>
References: <151415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151415/commits/d51619ba69f2e9c68a2b96af4652e0952e97e4bf
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fonttools/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/fonttools/default.nix b/pkgs/development/python-modules/fonttools/default.nix
index ec3acfc775d0..8be7e0aaa912 100644
--- a/pkgs/development/python-modules/fonttools/default.nix
+++ b/pkgs/development/python-modules/fonttools/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, fetchpatch
 , pythonOlder
 , brotlipy
 , zopfli
@@ -29,6 +30,15 @@ buildPythonPackage rec {
     sha256 = "1zp9idjkn4bn1a4pn8x64vi8j1ijdsd4qvgf1f70dfwqvw6ak1i6";
   };
 
+  patches = [
+    # avoid deprecation warnings. patch already in 4.27.0
+    # https://github.com/fonttools/fonttools/pull/2400
+    (fetchpatch {
+      url = "https://github.com/fonttools/fonttools/commit/232b2ccbc4a4c9b043b23131a30ec93b821d7e39.patch";
+      sha256 = "sha256-B/EYCv7fYRyzZHhd0bOWEAZzJrOojRw6Vr/xvsC75S4=";
+    })
+  ];
+
   # all dependencies are optional, but
   # we run the checks with them
 
