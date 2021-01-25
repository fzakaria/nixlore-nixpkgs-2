From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/28] thefuck: add .mkShellPkg
Date: Mon, 25 Jan 2021 12:11:16 +0000
Message-ID: <110762.patch.d28c6dc92a0e@nixpkgs.nixlore.dev>
In-Reply-To: <110762@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762/commits/d28c6dc92a0eb79374e97f758aa6fabe43f3158a
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/thefuck/default.nix | 41 ++++++++++++++++++++++++-----
 1 file changed, 34 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/misc/thefuck/default.nix b/pkgs/tools/misc/thefuck/default.nix
index 87d6dcfb0c2e..715f9e8ace25 100644
--- a/pkgs/tools/misc/thefuck/default.nix
+++ b/pkgs/tools/misc/thefuck/default.nix
@@ -1,16 +1,27 @@
-{ lib, stdenv, fetchFromGitHub, buildPythonApplication
-, colorama, decorator, psutil, pyte, six
-, go, mock, pytestCheckHook, pytest-mock
+{ lib
+, stdenv
+, fetchFromGitHub
+, buildPythonApplication
+, colorama
+, decorator
+, psutil
+, pyte
+, six
+, go
+, mock
+, pytestCheckHook
+, pytest-mock
+, runCommandLocal
 }:
 
-buildPythonApplication rec {
+let self = buildPythonApplication {
   pname = "thefuck";
   version = "3.32";
 
   src = fetchFromGitHub {
     owner = "nvbn";
-    repo = pname;
-    rev = version;
+    repo = self.pname;
+    rev = self.version;
     sha256 = "sha256-bRCy95owBJaxoyCNQF6gEENoxCkmorhyKzZgU1dQN6I=";
   };
 
@@ -35,10 +46,26 @@ buildPythonApplication rec {
     "test_when_successfully_configured"
   ];
 
+  passthru.mkShellPkg = let shells = [ "bash" "fish" "zsh" ]; in
+    { alias ? "fuck"
+    , instantMode ? false
+    , noConfirm ? false
+    , recursive ? false
+    }: runCommandLocal "thefuck-shellPkgs-${self.version}"
+      {
+        outputs = map (sh: "interactiveShellInit_${sh}") self.shells;
+      } ''
+      ${self}/bin/thefuck --alias ${alias} \
+        ${lib.optionalString instantMode "--enable-experimental-instant-mode"} \
+        ${lib.optionalString recursive "-r"} \
+        ${lib.optionalString noConfirm "--yes"} > out.sh
+      ${lib.concatMapStrings (sh:"cp out.sh $interactiveShellInit_${sh};") shells}
+    '';
+
   meta = with lib; {
     homepage = "https://github.com/nvbn/thefuck";
     description = "Magnificent app which corrects your previous console command";
     license = licenses.mit;
     maintainers = with maintainers; [ SuperSandro2000 ];
   };
-}
+}; in self
