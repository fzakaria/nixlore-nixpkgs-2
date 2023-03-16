From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers/scripts/instantiate-constitutents.sh: init
Date: Thu, 16 Mar 2023 20:45:46 +0000
Message-ID: <221540.patch.cd2faa03eab6@nixpkgs.nixlore.dev>
In-Reply-To: <221540@nixpkgs.nixlore.dev>
References: <221540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221540/commits/cd2faa03eab6d2daf168c15b800ce593007be152
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds a script which lets you "do what Hydra does" using
only `nix`.  See the comment at the top of the file for sample
usage.

This script relies on `make -j` to run large numbers of
`nix-instantiate`s in parallel.  You'll need to tune the `-j` value
appropriately for your machine's core/memory balance.  On my 32-core
opteron machines I find that -j64 keeps all the cores busy, using
about 18GB of memory (~250MB per `nix-instance`).

Co-authored-by: Bernardo Meurer <bernardo@meurer.org>
---
 .../scripts/instantiate-constitutents.sh      | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100755 maintainers/scripts/instantiate-constitutents.sh

diff --git a/maintainers/scripts/instantiate-constitutents.sh b/maintainers/scripts/instantiate-constitutents.sh
new file mode 100755
index 000000000000..e021f919adfe
--- /dev/null
+++ b/maintainers/scripts/instantiate-constitutents.sh
@@ -0,0 +1,44 @@
+#!/usr/bin/env bash
+set -euo pipefail
+# Dumps a Makefile which can be used to instantiate the derivations that Hydra will evaluate
+
+# Usage:
+#  $1   = nix expression to `import`, such as <nixpkgs/nixos/release-small.nix>
+#  $2   = attribute within $1, which should be a Hydra job attrset (i.e. has a .constituents attribute)
+#  $3   = additional arguments for nix-instantiate, such as 'system = "aarch64-linux";'
+
+# Example:
+#   make -j32 -f <(instantiate-constitutents.sh '<nixpkgs/nixos/release-small.nix>' tested 'supportedSystems = ["x86_64-linux"];')
+
+if [ ! "$#" -eq 3 ]; then
+    cat << EOF
+    This script expects three arguments:
+    1. A nix expression to instantiate (e.g. `<nixpkgs/nixos/release-small.nix>`)
+    2. The name of the Hydra jobset attr within (1) (e.g. `tested`)
+    3. Additional args to `nix-instantiate` (e.g. `system = ["aarch64-linux"]'`
+
+    Example usage:
+    $ make -j32 -f <(instantiate-constitutents.sh '<nixpkgs/nixos/release-small.nix>' tested 'supportedSystems = ["x86_64-linux"];')
+EOF
+    exit 1
+fi
+DEST="$(mktemp -d)"
+echo "drv files will be written to $DEST" 1>&2
+IMPORT="$1"
+TOPLEVEL_ATTR="$2"
+ARGS="$3"
+
+readonly DEST IMPORT TOPLEVEL_ATTR ARGS
+
+echo "default: build"
+ATTRS=$(nix eval --raw --impure --expr "let lib = import <nixpkgs/lib>; in lib.concatStringsSep \"\\n\" (with import $IMPORT {$ARGS}; $TOPLEVEL_ATTR.constituents)")
+for ATTR in $ATTRS; do
+    cat << EOF
+$DEST/$ATTR:; @nix-instantiate --expr '(import $IMPORT {$ARGS}).$ATTR' --add-root $DEST/$ATTR
+drvs: $DEST/$ATTR
+build: $DEST/$ATTR
+DRVS += $DEST/$ATTR
+EOF
+done
+
+echo "build:; nix build -L \$\$(readlink -f $DEST/*)"
