From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] python3Packages.poppler-qt5: add setuptools to nativeBuildInputs
Date: Sun, 31 Jul 2022 02:15:04 +0000
Message-ID: <184061.patch.7d80dcc18f53@nixpkgs.nixlore.dev>
In-Reply-To: <184061@nixpkgs.nixlore.dev>
References: <184061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184061/commits/7d80dcc18f53fe422ed57ad4465aafe6fde19912
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/poppler-qt5/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/poppler-qt5/default.nix b/pkgs/development/python-modules/poppler-qt5/default.nix
index a2dfaf8e4837..c2bbeab96daa 100644
--- a/pkgs/development/python-modules/poppler-qt5/default.nix
+++ b/pkgs/development/python-modules/poppler-qt5/default.nix
@@ -9,6 +9,7 @@
 , pyqt-builder
 , poppler
 , pkg-config
+, setuptools
 , fetchpatch
 }:
 
@@ -32,7 +33,7 @@ buildPythonPackage rec {
   ];
 
   buildInputs = [ qtbase.dev poppler pyqt-builder ];
-  nativeBuildInputs = [ pkg-config qmake sip ];
+  nativeBuildInputs = [ pkg-config qmake sip setuptools ];
   propagatedBuildInputs = [ pyqt5.dev ];
 
   format = "pyproject";
