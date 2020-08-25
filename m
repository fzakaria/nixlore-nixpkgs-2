From: "Lana Black" <lanablack@amok.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wire-desktop: Add libdbusmenu dependency
Date: Tue, 25 Aug 2020 21:46:44 +0000
Message-ID: <96313.patch.ad64c682b714@nixpkgs.nixlore.dev>
In-Reply-To: <96313@nixpkgs.nixlore.dev>
References: <96313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96313/commits/ad64c682b7144cc5bc374e2218a554df6be0194c
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows using global menu in various desktop environments.
---
 .../networking/instant-messengers/wire-desktop/default.nix      | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix b/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix
index 48eb1ef202c0..a07afc181164 100644
--- a/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix
@@ -10,6 +10,7 @@
 , wrapGAppsHook
 , cpio
 , xar
+, libdbusmenu
 }:
 
 let
@@ -109,6 +110,7 @@ let
 
     runtimeDependencies = [
       (lib.getLib udev)
+      libdbusmenu
     ];
 
     postFixup = ''
