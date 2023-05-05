From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.hacl-star-raw: Fix darwin stdenv
Date: Fri, 05 May 2023 09:05:13 +0000
Message-ID: <230069.patch.ce5b0ba7655c@nixpkgs.nixlore.dev>
In-Reply-To: <230069@nixpkgs.nixlore.dev>
References: <230069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230069/commits/ce5b0ba7655c65cdcb12ccde294c91e551d5a98a
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/ocaml-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 0185ed26d42f..a01bbb6aad0a 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -616,7 +616,7 @@ let
     hack_parallel = callPackage ../development/ocaml-modules/hack_parallel { };
 
     hacl-star = callPackage ../development/ocaml-modules/hacl-star { };
-    hacl-star-raw = callPackage ../development/ocaml-modules/hacl-star/raw.nix { };
+    hacl-star-raw = callPackage ../development/ocaml-modules/hacl-star/raw.nix { stdenv = if pkgs.stdenv.isDarwin then pkgs.darwin.apple_sdk_11_0.stdenv else pkgs.stdenv; };
 
     happy-eyeballs = callPackage ../development/ocaml-modules/happy-eyeballs { };
 
