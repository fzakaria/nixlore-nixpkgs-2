From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/41] use ${stdenv.cc} instead of $CC
Date: Mon, 20 Jun 2022 12:25:56 +0000
Message-ID: <178320.patch.ea071ac4fa28@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/ea071ac4fa28fa33e7664837e66bc2bfd704ae55
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index b9930f92c5a9..3acbc7ee1764 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -207,7 +207,7 @@ in stdenv.mkDerivation {
     patchShebangs $out/bin/koreader
 
     mkdir -p $out/lib
-    cp -rL koreader-emulator-$($(CC) -dumpmachine)/koreader $out/lib/koreader
+    cp -rL koreader-emulator-$(${stdenv.cc} -dumpmachine)/koreader $out/lib/koreader
 
     '' + fonts.installPhase;
 
