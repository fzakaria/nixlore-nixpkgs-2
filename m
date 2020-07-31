From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enlightenment.efl: do not default to openjpeg 1
Date: Fri, 31 Jul 2020 14:13:26 +0000
Message-ID: <94341.patch.c4f98356c5cf@nixpkgs.nixlore.dev>
In-Reply-To: <94341@nixpkgs.nixlore.dev>
References: <94341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94341/commits/c4f98356c5cfb46df713224ac888e9467f9d7ea8
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems there is no reason to choose openjpeg-1. Just use the default
openjpeg, which currerntly is openjpeg-2.3.1.
---
 pkgs/desktops/enlightenment/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/desktops/enlightenment/default.nix b/pkgs/desktops/enlightenment/default.nix
index 2739b9a2517f..dcaf6260f0c4 100644
--- a/pkgs/desktops/enlightenment/default.nix
+++ b/pkgs/desktops/enlightenment/default.nix
@@ -1,9 +1,7 @@
 { callPackage, pkgs }:
 {
   #### CORE EFL
-  efl = callPackage ./efl.nix {
-    openjpeg = pkgs.openjpeg_1;
-  };
+  efl = callPackage ./efl.nix { };
 
   #### WINDOW MANAGER
   enlightenment = callPackage ./enlightenment.nix { };
