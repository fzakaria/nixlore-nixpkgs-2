From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/41] run preInstall/postInstall hooks
Date: Mon, 20 Jun 2022 12:26:06 +0000
Message-ID: <178320.patch.3b6017fc6dfd@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/3b6017fc6dfdae5e63829bfe88ae6bc6d50d495e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index 775a967a0e13..2b7ff5283d6a 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -233,6 +233,7 @@ in stdenv.mkDerivation {
 
   # koreader does not have a separate `make install` target
   installPhase = ''
+    runHook preInstall
     mkdir -p $out
 
     mkdir -p $out/share/{applications,pixmaps,man/man1}
@@ -246,6 +247,7 @@ in stdenv.mkDerivation {
 
     mkdir -p $out/lib
     cp -rL koreader-emulator-$(${stdenv.cc}/bin/cc -dumpmachine)/koreader $out/lib/koreader
+    runHook postInstall
     '';
 
   meta = with lib; {
