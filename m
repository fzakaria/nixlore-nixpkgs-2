From: "Dacio Romero" <dacioromero@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] cleanup syndom
Date: Sun, 19 Feb 2023 01:54:43 +0000
Message-ID: <217060.patch.21d1f56f96fc@nixpkgs.nixlore.dev>
In-Reply-To: <217060@nixpkgs.nixlore.dev>
References: <217060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217060/commits/21d1f56f96fc941fb1b4a34cda4e4ea5a624da6a
X-GitHub-Login: dacioromero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/syndom/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/syndom/default.nix b/pkgs/development/python-modules/syndom/default.nix
index 2cfeb0b02610..4e4da1794ee8 100644
--- a/pkgs/development/python-modules/syndom/default.nix
+++ b/pkgs/development/python-modules/syndom/default.nix
@@ -1,10 +1,7 @@
 { lib
-, stdenv
-, fetchurl
 , fetchFromGitLab
 , buildPythonPackage
 , pkg-config
-, glib
 , meson
 , ninja
 , isPy3k
@@ -12,7 +9,6 @@
 , fmt
 , html-tidy
 , pybind11
-, python
 }:
 
 buildPythonPackage rec {
@@ -49,4 +45,10 @@ buildPythonPackage rec {
     html-tidy
     pybind11
   ];
+
+  meta = with lib; {
+    homepage = "https://gitlab.com/gabmus/syndication-domination";
+    description = "An RSS/Atom parser";
+    license = licenses.gpl3Plus;
+  };
 }
