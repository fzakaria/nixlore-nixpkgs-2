From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixStatic: make relocatable
Date: Fri, 25 Feb 2022 10:16:05 +0000
Message-ID: <161812.patch.f3005fd118dd@nixpkgs.nixlore.dev>
In-Reply-To: <161812@nixpkgs.nixlore.dev>
References: <161812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161812/commits/f3005fd118dd0425cef23072967a6728f50f537e
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the reference to busybox to make the binary relocatable.

Add a test to detect regressions.
---
 pkgs/tools/package-management/nix/common.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
index 1cf2beb2bbb5..5d3f4448350a 100644
--- a/pkgs/tools/package-management/nix/common.nix
+++ b/pkgs/tools/package-management/nix/common.nix
@@ -44,6 +44,8 @@ in
 , sqlite
 , util-linuxMinimal
 , xz
+, runCommand
+, writeReferencesToFile
 
 , enableDocumentation ? !atLeast24 || stdenv.hostPlatform == stdenv.buildPlatform
 , enableStatic ? stdenv.hostPlatform.isStatic
@@ -159,7 +161,7 @@ self = stdenv.mkDerivation {
   ] ++ lib.optionals (!atLeast24) [
     # option was removed in 2.4
     "--disable-init-state"
-  ] ++ lib.optionals stdenv.isLinux [
+  ] ++ lib.optionals (stdenv.isLinux && !enableStatic) [
     "--with-sandbox-shell=${busybox-sandbox-shell}/bin/busybox"
   ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform && stdenv.hostPlatform ? nix && stdenv.hostPlatform.nix ? system) [
     "--with-system=${stdenv.hostPlatform.nix.system}"
@@ -210,6 +212,20 @@ self = stdenv.mkDerivation {
     inherit aws-sdk-cpp boehmgc;
 
     perl-bindings = perl.pkgs.toPerlModule (callPackage ./nix-perl.nix { nix = self; });
+
+    tests = lib.optionalAttrs enableStatic {
+      noReferences = runCommand "no-static-refs" {} ''
+        refs=$(grep -v ${self} ${writeReferencesToFile self} || true)
+        # Check that nix has no references
+        if [[ $refs != "" ]]; then
+          echo nixStatic should not have any references, but found the following:
+          echo "$refs"
+          exit 1
+        fi
+        echo OK
+        touch $out
+      '';
+    };
   };
 };
 in self
