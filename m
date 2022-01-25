From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] nix: remove pointless let..in from common
Date: Tue, 25 Jan 2022 07:09:12 +0000
Message-ID: <156663.patch.fd61b4ca596d@nixpkgs.nixlore.dev>
In-Reply-To: <156663@nixpkgs.nixlore.dev>
References: <156663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156663/commits/fd61b4ca596dd8a2acd7a270c10cf65e321c6ac3
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/common.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
index 1df29b791634..ba95e0ddbf43 100644
--- a/pkgs/tools/package-management/nix/common.nix
+++ b/pkgs/tools/package-management/nix/common.nix
@@ -53,9 +53,6 @@ in
 , stateDir
 , storeDir
 }:
-let
-  sh = busybox-sandbox-shell;
-in
 stdenv.mkDerivation {
   pname = "nix";
 
@@ -158,7 +155,7 @@ stdenv.mkDerivation {
     # option was removed in 2.4
     "--disable-init-state"
   ] ++ lib.optionals stdenv.isLinux [
-    "--with-sandbox-shell=${sh}/bin/busybox"
+    "--with-sandbox-shell=${busybox-sandbox-shell}/bin/busybox"
   ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform && stdenv.hostPlatform ? nix && stdenv.hostPlatform.nix ? system) [
     "--with-system=${stdenv.hostPlatform.nix.system}"
   ] ++ lib.optionals (!withLibseccomp) [
