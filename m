From: "rht" <rhtbot@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] julia: Remove version 0.7
Date: Fri, 17 Jul 2020 06:55:33 +0000
Message-ID: <93333.patch.0a74834acf30@nixpkgs.nixlore.dev>
In-Reply-To: <93333@nixpkgs.nixlore.dev>
References: <93333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93333/commits/0a74834acf308fd4cb80c941c4b5cd3f46148bdd
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/0.7.nix | 9 ---------
 pkgs/top-level/all-packages.nix          | 5 -----
 2 files changed, 14 deletions(-)
 delete mode 100644 pkgs/development/compilers/julia/0.7.nix

diff --git a/pkgs/development/compilers/julia/0.7.nix b/pkgs/development/compilers/julia/0.7.nix
deleted file mode 100644
index e0992d800033..000000000000
--- a/pkgs/development/compilers/julia/0.7.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-import ./shared.nix {
-  majorVersion = "0";
-  minorVersion = "7";
-  maintenanceVersion = "0";
-  src_sha256 = "1j57569qm2ii8ddzsp08hds2navpk7acdz83kh27dvk44axhwj6f";
-
-  libuvVersion = "ed3700c849289ed01fe04273a7bf865340b2bd7e";
-  libuvSha256 = "137w666zsjw1p0ma3lf94d75hr1q45sgkfmbizkyji2qm57cnxjs";
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b91dfd45534..66c1fab3ffdf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9277,11 +9277,6 @@ in
 
   javacard-devkit = pkgsi686Linux.callPackage ../development/compilers/javacard-devkit { };
 
-  julia_07 = callPackage ../development/compilers/julia/0.7.nix {
-    gmp = gmp6;
-    inherit (darwin.apple_sdk.frameworks) CoreServices ApplicationServices;
-  };
-
   julia_10 = callPackage ../development/compilers/julia/1.0.nix {
     gmp = gmp6;
     inherit (darwin.apple_sdk.frameworks) CoreServices ApplicationServices;
