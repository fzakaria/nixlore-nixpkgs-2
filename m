From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] shards: 0.14 -> 0.15
Date: Wed, 28 Jul 2021 12:16:08 +0000
Message-ID: <131808.patch.0f55588885d9@nixpkgs.nixlore.dev>
In-Reply-To: <131808@nixpkgs.nixlore.dev>
References: <131808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131808/commits/0f55588885d9e93d8cb860545822a6ad3dc8bb00
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/shards/default.nix | 9 ++++++++-
 pkgs/top-level/all-packages.nix                          | 1 +
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/shards/default.nix b/pkgs/development/tools/build-managers/shards/default.nix
index 16b2967e632d..d280c252fc50 100644
--- a/pkgs/development/tools/build-managers/shards/default.nix
+++ b/pkgs/development/tools/build-managers/shards/default.nix
@@ -2,6 +2,7 @@
 , fetchFromGitHub
 , crystal_0_34
 , crystal_0_36
+, crystal_1_0
 }:
 let
   generic =
@@ -49,5 +50,11 @@ rec {
     crystal = crystal_0_36;
   };
 
-  shards = shards_0_14;
+  shards_0_15 = generic {
+    version = "0.15.0";
+    sha256 = "sha256-/C6whh5RbTBkFWqpn0GqyVe0opbrklm8xPv5MIG99VU=";
+    crystal = crystal_1_0;
+  };
+
+  shards = shards_0_15;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4a7e1eb4c6bd..5d174cc824a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14723,6 +14723,7 @@ with pkgs;
   inherit (callPackage ../development/tools/build-managers/shards { })
     shards_0_11
     shards_0_14
+    shards_0_15
     shards;
 
   shellcheck = callPackage ../development/tools/shellcheck {};
