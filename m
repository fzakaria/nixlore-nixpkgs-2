From: =?utf-8?q?Martin_Povi=C5=A1er?= <povik@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.libiio: fix build
Date: Thu, 17 Sep 2020 07:20:45 +0000
Message-ID: <98149.patch.ce0a59cb9fee@nixpkgs.nixlore.dev>
In-Reply-To: <98149@nixpkgs.nixlore.dev>
References: <98149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98149/commits/ce0a59cb9fee380765455d7ef6802e6e0a28514e
X-GitHub-Login: povik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add missing setuptools dependency.
---
 pkgs/development/libraries/libiio/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libiio/default.nix b/pkgs/development/libraries/libiio/default.nix
index c4136428035c..3c3ccf27884f 100644
--- a/pkgs/development/libraries/libiio/default.nix
+++ b/pkgs/development/libraries/libiio/default.nix
@@ -7,6 +7,7 @@
 , python
 , libusb1
 , runtimeShell
+, lib
 }:
 
 stdenv.mkDerivation rec {
@@ -32,7 +33,7 @@ stdenv.mkDerivation rec {
     python
     libxml2
     libusb1
-  ];
+  ] ++ lib.optional python.isPy3k python.pkgs.setuptools;
 
   cmakeFlags = [
     "-DUDEV_RULES_INSTALL_DIR=${placeholder "out"}/lib/udev/rules.d"
