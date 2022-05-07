From: "Karim Elatov" <elatov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fwbuilder: add wayland support
Date: Sat, 07 May 2022 18:57:37 +0000
Message-ID: <171991.patch.470c724f83fa@nixpkgs.nixlore.dev>
In-Reply-To: <171991@nixpkgs.nixlore.dev>
References: <171991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171991/commits/470c724f83fa850a1588b89926df86d6f4a0b10f
X-GitHub-Login: elatov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/fwbuilder/default.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/fwbuilder/default.nix b/pkgs/tools/security/fwbuilder/default.nix
index 398e552ffe42..15b67932c55e 100644
--- a/pkgs/tools/security/fwbuilder/default.nix
+++ b/pkgs/tools/security/fwbuilder/default.nix
@@ -1,4 +1,13 @@
-{ stdenv, lib, fetchFromGitHub, cmake, qtbase, wrapQtAppsHook }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, qtbase
+, wrapQtAppsHook
+, wayland
+, wayland-protocols
+, qtwayland
+}:
 
 stdenv.mkDerivation rec {
   pname = "fwbuilder";
@@ -16,6 +25,12 @@ stdenv.mkDerivation rec {
     wrapQtAppsHook
   ];
 
+  buildInputs = [
+    wayland
+    wayland-protocols
+    qtwayland
+  ];
+
   NIX_CFLAGS_COMPILE = [
     "-Wno-error=misleading-indentation"
   ];
