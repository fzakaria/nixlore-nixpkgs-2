From: "Michael Roitzsch" <reactorcontrol@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcbuild: fix missing library for PlistBuddy
Date: Mon, 29 Mar 2021 19:31:58 +0000
Message-ID: <117967.patch.776241d186de@nixpkgs.nixlore.dev>
In-Reply-To: <117967@nixpkgs.nixlore.dev>
References: <117967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117967/commits/776241d186de9aed6465882f9f2c6102709569ee
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PlistBuddy requires liblinenoise.dylib, which is compiled from a third party
archive, but not installed
---
 pkgs/development/tools/xcbuild/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/xcbuild/default.nix b/pkgs/development/tools/xcbuild/default.nix
index 1f38e49daee5..af0f546eb82a 100644
--- a/pkgs/development/tools/xcbuild/default.nix
+++ b/pkgs/development/tools/xcbuild/default.nix
@@ -51,6 +51,7 @@ in stdenv.mkDerivation {
   postInstall = ''
     mv $out/usr/* $out
     rmdir $out/usr
+    cp liblinenoise.* $out/lib/
   '';
 
   NIX_CFLAGS_COMPILE = "-Wno-error";
