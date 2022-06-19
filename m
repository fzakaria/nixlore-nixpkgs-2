From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] colord: disable argyllcms when cross-compiling
Date: Sun, 19 Jun 2022 15:21:22 +0000
Message-ID: <178255.patch.5c8c0aa06cd8@nixpkgs.nixlore.dev>
In-Reply-To: <178255@nixpkgs.nixlore.dev>
References: <178255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178255/commits/5c8c0aa06cd86ed720501d4531704f18f57e54f1
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears the build system for argyllcms is not made for cross-compiling,
so let's disable it for now.

colord has more dependencies that don't work yet, so it won't cross-compile properly yet.
---
 pkgs/tools/misc/colord/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/colord/default.nix b/pkgs/tools/misc/colord/default.nix
index 2a4c2c001668..29bc46ee8b1c 100644
--- a/pkgs/tools/misc/colord/default.nix
+++ b/pkgs/tools/misc/colord/default.nix
@@ -60,6 +60,7 @@ stdenv.mkDerivation rec {
     "-Dvapi=true"
     "-Ddaemon=${lib.boolToString enableDaemon}"
     "-Ddaemon_user=colord"
+    "-Dargyllcms_sensor=${lib.boolToString (stdenv.buildPlatform == stdenv.hostPlatform)}"
   ];
 
   nativeBuildInputs = [
@@ -81,7 +82,6 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    argyllcms
     bash-completion
     dbus
     glib
@@ -93,6 +93,8 @@ stdenv.mkDerivation rec {
     systemd
   ] ++ lib.optionals enableDaemon [
     polkit
+  ] ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [
+    argyllcms
   ];
 
   postInstall = ''
