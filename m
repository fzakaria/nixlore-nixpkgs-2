From: "mathew prokos" <mathew.prokos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fwup: fix darwin #165167 by removing unused dependencies
Date: Mon, 21 Mar 2022 21:11:39 +0000
Message-ID: <165172.patch.a64c7b9cef31@nixpkgs.nixlore.dev>
In-Reply-To: <165172@nixpkgs.nixlore.dev>
References: <165172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165172/commits/a64c7b9cef318ea1c8891d435c65ec8ce268bbbe
X-GitHub-Login: mathewprokos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change removes the mtools and dosfstools dependencies for darwin. These
dependencies are only needed when check is enabled which is disabled for
darwin. Currently mtools and dosfstools fail to build for aarch64-darwin.
---
 pkgs/tools/misc/fwup/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/fwup/default.nix b/pkgs/tools/misc/fwup/default.nix
index f58b73a47233..8078a97fd0d7 100644
--- a/pkgs/tools/misc/fwup/default.nix
+++ b/pkgs/tools/misc/fwup/default.nix
@@ -48,10 +48,11 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [
     coreutils
-    dosfstools
-    mtools
     unzip
     zip
+  ] ++ lib.optionals (!stdenv.isDarwin) [
+    mtools
+    dosfstools
   ];
 
   checkInputs = [
