From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] qt5.qtimageformats: unvendor libwebp
Date: Tue, 26 Sep 2023 21:33:41 +0000
Message-ID: <257507.patch.ae92db04ea23@nixpkgs.nixlore.dev>
In-Reply-To: <257507@nixpkgs.nixlore.dev>
References: <257507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257507/commits/ae92db04ea231eeae2f3fea6cb77a85eeacd0696
X-GitHub-Login: ymstnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was most likely affected by CVE-2023-4863.

This is a minimalist version of 72e396285b47b00 (from nixpkgs master),
as I don't think we need to add extra functionality/formats on stable.
---
 pkgs/development/libraries/qt-5/modules/qtimageformats.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtimageformats.nix b/pkgs/development/libraries/qt-5/modules/qtimageformats.nix
index 52fa4d4ba8ff..f03da6e0d4c9 100644
--- a/pkgs/development/libraries/qt-5/modules/qtimageformats.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtimageformats.nix
@@ -1,7 +1,7 @@
-{ qtModule, qtbase, libtiff }:
+{ qtModule, qtbase, libtiff, libwebp }:
 
 qtModule {
   pname = "qtimageformats";
   qtInputs = [ qtbase ];
-  propagatedBuildInputs = [ libtiff ];
+  propagatedBuildInputs = [ libtiff libwebp ];
 }
