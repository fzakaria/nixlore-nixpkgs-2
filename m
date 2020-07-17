From: "rht" <rhtbot@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] julia: Remove version 1.1
Date: Fri, 17 Jul 2020 06:55:34 +0000
Message-ID: <93333.patch.a487f1a74485@nixpkgs.nixlore.dev>
In-Reply-To: <93333@nixpkgs.nixlore.dev>
References: <93333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93333/commits/a487f1a744852f06e540fe24700490553eb3c853
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/1.1.nix | 9 ---------
 pkgs/top-level/all-packages.nix          | 5 -----
 2 files changed, 14 deletions(-)
 delete mode 100644 pkgs/development/compilers/julia/1.1.nix

diff --git a/pkgs/development/compilers/julia/1.1.nix b/pkgs/development/compilers/julia/1.1.nix
deleted file mode 100644
index 5be34b4c4b4c..000000000000
--- a/pkgs/development/compilers/julia/1.1.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-import ./shared.nix {
-  majorVersion = "1";
-  minorVersion = "1";
-  maintenanceVersion = "1";
-  src_sha256 = "1yqjd0n42xf9hzxpvc9vysyjj98p42by216jkdqakdy7dkjcmnhq";
-
-  libuvVersion = "2348256acf5759a544e5ca7935f638d2bc091d60";
-  libuvSha256 = "1363f4vqayfcv5zqg07qmzjff56yhad74k16c22ian45lram8mv8";
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 66c1fab3ffdf..9796c6efef0c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9282,11 +9282,6 @@ in
     inherit (darwin.apple_sdk.frameworks) CoreServices ApplicationServices;
   };
 
-  julia_11 = callPackage ../development/compilers/julia/1.1.nix {
-    gmp = gmp6;
-    inherit (darwin.apple_sdk.frameworks) CoreServices ApplicationServices;
-  };
-
   julia_13 = callPackage ../development/compilers/julia/1.3.nix {
     gmp = gmp6;
     inherit (darwin.apple_sdk.frameworks) CoreServices ApplicationServices;
