From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v8_8_x: restrict compiler version check to GCC
Date: Sun, 12 Feb 2023 14:38:02 +0000
Message-ID: <215999.patch.a302856aaac3@nixpkgs.nixlore.dev>
In-Reply-To: <215999@nixpkgs.nixlore.dev>
References: <215999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215999/commits/a302856aaac3023c2be10ea4632b90cf146ad9ee
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: 519f9b3d298 ("v8_8_x: mark broken with GCC 12")
---
 pkgs/development/libraries/v8/8_x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/v8/8_x.nix b/pkgs/development/libraries/v8/8_x.nix
index b467bd83e2d4..d55d87f32164 100644
--- a/pkgs/development/libraries/v8/8_x.nix
+++ b/pkgs/development/libraries/v8/8_x.nix
@@ -167,6 +167,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ cstrahan proglodyte matthewbauer ];
     platforms = platforms.unix;
     license = licenses.bsd3;
-    broken = lib.versionAtLeast stdenv.cc.version "12";
+    broken = stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "12";
   };
 }
