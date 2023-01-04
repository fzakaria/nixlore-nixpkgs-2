From: "Erik Jensen" <erikjensen@rkjnsn.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yubioath-desktop: Fix dependencies on 22.11
Date: Wed, 04 Jan 2023 22:20:45 +0000
Message-ID: <209098.patch.52a31a76f46e@nixpkgs.nixlore.dev>
In-Reply-To: <209098@nixpkgs.nixlore.dev>
References: <209098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209098/commits/52a31a76f46e60fd9b55fe8576f4379bac8a07f0
X-GitHub-Login: rkjnsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yubioath-desktop has been removed on unstable in favor of yubioath-flutter, but 22.11 currently only has the former, and it's broken due to #202295. This change fixes it by depending on the previous, compatible version of the yubikey-manager library.
---
 pkgs/applications/misc/yubioath-desktop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/yubioath-desktop/default.nix b/pkgs/applications/misc/yubioath-desktop/default.nix
index 8a1645239082..86aff4280f07 100644
--- a/pkgs/applications/misc/yubioath-desktop/default.nix
+++ b/pkgs/applications/misc/yubioath-desktop/default.nix
@@ -11,7 +11,7 @@
 , pyotherside
 , pcsclite
 , yubikey-personalization
-, yubikey-manager
+, yubikey-manager4
 , makeWrapper
 }:
 
@@ -35,7 +35,7 @@ mkDerivation rec {
       --replace 'target.path = $$PREFIX/lib' 'target.path = $$PREFIX/bin'
   '';
 
-  pythonPath = [ yubikey-manager ];
+  pythonPath = [ yubikey-manager4 ];
 
   # Need LD_PRELOAD for libykpers as the Nix cpython disables ctypes.cdll.LoadLibrary
   # support that the yubicommon library uses to load libykpers
