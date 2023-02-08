From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/22] nixos/manual: remove sources input from manpages drv
Date: Wed, 08 Feb 2023 15:18:01 +0000
Message-ID: <215324.patch.10f2c3cacfb7@nixpkgs.nixlore.dev>
In-Reply-To: <215324@nixpkgs.nixlore.dev>
References: <215324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215324/commits/10f2c3cacfb713f460623aa4fff0e90cafb91b66
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's not used. holdover from when manpages were written in docbook.
---
 nixos/doc/manual/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 9dab1738abed..b5b6bce84450 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -255,8 +255,7 @@ in rec {
 
   # Generate the NixOS manpages.
   manpages = runCommand "nixos-manpages"
-    { inherit sources;
-      nativeBuildInputs = [
+    { nativeBuildInputs = [
         buildPackages.installShellFiles
       ] ++ lib.optionals allowDocBook [
         buildPackages.libxml2.bin
