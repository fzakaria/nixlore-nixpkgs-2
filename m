From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <k@galkowski.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbclPackages_new: added recurseIntoAttrs
Date: Mon, 09 May 2022 18:55:06 +0000
Message-ID: <172234.patch.f1aa93f8c172@nixpkgs.nixlore.dev>
In-Reply-To: <172234@nixpkgs.nixlore.dev>
References: <172234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172234/commits/f1aa93f8c1725c390d5ad353f8382530cde65c46
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c8f5d232fc7..40e720efc402 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21481,6 +21481,7 @@ with pkgs;
 
   # Alternative lisp-modules implementation
   lispPackages_new = callPackage ../development/lisp-modules-new/lisp-packages.nix {};
+  sbclPackages_new = recurseIntoAttrs lispPackages_new.sbclPackages;
 
   ### DEVELOPMENT / PERL MODULES
 
