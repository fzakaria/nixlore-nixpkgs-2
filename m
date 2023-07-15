From: "dariof4" <dazedtank@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lisp-modules: unpin nyxt's quri dependecy
Date: Sat, 15 Jul 2023 16:28:16 +0000
Message-ID: <243678.patch.10648f3694be@nixpkgs.nixlore.dev>
In-Reply-To: <243678@nixpkgs.nixlore.dev>
References: <243678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243678/commits/10648f3694be3ed529079e97cd2f2f23fd61c46f
X-GitHub-Login: dariof4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since quri is now up-to date in quicklisp's repository there's no
longer a need to have the pinned version attribute for nyxt.
---
 pkgs/development/lisp-modules/packages.nix | 18 +++---------------
 1 file changed, 3 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index e5ab7d7025b9..ba0021aaabc2 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -207,18 +207,6 @@ let
     lispLibs = super.mathkit.lispLibs ++ [ super.sb-cga ];
   };
 
-  quri_7_0 = build-asdf-system {
-    inherit (super.quri) pname systems lispLibs;
-    version = "0.7.0";
-
-    src = pkgs.fetchFromGitHub {
-      owner = "fukamachi";
-      repo = "quri";
-      rev = "0.7.0";
-      sha256 = "sha256-/9p67rfbkdrx5nn4kXEUAM9MzV7NYUsRcKsrP/e2MlA=";
-    };
-  };
-
   cl-colors2_0_5_4 = build-asdf-system {
     inherit (super.cl-colors2) pname systems lispLibs;
     version = "0.5.4";
@@ -328,9 +316,9 @@ let
       sha256 = "sha256-YsVcCFrJIFL9Z4wQNAv6chiz6wB/eB8v/EUMXPLs3fw=";
     };
     lispLibs = [
-      self.quri_7_0
       self.nasdf
       self.nclasses
+      super.quri
       super.alexandria
       super.iolib
       super.serapeum
@@ -396,7 +384,6 @@ let
       cl-qrencode
       cl-tld
       closer-mop
-      cl-containers
       dissect
       moptilities
       dexador
@@ -430,11 +417,11 @@ let
       cluffer
       cl-cffi-gtk
       cl-gobject-introspection
+      quri
     ]) ++ (with self; [
       history-tree
       nhooks
       nkeymaps
-      quri_7_0
       nasdf
       prompter
       cl-colors2_0_5_4
@@ -444,6 +431,7 @@ let
       nfiles
       cl-webkit2_3_5_8
       swank
+      cl-containers
     ]);
 
     src = pkgs.fetchFromGitHub {
