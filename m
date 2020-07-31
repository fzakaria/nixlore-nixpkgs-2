From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/50] bitwarden: use lib.getLib udev instead of udev.lib
Date: Fri, 31 Jul 2020 16:27:32 +0000
Message-ID: <94354.patch.cf55e8762ede@nixpkgs.nixlore.dev>
In-Reply-To: <94354@nixpkgs.nixlore.dev>
References: <94354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94354/commits/cf55e8762ede4d25ff73fdbfb532aebb0fb30455
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will pick the `lib` output if it exists, otherwise default to `out`.
---
 pkgs/tools/security/bitwarden/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
index 4e087ee631eb..d383a00a7f22 100644
--- a/pkgs/tools/security/bitwarden/default.nix
+++ b/pkgs/tools/security/bitwarden/default.nix
@@ -6,6 +6,7 @@
 , makeDesktopItem
 , makeWrapper
 , stdenv
+, lib
 , udev
 , wrapGAppsHook
 }:
@@ -72,7 +73,7 @@ let
     '';
 
     runtimeDependencies = [
-      udev.lib
+      (lib.getLib udev)
     ];
 
     postFixup = ''
