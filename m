From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/41] patch the elves
Date: Mon, 20 Jun 2022 12:26:09 +0000
Message-ID: <178320.patch.1d8610dabba1@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/1d8610dabba19d543c09ebdecb3a2ec15345f487
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index 9154f89acf6f..60ca4430ec78 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -22,6 +22,7 @@
 , gtk3-x11
 , sdcv
 , SDL2
+, patchelf
 }:
 let
 
@@ -242,6 +243,7 @@ in stdenv.mkDerivation {
 
     mkdir -p $out/lib
     cp -rL koreader-emulator-$(${stdenv.cc}/bin/cc -dumpmachine)/koreader $out/lib/koreader
+    ${patchelf}/bin/patchelf --shrink-rpath $out/lib/koreader/libs/*.so*
     runHook postInstall
     '';
 
