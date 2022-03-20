From: "asrar" <aszenz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add pkg to all pkgs + revert default
Date: Sun, 20 Mar 2022 09:19:27 +0000
Message-ID: <164950.patch.6083952222b3@nixpkgs.nixlore.dev>
In-Reply-To: <164950@nixpkgs.nixlore.dev>
References: <164950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164950/commits/6083952222b3c757bd32c468a919a522f210fe14
X-GitHub-Login: aszenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/alloy/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix          | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/alloy/default.nix b/pkgs/development/tools/alloy/default.nix
index 71cb6a40896f..00fd0f27b9dc 100644
--- a/pkgs/development/tools/alloy/default.nix
+++ b/pkgs/development/tools/alloy/default.nix
@@ -67,7 +67,7 @@ in rec {
       url = "https://github.com/AlloyTools/org.alloytools.alloy/releases/download/v${version}/org.alloytools.alloy.dist.jar";
     };
   };
-  
+
   alloy6 = let version = "6.0.0"; in generic {
     major = "6";
     inherit version;
@@ -77,5 +77,5 @@ in rec {
     };
   };
 
-  alloy = alloy6;
+  alloy = alloy5;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 076eb22f5b86..e203deba29ed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13923,6 +13923,7 @@ with pkgs;
   })
     alloy4
     alloy5
+    alloy6
     alloy;
 
   altair = callPackage ../development/tools/altair-graphql-client { };
