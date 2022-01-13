From: =?utf-8?q?Sol=C3=A8ne?= <solene@perso.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firejail: fix examples
Date: Thu, 13 Jan 2022 23:24:05 +0000
Message-ID: <154953.patch.12229466ed2c@nixpkgs.nixlore.dev>
In-Reply-To: <154953@nixpkgs.nixlore.dev>
References: <154953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154953/commits/12229466ed2c674963442b54749699d3c879d2a4
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgs is not always global in the nix configuration file
---
 nixos/modules/programs/firejail.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
index 8c10d7c4df39..d6dbeabe127e 100644
--- a/nixos/modules/programs/firejail.nix
+++ b/nixos/modules/programs/firejail.nix
@@ -40,7 +40,7 @@ in {
           executable = mkOption {
             type = types.path;
             description = "Executable to run sandboxed";
-            example = literalExpression ''"''${lib.getBin pkgs.firefox}/bin/firefox"'';
+            example = literalExpression ''"''${pkgs.lib.getBin pkgs.firefox}/bin/firefox"'';
           };
           profile = mkOption {
             type = types.nullOr types.path;
@@ -60,11 +60,11 @@ in {
       example = literalExpression ''
         {
           firefox = {
-            executable = "''${lib.getBin pkgs.firefox}/bin/firefox";
+            executable = "''${pkgs.lib.getBin pkgs.firefox}/bin/firefox";
             profile = "''${pkgs.firejail}/etc/firejail/firefox.profile";
           };
           mpv = {
-            executable = "''${lib.getBin pkgs.mpv}/bin/mpv";
+            executable = "''${pkgs.lib.getBin pkgs.mpv}/bin/mpv";
             profile = "''${pkgs.firejail}/etc/firejail/mpv.profile";
           };
         }
