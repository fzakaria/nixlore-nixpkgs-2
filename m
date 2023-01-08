From: =?utf-8?q?Florian_B=C3=BCstgens?= <fb@fx-ttr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] lsp-bridge: init at 20230104 - Switching from wrapper to python3.withPackages - Replace the patch with substituteInPlace - Generalizing python3 version
Date: Sun, 08 Jan 2023 09:26:34 +0000
Message-ID: <209652.patch.dd285ece26cf@nixpkgs.nixlore.dev>
In-Reply-To: <209652@nixpkgs.nixlore.dev>
References: <209652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209652/commits/dd285ece26cf7aa247f50d84485b55011010ecf9
X-GitHub-Login: fmarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/lsp-bridge/default.nix    | 24 +++++--------------
 .../manual-packages/lsp-bridge/wrapper.patch  | 13 ----------
 2 files changed, 6 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/wrapper.patch

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
index 59661e9c22f2..f3de5537662b 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
@@ -1,8 +1,8 @@
 { lib
 , trivialBuild
 , fetchFromGitHub
-, python310Packages
-, python310
+, python3Packages
+, python3
 , posframe
 , markdown-mode
 , yasnippet
@@ -13,6 +13,7 @@
 
 let
   rev = "7dfeeb640d14697755e2ac7997af0ec6c413197f";
+  python = python3.withPackages (ps: with ps; [ epc orjson sexpdata six ]);
 in trivialBuild {
   pname = "lsp-bridge";
   version = "20230104";
@@ -26,8 +27,6 @@ in trivialBuild {
     sha256 = "sha256-sB5niigN0rdtqeprlZAJEKgAuQDkcUMbbL9yTnrdoLg=";
   };
 
-  patches = [ ./wrapper.patch ];
-
   packageRequires =
     [
       posframe
@@ -37,12 +36,6 @@ in trivialBuild {
       which-key
     ];
 
-  buildInputs =
-    [
-      (python310.withPackages (ps: with ps; [ epc orjson sexpdata six ]))
-      makeWrapper
-    ];
-
   buildPhase = ''
     runHook preInstall
 
@@ -59,14 +52,9 @@ in trivialBuild {
     runHook postInstall
   '';
 
-  postInstall = with python310Packages; ''
-          wrapProgram $out/share/emacs/site-lisp/lsp_bridge.py \
-              --prefix PYTHONPATH : "${python310}" \
-              --prefix PYTHONPATH : "${epc}" \
-              --prefix PYTHONPATH : "${orjson}" \
-              --prefix PYTHONPATH : "${sexpdata}" \
-              --prefix PYTHONPATH : "${six}";
-         '';
+  postPatch = ''
+    substituteInPlace lsp-bridge.el --replace '(defcustom lsp-bridge-python-command (if (memq system-type '"'"'(cygwin windows-nt ms-dos)) "python.exe" "python3")' '(defcustom lsp-bridge-python-command "${python.interpreter}"'
+  '';
 
   meta = {
     description = "Fastest LSP client in Emacs.";
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/wrapper.patch b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/wrapper.patch
deleted file mode 100644
index 69490e4bbce0..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/wrapper.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/lsp-bridge.el b/lsp-bridge.el
-index c937d75..dd86a3a 100644
---- a/lsp-bridge.el
-+++ b/lsp-bridge.el
-@@ -304,7 +304,7 @@ Setting this to nil or 0 will turn off the indicator."
-   "Name of LSP-Bridge buffer."
-   :type 'string)
- 
--(defcustom lsp-bridge-python-command (if (memq system-type '(cygwin windows-nt ms-dos)) "python.exe" "python3")
-+(defcustom lsp-bridge-python-command (if (memq system-type '(cygwin windows-nt ms-dos)) "python.exe" "bash")
-   "The Python interpreter used to run lsp_bridge.py."
-   :type 'string)
- 
