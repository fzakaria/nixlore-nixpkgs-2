From: "Maxim Ianoglo" <ianoglo.maxim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mysql-workbench: Syntax error in GCC flag
Date: Thu, 23 Feb 2023 20:05:35 +0000
Message-ID: <217896.patch.7b35b6a996e4@nixpkgs.nixlore.dev>
In-Reply-To: <217896@nixpkgs.nixlore.dev>
References: <217896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217896/commits/7b35b6a996e40749edfd6f7053125fb08375e570
X-GitHub-Login: dotNox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mysql-workbench/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/mysql-workbench/default.nix b/pkgs/applications/misc/mysql-workbench/default.nix
index 4ba4d992835c..37171d1214e4 100644
--- a/pkgs/applications/misc/mysql-workbench/default.nix
+++ b/pkgs/applications/misc/mysql-workbench/default.nix
@@ -148,7 +148,7 @@ in stdenv.mkDerivation rec {
     "-Wno-error=narrowing"
   ] ++ lib.optionals (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "12") [
     # Needed with GCC 12 but problematic with some old GCCs
-    "-Wno-error=maybe-uninitalized"
+    "-Wno-error=maybe-uninitialized"
   ]);
 
   cmakeFlags = [
