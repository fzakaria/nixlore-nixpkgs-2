From: "0x120581f" <git@0x120581f.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcodes: 1.3.0 -> 1.4.1
Date: Wed, 28 Jun 2023 09:15:32 +0000
Message-ID: <240307.patch.7ea23237d1ae@nixpkgs.nixlore.dev>
In-Reply-To: <240307@nixpkgs.nixlore.dev>
References: <240307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240307/commits/7ea23237d1ae34e07a044e8dfc07ee53eb5ed4fa
X-GitHub-Login: 0x120581f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:
	version to 1.4.1
Add:
	meta.changelog attribute
---
 pkgs/development/tools/xcodes/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/xcodes/default.nix b/pkgs/development/tools/xcodes/default.nix
index 0309e29cae6b..f10fd76aa020 100644
--- a/pkgs/development/tools/xcodes/default.nix
+++ b/pkgs/development/tools/xcodes/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xcodes";
-  version = "1.3.0";
+  version = "1.4.1";
 
   src = fetchurl {
     url = "https://github.com/XcodesOrg/xcodes/releases/download/${finalAttrs.version}/xcodes.zip";
-    hash = "sha256:0cqb0gfb80xrnm4fipr46kbzqz2kicc13afhdxkbifzm4k83any5";
+    hash = "sha256-PtXF2eqNfEX29EtXlcjdxrUs7BPn/YurUuFFeLpXwrk=";
   };
 
   nativeBuildInputs = [ unzip ];
@@ -31,6 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   dontFixup = true;
 
   meta = with lib; {
+    changelog = "https://github.com/XcodesOrg/xcodes/releases/tag/${finalAttrs.version}";
     description = "Command-line tool to install and switch between multiple versions of Xcode";
     homepage = "https://github.com/XcodesOrg/xcodes";
     license = licenses.mit;
