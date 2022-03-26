From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix_2_7: init
Date: Sat, 26 Mar 2022 14:08:59 +0000
Message-ID: <165847.patch.7dc8b4b813c4@nixpkgs.nixlore.dev>
In-Reply-To: <165847@nixpkgs.nixlore.dev>
References: <165847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165847/commits/7dc8b4b813c4ae6d61b258e5a1a7cb567c33ac43
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 16 +++++++++++++++-
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 4bffa88e4220..c62991642efc 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -59,7 +59,7 @@ common =
 
       buildInputs =
         [ curl libsodium openssl sqlite xz bzip2
-          brotli boost editline
+          brotli boost editline nlohmann_json
         ]
         ++ lib.optionals stdenv.isDarwin [ Security ]
         ++ lib.optionals is24 [ libarchive gtest lowdown ]
@@ -273,4 +273,18 @@ in rec {
 
   });
 
+  nix_2_7 = lib.lowPrio (callPackage common rec {
+    pname = "nix";
+    version = "2.7.0";
+    src = fetchFromGitHub {
+      owner = "NixOS";
+      repo = "nix";
+      rev = version;
+      sha256 = "sha256-m8tqCS6uHveDon5GSro5yZor9H+sHeh+v/veF1IGw24=";
+    };
+
+    boehmgc = boehmgc_nixUnstable;
+
+    inherit storeDir stateDir confDir;
+  });
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 076eb22f5b86..425f1a4d2b7c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32508,6 +32508,7 @@ with pkgs;
     nixStable
     nix_2_3
     nix_2_4
+    nix_2_7
     nixUnstable;
 
   nixStatic = pkgsStatic.nix;
