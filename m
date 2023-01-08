From: =?utf-8?q?Florian_B=C3=BCstgens?= <fb@fx-ttr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Patching source and add python packages to lsp_bridge.py The patch switches the default lsp-bridge-python-command to bash to run the wrapper
Date: Sun, 08 Jan 2023 09:26:30 +0000
Message-ID: <209652.patch.2f0dbee69f74@nixpkgs.nixlore.dev>
In-Reply-To: <209652@nixpkgs.nixlore.dev>
References: <209652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209652/commits/2f0dbee69f74fcd247c186d1ac6e6e2c69e31310
X-GitHub-Login: fmarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/lsp-bridge/default.nix    | 43 ++++++++++++-------
 .../manual-packages/lsp-bridge/wrapper.patch  | 13 ++++++
 2 files changed, 40 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/wrapper.patch

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
index a2c1ca6a85c2..7bfd9798b0b2 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
@@ -1,14 +1,14 @@
 { lib
 , trivialBuild
 , fetchFromGitHub
-, writeText
-, python310
 , python310Packages
+, python310
 , posframe
 , markdown-mode
 , yasnippet
 , org
 , which-key
+, makeWrapper
 }:
 
 let
@@ -26,21 +26,22 @@ in trivialBuild {
     sha256 = "sha256-sB5niigN0rdtqeprlZAJEKgAuQDkcUMbbL9yTnrdoLg=";
   };
 
-  packageRequires = [
-    posframe
-    markdown-mode
-    yasnippet
-    org
-    which-key
-  ];
+  patches = [ ./wrapper.patch ];
+  
+  packageRequires = 
+    [
+      posframe
+      markdown-mode
+      yasnippet
+      org
+      which-key
+    ];
 
-  propagatedBuildInputs = [ 
-    python310
-    python310Packages.epc
-    python310Packages.orjson
-    python310Packages.sexpdata
-    python310Packages.six
-  ];
+  buildInputs =
+    [
+      (python310.withPackages (ps: with ps; [ epc orjson sexpdata six ]))
+      makeWrapper
+    ];
 
   buildPhase = ''
     runHook preInstall
@@ -53,9 +54,19 @@ in trivialBuild {
     cp -r langserver $out/share/emacs/site-lisp/
     cp -r multiserver $out/share/emacs/site-lisp/
     cp -r resources $out/share/emacs/site-lisp/
+    cp -r acm/icons $out/share/emacs/site-lisp/
  
     runHook postInstall
   '';
+
+  postInstall = with python310Packages; ''
+          wrapProgram $out/share/emacs/site-lisp/lsp_bridge.py \
+              --prefix PYTHONPATH : "${python310}" \
+              --prefix PYTHONPATH : "${epc}" \
+              --prefix PYTHONPATH : "${orjson}" \
+              --prefix PYTHONPATH : "${sexpdata}" \
+              --prefix PYTHONPATH : "${six}";
+         '';
   
   meta = {
     description = "Lsp-bridge's goal is to become the fastest LSP client in Emacs.";
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/wrapper.patch b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/wrapper.patch
new file mode 100644
index 000000000000..69490e4bbce0
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/wrapper.patch
@@ -0,0 +1,13 @@
+diff --git a/lsp-bridge.el b/lsp-bridge.el
+index c937d75..dd86a3a 100644
+--- a/lsp-bridge.el
++++ b/lsp-bridge.el
+@@ -304,7 +304,7 @@ Setting this to nil or 0 will turn off the indicator."
+   "Name of LSP-Bridge buffer."
+   :type 'string)
+ 
+-(defcustom lsp-bridge-python-command (if (memq system-type '(cygwin windows-nt ms-dos)) "python.exe" "python3")
++(defcustom lsp-bridge-python-command (if (memq system-type '(cygwin windows-nt ms-dos)) "python.exe" "bash")
+   "The Python interpreter used to run lsp_bridge.py."
+   :type 'string)
+ 
