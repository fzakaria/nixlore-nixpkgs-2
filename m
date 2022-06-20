From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/41] s/${stdenv.cc}/${stdenv.cc}/bin/cc/
Date: Mon, 20 Jun 2022 12:25:58 +0000
Message-ID: <178320.patch.ddbf0b075bd4@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/ddbf0b075bd4fb459a616faa65421dd8ff2f3a60
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index d1910aa0aae2..1a355f367b05 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -209,7 +209,7 @@ in stdenv.mkDerivation {
     patchShebangs $out/bin/koreader
 
     mkdir -p $out/lib
-    cp -rL koreader-emulator-$(${stdenv.cc} -dumpmachine)/koreader $out/lib/koreader
+    cp -rL koreader-emulator-$(${stdenv.cc}/bin/cc -dumpmachine)/koreader $out/lib/koreader
 
     '' + fonts.installPhase;
 
