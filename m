From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] emacs: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:29 +0000
Message-ID: <146601.patch.44fdc333c1eb@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/44fdc333c1eb85c72c599c17929b845df5695a12
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/applications/editors/emacs/elisp-packages/update-elpa       | 1 +
 .../editors/emacs/elisp-packages/update-from-overlay             | 1 +
 pkgs/applications/editors/emacs/elisp-packages/update-nongnu     | 1 +
 3 files changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-elpa b/pkgs/applications/editors/emacs/elisp-packages/update-elpa
index 6cf3bafd24e1..5815f8e0c8cb 100755
--- a/pkgs/applications/editors/emacs/elisp-packages/update-elpa
+++ b/pkgs/applications/editors/emacs/elisp-packages/update-elpa
@@ -1,5 +1,6 @@
 #! /usr/bin/env nix-shell
 #! nix-shell --show-trace ./emacs2nix.nix -i bash
+# shellcheck shell=bash
 
 output="elpa-generated.nix"
 elpa-packages.sh --names $EMACS2NIX/names.nix -o "$output"
diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay
index 5879f4e3eab5..65283563b249 100755
--- a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay
+++ b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #! nix-shell -i bash -p curl nix coreutils
+# shellcheck shell=bash
 set -euxo pipefail
 
 # This script piggybacks on the automatic code generation done by the nix-community emacs overlay
diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-nongnu b/pkgs/applications/editors/emacs/elisp-packages/update-nongnu
index 9a4b20716c15..e8fd9d485ec5 100755
--- a/pkgs/applications/editors/emacs/elisp-packages/update-nongnu
+++ b/pkgs/applications/editors/emacs/elisp-packages/update-nongnu
@@ -1,5 +1,6 @@
 #! /usr/bin/env nix-shell
 #! nix-shell --show-trace ./emacs2nix.nix -i bash
+# shellcheck shell=bash
 
 output="nongnu-generated.nix"
 nongnu-packages.sh --names $EMACS2NIX/names.nix -o "$output"
