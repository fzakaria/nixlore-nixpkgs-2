From: =?utf-8?q?Florian_B=C3=BCstgens?= <fb@fx-ttr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] Adding nixpkg lsp-bridge to emacsPackages
Date: Sun, 08 Jan 2023 09:26:27 +0000
Message-ID: <209652.patch.d21202936d89@nixpkgs.nixlore.dev>
In-Reply-To: <209652@nixpkgs.nixlore.dev>
References: <209652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209652/commits/d21202936d892237a60473903f49f94184dbd466
X-GitHub-Login: fmarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages.nix  |  2 +
 .../manual-packages/lsp-bridge/default.nix    | 45 +++++++++++++++++++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
index 22f60c8fd88a..a4742e706902 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
@@ -46,6 +46,8 @@ self: with self; {
 
   llvm-mode = callPackage ./manual-packages/llvm-mode { };
 
+  lsp-bridge = callPackage ./manual-packages/lsp-bridge { };
+
   matrix-client = callPackage ./manual-packages/matrix-client {
     _map = self.map;
   };
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
new file mode 100644
index 000000000000..d8b4103a6da2
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, trivialBuild
+, fetchFromGitHub
+, writeText
+, python310Packages
+, posframe
+, markdown-mode
+, yasnippet
+}:
+
+let
+  rev = "7dfeeb640d14697755e2ac7997af0ec6c413197f";
+in trivialBuild {
+  pname = "lsp-bridge";
+  version = "20230103";
+
+  commit = rev;
+
+  src = fetchFromGitHub {
+    owner = "manateelazycat";
+    repo = "lsp-bridge";
+    inherit rev;
+    sha256 = "sha256-sB5niigN0rdtqeprlZAJEKgAuQDkcUMbbL9yTnrdoLg=";
+  };
+
+  packageRequires = [
+    python310Packages.epc
+    python310Packages.orjson
+    python310Packages.sexpdata
+    python310Packages.six
+    posframe
+    markdown-mode
+    yasnippet
+  ];
+  
+  meta = {
+    description = "Lsp-bridge's goal is to become the fastest LSP client in Emacs.";
+    longDescription = ''
+        Lsp-bridge uses python's threading technology to build caches that bridge Emacs and LSP server.
+        Lsp-bridge will provide smooth completion experience without compromise to slow down emacs' performance.
+      '';
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ fxttr ];
+  };
+}
