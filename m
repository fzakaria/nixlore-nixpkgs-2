From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v8_8_x: restrict compiler version check to GCC
Date: Sun, 12 Feb 2023 17:45:02 +0000
Message-ID: <216030.patch.be6e9182a92e@nixpkgs.nixlore.dev>
In-Reply-To: <216030@nixpkgs.nixlore.dev>
References: <216030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216030/commits/be6e9182a92e3235694669ea93a43d42d37d6cef
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: 519f9b3d298 ("v8_8_x: mark broken with GCC 12")
(cherry picked from commit a302856aaac3023c2be10ea4632b90cf146ad9ee)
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
