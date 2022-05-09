From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] mathematica: check matching by version components
Date: Mon, 09 May 2022 06:42:02 +0000
Message-ID: <172136.patch.7b791922e89d@nixpkgs.nixlore.dev>
In-Reply-To: <172136@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136/commits/7b791922e89d363194bf54c901f90ee5b0362b60
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/mathematica/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
index 156ac34dcce7..9864df9f4e4b 100644
--- a/pkgs/applications/science/math/mathematica/default.nix
+++ b/pkgs/applications/science/math/mathematica/default.nix
@@ -31,8 +31,11 @@ let versions = callPackage ./versions.nix { };
       in lib.compareLists lib.compare (f v1) (f v2) > 0;
 
     isMatching = v1: v2:
-      let n = lib.min (builtins.stringLength v1) (builtins.stringLength v2);
-      in builtins.substring 0 n v1 == builtins.substring 0 n v2;
+      let as      = lib.splitVersion v1;
+          bs      = lib.splitVersion v2;
+          n       = lib.min (lib.length as) (lib.length bs);
+          sublist = l: lib.sublist 0 n l;
+      in lib.compareLists lib.compare (sublist as) (sublist bs) == 0;
 
 in
 
