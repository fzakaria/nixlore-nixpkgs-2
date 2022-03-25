From: "Connor Baker" <connorbaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] z3: remove 4.6.0 and 4.5.0
Date: Fri, 25 Mar 2022 02:59:38 +0000
Message-ID: <165730.patch.57961e1a5ea7@nixpkgs.nixlore.dev>
In-Reply-To: <165730@nixpkgs.nixlore.dev>
References: <165730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165730/commits/57961e1a5ea73c5bd03b28a131e9bb880cb03d1d
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/science/logic/z3/default.nix | 24 -------------------
 pkgs/top-level/all-packages.nix               |  4 +---
 2 files changed, 1 insertion(+), 27 deletions(-)

diff --git a/pkgs/applications/science/logic/z3/default.nix b/pkgs/applications/science/logic/z3/default.nix
index ceb7244d6a9d..6d1215334104 100644
--- a/pkgs/applications/science/logic/z3/default.nix
+++ b/pkgs/applications/science/logic/z3/default.nix
@@ -93,28 +93,4 @@ in
     version = "4.7.1";
     sha256 = "1s850r6qifwl83zzgvrb5l0jigvmymzpv18ph71hg2bcpk7kjw3d";
   };
-  z3_4_6 = common {
-    version = "4.6.0";
-    sha256 = "1cgwlmjdbf4rsv2rriqi2sdpz9qxihxrcpm6a4s37ijy437xg78l";
-    patches = [
-      # This patch is necessary for newer versions of gcc: https://github.com/Z3Prover/z3/pull/1612
-      (fetchpatch {
-        url = "https://github.com/Z3Prover/z3/commit/2d5dd802386d78117d5ed9ddcbf8bc22ab3cb461.patch";
-        sha256 = "BZDaI9qwh0W4m0U9jZS3FdIZ8fQlqgHq3gixxD/4hDI=";
-        name = "4.6.0.patch";
-      })
-    ];
-  };
-  z3_4_5 = common {
-    version = "4.5.0";
-    sha256 = "0ssp190ksak93hiz61z90x6hy9hcw1ywp8b2dzmbhn6fbd4bnxzp";
-    patches = [
-      # This patch is necessary for newer versions of clang: https://github.com/Z3Prover/z3/issues/1016
-      (fetchpatch {
-        url = "https://github.com/Z3Prover/z3/commit/f03f471f025adaed6f82d73b7e19fc8693bbec4f.patch";
-        sha256 = "+cQoACB5f/ubgrC1ITWYueP1aksh+81aYaGuKUDwA2s=";
-        name = "4.5.0.patch";
-      })
-    ];
-  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index de9b6a22914c..2d0992ee9da8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32787,9 +32787,7 @@ with pkgs;
 
   inherit (callPackages ../applications/science/logic/z3 { python = python2; })
     z3_4_8
-    z3_4_7
-    z3_4_6
-    z3_4_5;
+    z3_4_7;
   z3 = z3_4_8;
   z3_4_4_0 = callPackage ../applications/science/logic/z3/4.4.0.nix {
     python = python2;
