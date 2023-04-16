From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.wat-mode: init at unstable-2022-07-13
Date: Sun, 16 Apr 2023 13:45:48 +0000
Message-ID: <226470.patch.c8fe3df4ec51@nixpkgs.nixlore.dev>
In-Reply-To: <226470@nixpkgs.nixlore.dev>
References: <226470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226470/commits/c8fe3df4ec5140f101fbbbb69d744e83694858ca
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages.nix  |  2 ++
 .../manual-packages/wat-mode/default.nix      | 23 +++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/default.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
index 4a718dd96d85..f19311a65c4d 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
@@ -81,6 +81,8 @@ in
 
   voicemacs = callPackage ./manual-packages/voicemacs { };
 
+  wat-mode = callPackage ./manual-packages/wat-mode { };
+
   yes-no = callPackage ./manual-packages/yes-no { };
 
   youtube-dl = callPackage ./manual-packages/youtube-dl { };
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/default.nix
new file mode 100644
index 000000000000..8b2e05e4a9ec
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/default.nix
@@ -0,0 +1,23 @@
+# Manually packaged until it is upstreamed to melpa
+# See https://github.com/devonsparks/wat-mode/issues/1
+{ lib, trivialBuild, fetchFromGitHub, fetchpatch, emacs }:
+
+trivialBuild rec {
+  pname = "wat-mode";
+  version = "unstable-2022-07-13";
+
+  src = fetchFromGitHub {
+    owner = "devonsparks";
+    repo = pname;
+    rev = "46b4df83e92c585295d659d049560dbf190fe501";
+    hash = "sha256-jV5V3TRY+D3cPSz3yFwVWn9yInhGOYIaUTPEhsOBxto=";
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/devonsparks/wat-mode";
+    description = "An Emacs major mode for WebAssembly's text format";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ nagy ];
+    inherit (emacs.meta) platforms;
+  };
+}
