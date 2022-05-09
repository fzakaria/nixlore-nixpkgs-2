From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] mathematica: simplify the helper functions further
Date: Mon, 09 May 2022 06:42:00 +0000
Message-ID: <172136.patch.451bb68a1021@nixpkgs.nixlore.dev>
In-Reply-To: <172136@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136/commits/451bb68a10219380785723170ae32f475d783507
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/mathematica/default.nix             | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
index 70539a990b40..3643d3b0cf94 100644
--- a/pkgs/applications/science/math/mathematica/default.nix
+++ b/pkgs/applications/science/math/mathematica/default.nix
@@ -27,16 +27,12 @@ let versions = callPackage ./versions.nix { };
                else ./generic.nix;
 
     compareVersions = v1: v2:
-      let f  = v: map lib.toInt (lib.versions.splitVersion v.version);
-          as = f v1;
-          bs = f v2;
-      in as > bs;
+      let f = v: map lib.toInt (lib.versions.splitVersion v.version);
+      in f v1 > f v2;
 
     isMatching = v1: v2:
-      let as = lib.versions.splitVersion v1;
-          bs = lib.versions.splitVersion v2;
-          n  = lib.min (lib.length as) (lib.length bs);
-      in lib.take n as == lib.take n bs;
+      let n = lib.min (builtins.stringLength v1) (builtins.stringLength v2);
+      in builtins.substring 0 n v1 == builtins.substring 0 n v2;
 
 in
 
