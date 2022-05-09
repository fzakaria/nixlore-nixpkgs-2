From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] mathematica: compare all components of versions
Date: Mon, 09 May 2022 06:41:56 +0000
Message-ID: <172136.patch.827d2cb434f7@nixpkgs.nixlore.dev>
In-Reply-To: <172136@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136/commits/827d2cb434f738f0e92b56417611c118020eafb0
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/mathematica/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
index 8496b1ce068e..73ff3633d1ed 100644
--- a/pkgs/applications/science/math/mathematica/default.nix
+++ b/pkgs/applications/science/math/mathematica/default.nix
@@ -27,9 +27,10 @@ let versions = callPackage ./versions.nix { };
                else ./generic.nix;
 
     compareVersions = v1: v2:
-      let a = lib.versions.major v1.version;
-          b = lib.versions.major v2.version;
-      in lib.toInt a > lib.toInt b;
+      let f  = v: map lib.toInt (lib.versions.splitVersion v.version);
+          as = f v1;
+          bs = f v2;
+      in as > bs;
 
     isMatching = v1: v2:
       let as = lib.versions.splitVersion v1;
