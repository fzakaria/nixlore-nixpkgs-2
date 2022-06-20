From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/41] apply patchShebangs
Date: Mon, 20 Jun 2022 12:25:55 +0000
Message-ID: <178320.patch.8665a7de876f@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/8665a7de876f2d14f152d9eb641a6e3f8ddcbe58
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index 045dcccd6788..b9930f92c5a9 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -204,6 +204,7 @@ in stdenv.mkDerivation {
 
     mkdir -p $out/bin
     cp platform/debian/koreader.sh $out/bin/koreader
+    patchShebangs $out/bin/koreader
 
     mkdir -p $out/lib
     cp -rL koreader-emulator-$($(CC) -dumpmachine)/koreader $out/lib/koreader
