From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] vmTools: fix phases
Date: Tue, 28 Dec 2021 14:21:44 +0000
Message-ID: <152458.patch.e0455e1e29bd@nixpkgs.nixlore.dev>
In-Reply-To: <152458@nixpkgs.nixlore.dev>
References: <152458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152458/commits/e0455e1e29bd21d267368e8bfc59ae7505f751df
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These gave missing attribute errors.  They should have been written as
strings in ae9337179b7.

Fixes: ae9337179b7 ("vm: deprecate phases")
Fixes: 52b10ee8725 ("vmTools refactor: don't use huge `with pkgs;`")
---
 pkgs/build-support/vm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 84222eca98bf..a3e7f5f8c556 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -510,7 +510,7 @@ rec {
      tarball must contain an RPM specfile. */
 
   buildRPM = attrs: runInLinuxImage (stdenv.mkDerivation ({
-    prePhases = [ pkgs.prepareImagePhase pkgs.sysInfoPhase ];
+    prePhases = [ "prepareImagePhase" "sysInfoPhase" ];
     dontUnpack = true;
     dontConfigure = true;
 
