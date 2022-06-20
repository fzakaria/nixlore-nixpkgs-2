From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/41] add -r to cp command in installPhase
Date: Mon, 20 Jun 2022 12:25:50 +0000
Message-ID: <178320.patch.517dd8fad630@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/517dd8fad630294f514dc912d5016cd2373dbc49
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index 80f2515e8c5e..7c24e8158287 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -195,7 +195,7 @@ in stdenv.mkDerivation {
   # koreader does not have a separate `make install` target
   installPhase = ''
     mkdir $out
-    cp -L koreader-emulator-*/koreader/* $out
+    cp -rL koreader-emulator-*/koreader/* $out
     '' + fonts.installPhase;
 
   meta = with lib; {
