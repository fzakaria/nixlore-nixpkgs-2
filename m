From: "Masanori Ogino" <167209+omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libressl_3_3: init at 3.3.3
Date: Tue, 04 May 2021 03:07:42 +0000
Message-ID: <121644.patch.0765edd982c7@nixpkgs.nixlore.dev>
In-Reply-To: <121644@nixpkgs.nixlore.dev>
References: <121644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121644/commits/0765edd982c7ee759587b360098525d847925463
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Masanori Ogino <167209+omasanori@users.noreply.github.com>
---
 pkgs/development/libraries/libressl/default.nix | 5 +++++
 pkgs/top-level/all-packages.nix                 | 5 +++--
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libressl/default.nix b/pkgs/development/libraries/libressl/default.nix
index 3dffccf5f41d..9133ee80adbe 100644
--- a/pkgs/development/libraries/libressl/default.nix
+++ b/pkgs/development/libraries/libressl/default.nix
@@ -72,4 +72,9 @@ in {
     version = "3.2.5";
     sha256 = "1zkwrs3b19s1ybz4q9hrb7pqsbsi8vxcs44qanfy11fkc7ynb2kr";
   };
+
+  libressl_3_3 = generic {
+    version = "3.3.3";
+    sha256 = "0rihprcgxsydsbcqgd1952k2cfn4jmp7rlyp1c6sglfc6rdmcwd4";
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04effbffbd3d..d1e14022b8ca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16977,11 +16977,12 @@ in
 
   inherit (callPackages ../development/libraries/libressl { })
     libressl_3_1
-    libressl_3_2;
+    libressl_3_2
+    libressl_3_3;
 
   # Please keep this pointed to the latest version. See also
   # https://discourse.nixos.org/t/nixpkgs-policy-regarding-libraries-available-in-multiple-versions/7026/2
-  libressl = libressl_3_2;
+  libressl = libressl_3_3;
 
   boringssl = callPackage ../development/libraries/boringssl { };
 
