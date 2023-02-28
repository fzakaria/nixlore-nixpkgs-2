From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <k@galkowski.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/31] clasp-common-lisp: fix eval
Date: Tue, 28 Feb 2023 20:03:05 +0000
Message-ID: <218870.patch.6e8b45e49f30@nixpkgs.nixlore.dev>
In-Reply-To: <218870@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870/commits/6e8b45e49f3029d99ab4aa7eef8819d0c5b7b410
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8ee283f27cc4..ae8ade509495 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24336,10 +24336,7 @@ with pkgs;
 
   # Clasp Common Lisp
   clasp-common-lisp = wrapLisp {
-    pkg = callPackage ../development/compilers/clasp {
-      llvmPackages = llvmPackages_15;
-      stdenv = llvmPackages_15.stdenv;
-    };
+    pkg = callPackage ../development/compilers/clasp { };
     faslExt = "fasp";
   };
 
