From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/28] thefuck: instant mode does not support fish
Date: Mon, 25 Jan 2021 12:11:18 +0000
Message-ID: <110762.patch.690a3a54b56a@nixpkgs.nixlore.dev>
In-Reply-To: <110762@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762/commits/690a3a54b56a864ff938f5b6e2788907efc2c294
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/thefuck/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/thefuck/default.nix b/pkgs/tools/misc/thefuck/default.nix
index 715f9e8ace25..4aa726b4c8e3 100644
--- a/pkgs/tools/misc/thefuck/default.nix
+++ b/pkgs/tools/misc/thefuck/default.nix
@@ -14,7 +14,7 @@
 , runCommandLocal
 }:
 
-let self = buildPythonApplication {
+let self = buildPythonApplication rec {
   pname = "thefuck";
   version = "3.32";
 
@@ -46,20 +46,24 @@ let self = buildPythonApplication {
     "test_when_successfully_configured"
   ];
 
-  passthru.mkShellPkg = let shells = [ "bash" "fish" "zsh" ]; in
+  passthru.mkShellPkg =
     { alias ? "fuck"
     , instantMode ? false
     , noConfirm ? false
     , recursive ? false
-    }: runCommandLocal "thefuck-shellPkgs-${self.version}"
+    }: runCommandLocal "thefuck-shellPkgs-${version}"
       {
-        outputs = map (sh: "interactiveShellInit_${sh}") self.shells;
+        outputs = map (sh: "interactiveShellInit_${sh}")
+          ([ "bash" "zsh" ] ++ lib.optional (!instantMode) "fish"); # instant mode does not support fish
       } ''
       ${self}/bin/thefuck --alias ${alias} \
         ${lib.optionalString instantMode "--enable-experimental-instant-mode"} \
         ${lib.optionalString recursive "-r"} \
         ${lib.optionalString noConfirm "--yes"} > out.sh
-      ${lib.concatMapStrings (sh:"cp out.sh $interactiveShellInit_${sh};") shells}
+      for o in $outputs
+      do
+        cp out.sh ''${!o}
+      done
     '';
 
   meta = with lib; {
