From: "Dylan Green" <67574902+cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libelf: prevent massive re-build
Date: Fri, 23 Sep 2022 14:50:52 +0000
Message-ID: <192629.patch.792988c35e66@nixpkgs.nixlore.dev>
In-Reply-To: <192629@nixpkgs.nixlore.dev>
References: <192629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192629/commits/792988c35e6609940909042d2d32ef6ceb6e3149
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: John Ericson <git@JohnEricson.me>
---
 pkgs/development/libraries/libelf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libelf/default.nix b/pkgs/development/libraries/libelf/default.nix
index 65c34b854f8e..07873f4197e3 100644
--- a/pkgs/development/libraries/libelf/default.nix
+++ b/pkgs/development/libraries/libelf/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  preConfigure = lib.optionalString (stdenv.hostPlatform.useAndroidPrebuilt) ''
+  preConfigure = if !stdenv.hostPlatform.useAndroidPrebuilt then null else ''
     sed -i 's|DISTSUBDIRS = lib po|DISTSUBDIRS = lib|g' Makefile.in
     sed -i 's|SUBDIRS = lib @POSUB@|SUBDIRS = lib|g' Makefile.in
   '';
