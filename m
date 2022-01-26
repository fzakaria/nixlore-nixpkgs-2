From: "Dinko Pehar" <dinko.pehar@neuralegion.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_crystal:_1.2.2_=E2=86=92_1.3.2?=
Date: Wed, 26 Jan 2022 17:09:13 +0000
Message-ID: <156882.patch.a3fa626077d8@nixpkgs.nixlore.dev>
In-Reply-To: <156882@nixpkgs.nixlore.dev>
References: <156882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156882/commits/a3fa626077d8ce6e657f8fdfb65e4209e5a817e9
X-GitHub-Login: dinkopehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/default.nix | 8 +++++++-
 pkgs/top-level/all-packages.nix                | 1 +
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 330cf851ab1b..18bd1b1a8206 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -241,7 +241,13 @@ rec {
     binary = crystal_1_1;
   };
 
-  crystal = crystal_1_2;
+  crystal_1_3 = generic {
+    version = "1.3.2";
+    sha256 = "sha256-dX7WPrtVs4emGUP4Vixl4U20pKfZm2CEnSd/t/iKxxw=";
+    binary = crystal_1_2;
+  };
+
+  crystal = crystal_1_3;
 
   crystal2nix = callPackage ./crystal2nix.nix { };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 387c26cdbe96..f170040c56b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11775,6 +11775,7 @@ with pkgs;
     crystal_1_0
     crystal_1_1
     crystal_1_2
+    crystal_1_3
     crystal;
 
   crystal2nix = callPackage ../development/compilers/crystal2nix { };
