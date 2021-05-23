From: "Andrew Brooks" <andrew.brooks@flightaware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] tclx: fix undefined variable error
Date: Sun, 23 May 2021 02:27:46 +0000
Message-ID: <124095.patch.9502d50b3ed4@nixpkgs.nixlore.dev>
In-Reply-To: <124095@nixpkgs.nixlore.dev>
References: <124095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124095/commits/9502d50b3ed4b4b3b7f989eacceb72e5a1ac458d
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tclx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/tclx/default.nix b/pkgs/development/libraries/tclx/default.nix
index 27602684c171..a8cf2a44fab6 100644
--- a/pkgs/development/libraries/tclx/default.nix
+++ b/pkgs/development/libraries/tclx/default.nix
@@ -12,7 +12,7 @@ tcl.mkTclDerivation rec {
 
   # required in order for tclx to properly detect tclx.tcl at runtime
   postInstall = ''
-    ln -s $prefix/lib/${tclXPkg} $prefix/lib/tclx${version}/tclx${version}
+    ln -s $prefix/lib/tclx${version} $prefix/lib/tclx${version}/tclx${version}
   '';
 
   meta = {
