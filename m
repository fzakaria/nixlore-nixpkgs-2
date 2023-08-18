From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texstudio: add qtwayland as dependency
Date: Fri, 18 Aug 2023 11:31:26 +0000
Message-ID: <249937.patch.da6cec5999de@nixpkgs.nixlore.dev>
In-Reply-To: <249937@nixpkgs.nixlore.dev>
References: <249937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249937/commits/da6cec5999de1b3a26b28aa904bda0b8f0081502
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/texstudio/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/texstudio/default.nix b/pkgs/applications/editors/texstudio/default.nix
index b9a386684f9e..310694118d8b 100644
--- a/pkgs/applications/editors/texstudio/default.nix
+++ b/pkgs/applications/editors/texstudio/default.nix
@@ -1,4 +1,5 @@
 { stdenv, lib, fetchFromGitHub, cmake, qtbase, qttools, qtsvg, qt5compat, quazip
+, qtwayland
 , hunspell
 , wrapQtAppsHook, poppler, zlib, pkg-config }:
 
@@ -27,6 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
     qttools
     quazip
     zlib
+  ] ++ lib.optionals stdenv.isLinux [
+    qtwayland
   ];
 
   meta = with lib; {
