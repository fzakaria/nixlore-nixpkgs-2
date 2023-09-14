From: "[object Object]" <objekt-Objekt@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: add more dependencies to qt5-imageformats
Date: Thu, 14 Sep 2023 00:35:20 +0000
Message-ID: <255044.patch.cd6ced7bc800@nixpkgs.nixlore.dev>
In-Reply-To: <255044@nixpkgs.nixlore.dev>
References: <255044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255044/commits/cd6ced7bc8001100e5e0eb5721c6a8d4036d8bbe
X-GitHub-Login: obj-obj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-5/modules/qtimageformats.nix          | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtimageformats.nix b/pkgs/development/libraries/qt-5/modules/qtimageformats.nix
index 52fa4d4ba8ff..402f2ce06629 100644
--- a/pkgs/development/libraries/qt-5/modules/qtimageformats.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtimageformats.nix
@@ -1,7 +1,13 @@
-{ qtModule, qtbase, libtiff }:
+{ qtModule
+, qtbase
+, libwebp
+, jasper
+, libmng
+, libtiff
+}:
 
 qtModule {
   pname = "qtimageformats";
   qtInputs = [ qtbase ];
-  propagatedBuildInputs = [ libtiff ];
+  propagatedBuildInputs = [ libwebp jasper libmng libtiff ];
 }
