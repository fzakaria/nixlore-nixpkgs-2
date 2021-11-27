From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] [skip editorconfig] rfc101:
Date: Sat, 27 Nov 2021 19:37:09 +0000
Message-ID: <147623.patch.35bcb4d61830@nixpkgs.nixlore.dev>
In-Reply-To: <147623@nixpkgs.nixlore.dev>
References: <147623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147623/commits/35bcb4d618306c13b225e6e1b82475efe02cf293
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add treefmt and enable nixpkgs-fmt
- add maintainers/scripts/nixpkgs-fmt.sh
- add .git-blame-ignore-revs
---
 .git-blame-ignore-revs             | 11 +++++++++++
 maintainers/scripts/nixpkgs-fmt.sh | 17 +++++++++++++++++
 treefmt.toml                       |  7 +++++++
 3 files changed, 35 insertions(+)
 create mode 100644 .git-blame-ignore-revs
 create mode 100755 maintainers/scripts/nixpkgs-fmt.sh
 create mode 100644 treefmt.toml

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
new file mode 100644
index 000000000000..4ca4206abeaf
--- /dev/null
+++ b/.git-blame-ignore-revs
@@ -0,0 +1,11 @@
+# List of revs that can be ignored for git blame with --ignore-revs-file
+#
+# Examples:
+# - command-line invocation:
+# git blame --ignore-revs-file .git-blame-ignore-revs example.nix
+# - through git config:
+# git config blame.ignoreRevsFile .git-blame-ignore-revs
+#
+# https://git-scm.com/docs/git-blame#Documentation/git-blame.txt---ignore-revs-fileltfilegt
+
+# List of treefmt runs revs:
diff --git a/maintainers/scripts/nixpkgs-fmt.sh b/maintainers/scripts/nixpkgs-fmt.sh
new file mode 100755
index 000000000000..cec982006aeb
--- /dev/null
+++ b/maintainers/scripts/nixpkgs-fmt.sh
@@ -0,0 +1,17 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -I nixpkgs=. -i bash -p treefmt nixpkgs-fmt nixfmt
+
+################################################################################
+# nixpkgs-fmt.sh                                                               #
+################################################################################
+# This script "formats" Nixpkgs.                                               #
+#                                                                              #
+################################################################################
+
+format_tree() {
+    treefmt
+}
+
+format_tree
+
+exit 0
diff --git a/treefmt.toml b/treefmt.toml
new file mode 100644
index 000000000000..cfc0e0ba1298
--- /dev/null
+++ b/treefmt.toml
@@ -0,0 +1,7 @@
+[formatter.nix]
+command = "nixpkgs-fmt"
+includes = ["*.nix"]
+excludes = [
+  "pkgs/development/r-modules/*.nix",
+  "pkgs/development/haskell-modules/hackage-packages.nix",
+]
