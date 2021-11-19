From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] vscode-extensions: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:01 +0000
Message-ID: <146601.patch.6141dd14f064@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/6141dd14f0643e33d6d6e0106d56bfa9fe55b18b
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 .../vscode/extensions/ms-vscode.cpptools/missing_elf_deps.sh    | 1 +
 .../vscode/extensions/ms-vscode.cpptools/update_helper.sh       | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/missing_elf_deps.sh b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/missing_elf_deps.sh
index e282e126f83b..0c30026197b7 100755
--- a/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/missing_elf_deps.sh
+++ b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/missing_elf_deps.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #! nix-shell -p coreutils -i bash
+# shellcheck shell=bash
 
 scriptDir=$(cd "`dirname "$0"`"; pwd)
 echo "scriptDir='$scriptDir'"
diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/update_helper.sh b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/update_helper.sh
index 76bb4bfde053..bd13586a349c 100755
--- a/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/update_helper.sh
+++ b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/update_helper.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #! nix-shell -p coreutils -p jq -p unzip -i bash
+# shellcheck shell=bash
 set -euo pipefail
 
 #
@@ -158,4 +159,3 @@ print_nix_version_clangtools
 echo
 echo "------------- Nix mono ---------------"
 print_nix_version_mono
-
