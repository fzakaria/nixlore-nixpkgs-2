From: "Jayesh Bhoot" <jayesh@bhoot.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rescript-editor-analysis: 1.1.3 -> 1.3.0
Date: Tue, 12 Jul 2022 17:47:51 +0000
Message-ID: <181254.patch.2049d52bcf60@nixpkgs.nixlore.dev>
In-Reply-To: <181254@nixpkgs.nixlore.dev>
References: <181254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181254/commits/2049d52bcf602e6964df8970c551d7ca5b8a6375
X-GitHub-Login: bhootd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The analysis executable was lagging behind the main rescript-vscode package,
due to which the vscode extension lost a few LSP capabilities, like `semanticTokens`.
See https://github.com/rescript-lang/rescript-vscode/issues/488 for more details.

This upgrade brings the analysis binary in sync with the main extension version.
---
 .../extensions/rescript/rescript-editor-analysis.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/rescript/rescript-editor-analysis.nix b/pkgs/applications/editors/vscode/extensions/rescript/rescript-editor-analysis.nix
index 518280b4b06b..2a0ebd681292 100644
--- a/pkgs/applications/editors/vscode/extensions/rescript/rescript-editor-analysis.nix
+++ b/pkgs/applications/editors/vscode/extensions/rescript/rescript-editor-analysis.nix
@@ -1,17 +1,17 @@
-{ lib, stdenv, fetchFromGitHub, bash, ocaml }:
+{ lib, stdenv, fetchFromGitHub, bash, ocaml, dune_3 }:
 
 stdenv.mkDerivation {
   pname = "rescript-editor-analysis";
-  version = "1.1.3";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "rescript-lang";
     repo = "rescript-vscode";
-    rev = "8d0412a72307b220b7f5774e2612760a2d429059";
-    sha256 = "rHQtfuIiEWlSPuZvNpEafsvlXCj2Uv1YRR1IfvKfC2s=";
+    rev = "1.3.0";
+    sha256 = "IL0sn7cpCHbSR19n6HvLyhp5aqit4EfO+EhK0lA9A1A=";
   };
 
-  nativeBuildInputs = [ ocaml ];
+  nativeBuildInputs = [ ocaml dune_3 ];
 
   postPatch = ''
     cd analysis
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
   meta = with lib; {
     description = "Analysis binary for the ReScript VSCode plugin";
     homepage = "https://github.com/rescript-lang/rescript-vscode";
-    maintainers = with maintainers; [ dlip ];
+    maintainers = with maintainers; [ dlip jayesh-bhoot ];
     license = licenses.mit;
   };
 }
