From: "cherryblossom" <31467609+cherryblossom000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] elvish: move test to `installCheckPhase`
Date: Sat, 01 Jan 2022 05:08:08 +0000
Message-ID: <153035.patch.fae46e66a5df@nixpkgs.nixlore.dev>
In-Reply-To: <153035@nixpkgs.nixlore.dev>
References: <153035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153035/commits/fae46e66a5df220327b45e0d7c27c6961cf922ce
X-GitHub-Login: cherryblossom000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/elvish/default.nix | 40 ++++++++++++++++++----------------
 1 file changed, 21 insertions(+), 19 deletions(-)

diff --git a/pkgs/shells/elvish/default.nix b/pkgs/shells/elvish/default.nix
index 66d14b9b9ff5..ba03ffb4f455 100644
--- a/pkgs/shells/elvish/default.nix
+++ b/pkgs/shells/elvish/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub, runCommand, elvish }:
+{ lib, buildGoModule, fetchFromGitHub, runCommand }:
 
 buildGoModule rec {
   pname = "elvish";
@@ -19,6 +19,25 @@ buildGoModule rec {
 
   doCheck = false;
 
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out${passthru.shellPath} -c "
+      fn expect {|key expected|
+        var actual = \$buildinfo[\$key]
+        if (not-eq \$actual \$expected) {
+          fail '\$buildinfo['\$key']: expected '(to-string \$expected)', got '(to-string \$actual)
+        }
+      }
+
+      expect version ${version}
+      expect reproducible \$true
+    "
+
+    runHook postInstallCheck
+  '';
+
   meta = with lib; {
     description = "A friendly and expressive command shell";
     longDescription = ''
@@ -31,22 +50,5 @@ buildGoModule rec {
     maintainers = with maintainers; [ vrthra AndersonTorres ];
   };
 
-  passthru = {
-    shellPath = "/bin/elvish";
-    tests = runCommand "${pname}-buildinfo-test" {} ''
-      mkdir $out
-
-      ${elvish}/bin/elvish -c "
-        fn expect {|key expected|
-          var actual = \$buildinfo[\$key]
-          if (not-eq \$actual \$expected) {
-            fail '\$buildinfo['\$key']: expected '(to-string \$expected)', got '(to-string \$actual)
-          }
-        }
-
-        expect version ${version}
-        expect reproducible \$true
-      "
-    '';
-  };
+  passthru.shellPath = "/bin/elvish";
 }
