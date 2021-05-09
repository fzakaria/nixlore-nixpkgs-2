From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] gcr: don't manually enableParallelBuilding
Date: Sun, 09 May 2021 21:12:58 +0000
Message-ID: <122390.patch.3cd5b5b6f8bf@nixpkgs.nixlore.dev>
In-Reply-To: <122390@nixpkgs.nixlore.dev>
References: <122390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122390/commits/3cd5b5b6f8bfac51dcdb4e9d40d6965539ebcc5f
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is automatic for Meson builds.
---
 pkgs/development/libraries/gcr/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/gcr/default.nix b/pkgs/development/libraries/gcr/default.nix
index da3a0d31f41e..89480b987409 100644
--- a/pkgs/development/libraries/gcr/default.nix
+++ b/pkgs/development/libraries/gcr/default.nix
@@ -74,8 +74,6 @@ stdenv.mkDerivation rec {
 
   doCheck = false; # fails 21 out of 603 tests, needs dbus daemon
 
-  enableParallelBuilding = true;
-
   preFixup = ''
     wrapProgram "$out/bin/gcr-viewer" \
       --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH"
