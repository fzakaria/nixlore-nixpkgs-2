From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.pydeck: use pyproject.toml
Date: Sun, 08 May 2022 11:58:13 +0000
Message-ID: <172055.patch.8ed3b0108d81@nixpkgs.nixlore.dev>
In-Reply-To: <172055@nixpkgs.nixlore.dev>
References: <172055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172055/commits/8ed3b0108d81fd7958899f5053d8c00b4f626278
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydeck/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pydeck/default.nix b/pkgs/development/python-modules/pydeck/default.nix
index 636a8487a12d..0073458c1c82 100644
--- a/pkgs/development/python-modules/pydeck/default.nix
+++ b/pkgs/development/python-modules/pydeck/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, fetchpatch
 , ipykernel
 , ipywidgets
 , pythonOlder
@@ -14,13 +15,17 @@
 buildPythonPackage rec {
   pname = "pydeck";
   version = "0.7.1";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
-  preBuild = ''
-    # unused
-    rm pyproject.toml
-  '';
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/visgl/deck.gl/commit/9e68f73b28aa3bf0f2a887a4d8ccd2dc35677039.patch";
+      sha256 = "sha256-YVVoVbVdY5nV+17OwYIs9AwKGyzgKZHi655f4BLcdMU=";
+      stripLen = 2;
+    })
+  ];
 
   src = fetchPypi {
     inherit pname version;
