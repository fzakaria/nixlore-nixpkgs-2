From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce: explicitly uses pkgs.dconf and pkgs.vte
Date: Fri, 27 May 2022 11:43:21 +0000
Message-ID: <174914.patch.d8379ed7611d@nixpkgs.nixlore.dev>
In-Reply-To: <174914@nixpkgs.nixlore.dev>
References: <174914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174914/commits/d8379ed7611d2950e66272c98b66bccb71d64bec
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xfce.dconf and xfce.vte were aliases to pkgs.dconf and pkgs.vte. After
redefining them to throw an error, it is needed to explicitly use
pkgs.dconf and pkgs.vte.
---
 pkgs/desktops/xfce/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 8ab14656690e..016856929f73 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -64,7 +64,9 @@ lib.makeScope pkgs.newScope (self: with self; {
 
   #### APPLICATIONS
 
-  catfish = callPackage ./applications/catfish { };
+  catfish = callPackage ./applications/catfish {
+    inherit (pkgs) dconf; # remove this line when the dconf alias is removed
+  };
 
   gigolo = callPackage ./applications/gigolo { };
 
@@ -80,7 +82,9 @@ lib.makeScope pkgs.newScope (self: with self; {
 
   xfce4-dict = callPackage ./applications/xfce4-dict { };
 
-  xfce4-terminal = callPackage ./applications/xfce4-terminal { };
+  xfce4-terminal = callPackage ./applications/xfce4-terminal {
+    inherit (pkgs) vte; # remove this line when the vte alias is removed
+  };
 
   xfce4-screensaver = callPackage ./applications/xfce4-screensaver { };
 
