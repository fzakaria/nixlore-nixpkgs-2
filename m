From: =?utf-8?q?Florian_B=C3=BCstgens?= <fb@fx-ttr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Fixing install phase of lsp-bridge
Date: Sun, 08 Jan 2023 09:26:28 +0000
Message-ID: <209652.patch.5c2d1691d1e0@nixpkgs.nixlore.dev>
In-Reply-To: <209652@nixpkgs.nixlore.dev>
References: <209652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209652/commits/5c2d1691d1e0fdb5a5d6fae0b2a2ce2f771f13ec
X-GitHub-Login: fmarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/lsp-bridge/default.nix    | 32 ++++++++++++++++---
 1 file changed, 28 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
index d8b4103a6da2..a2c1ca6a85c2 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
@@ -2,17 +2,20 @@
 , trivialBuild
 , fetchFromGitHub
 , writeText
+, python310
 , python310Packages
 , posframe
 , markdown-mode
 , yasnippet
+, org
+, which-key
 }:
 
 let
   rev = "7dfeeb640d14697755e2ac7997af0ec6c413197f";
 in trivialBuild {
   pname = "lsp-bridge";
-  version = "20230103";
+  version = "20230104";
 
   commit = rev;
 
@@ -24,14 +27,35 @@ in trivialBuild {
   };
 
   packageRequires = [
+    posframe
+    markdown-mode
+    yasnippet
+    org
+    which-key
+  ];
+
+  propagatedBuildInputs = [ 
+    python310
     python310Packages.epc
     python310Packages.orjson
     python310Packages.sexpdata
     python310Packages.six
-    posframe
-    markdown-mode
-    yasnippet
   ];
+
+  buildPhase = ''
+    runHook preInstall
+
+    install -d $out/share/emacs/site-lisp/
+    install *.el $out/share/emacs/site-lisp/
+    install acm/*.el $out/share/emacs/site-lisp/
+    install *.py $out/share/emacs/site-lisp/
+    cp -r core $out/share/emacs/site-lisp/
+    cp -r langserver $out/share/emacs/site-lisp/
+    cp -r multiserver $out/share/emacs/site-lisp/
+    cp -r resources $out/share/emacs/site-lisp/
+ 
+    runHook postInstall
+  '';
   
   meta = {
     description = "Lsp-bridge's goal is to become the fastest LSP client in Emacs.";
