From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] scripts: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:22 +0000
Message-ID: <146601.patch.2aeee0c89e15@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/2aeee0c89e15530c61b194ea8b8dfb63810e14d7
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 maintainers/scripts/check-maintainer-github-handles.sh | 1 +
 maintainers/scripts/fetch-kde-qt.sh                    | 1 +
 maintainers/scripts/nix-diff.sh                        | 1 +
 maintainers/scripts/update-redirected-urls.sh          | 1 +
 4 files changed, 4 insertions(+)

diff --git a/maintainers/scripts/check-maintainer-github-handles.sh b/maintainers/scripts/check-maintainer-github-handles.sh
index a5555ca9e909..8bace27ab64a 100755
--- a/maintainers/scripts/check-maintainer-github-handles.sh
+++ b/maintainers/scripts/check-maintainer-github-handles.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p jq parallel
+# shellcheck shell=bash
 
 # Example how to work with the `lib.maintainers` attrset.
 # Can be used to check whether all user handles are still valid.
diff --git a/maintainers/scripts/fetch-kde-qt.sh b/maintainers/scripts/fetch-kde-qt.sh
index d96178b61d7b..2e0e13580905 100755
--- a/maintainers/scripts/fetch-kde-qt.sh
+++ b/maintainers/scripts/fetch-kde-qt.sh
@@ -1,5 +1,6 @@
 #! /usr/bin/env nix-shell
 #! nix-shell -i bash -p coreutils findutils gnused nix wget
+# shellcheck shell=bash
 
 set -efuo pipefail
 export LC_COLLATE=C # fix sort order
diff --git a/maintainers/scripts/nix-diff.sh b/maintainers/scripts/nix-diff.sh
index 0c65e29cf435..4e2e0b36594d 100755
--- a/maintainers/scripts/nix-diff.sh
+++ b/maintainers/scripts/nix-diff.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #! nix-shell -i bash -p coreutils gnugrep gnused
+# shellcheck shell=bash
 
 ################################################################################
 # nix-diff.sh                                                                  #
diff --git a/maintainers/scripts/update-redirected-urls.sh b/maintainers/scripts/update-redirected-urls.sh
index 5ffa9aca5f68..931a04da7190 100755
--- a/maintainers/scripts/update-redirected-urls.sh
+++ b/maintainers/scripts/update-redirected-urls.sh
@@ -1,5 +1,6 @@
 #! /usr/bin/env nix-shell
 #! nix-shell -p bash curl ripgrep jq -i bash
+# shellcheck shell=bash
 
 set -euxo pipefail
 
