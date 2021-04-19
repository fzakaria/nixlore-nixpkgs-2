From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] jetbrains.clion: use libdbusmenu instead of alias
Date: Mon, 19 Apr 2021 21:43:40 +0000
Message-ID: <119905.patch.a7a29f5ba01d@nixpkgs.nixlore.dev>
In-Reply-To: <119905@nixpkgs.nixlore.dev>
References: <119905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119905/commits/a7a29f5ba01da512b1326efa86031c6370e3f073
X-GitHub-Login: pmenke-de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index a37028f3d45f..63482762e7e8 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -3,7 +3,7 @@
 , dotnet-sdk_3
 , autoPatchelfHook
 , glib
-, libdbusmenu-glib
+, libdbusmenu
 , vmopts ? null
 }:
 
@@ -34,7 +34,7 @@ let
       buildInputs = (attrs.buildInputs or []) ++ optional (stdenv.isLinux) [
         python3
         stdenv.cc.cc
-        libdbusmenu-glib
+        libdbusmenu
       ];
       dontAutoPatchelf = true;
       postFixup = (attrs.postFixup or "") + optionalString (stdenv.isLinux) ''
