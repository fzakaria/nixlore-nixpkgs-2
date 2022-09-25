From: "Sheldon Neuberger" <sneuberger@snapchat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: improve update_installed_exts.sh
Date: Sun, 25 Sep 2022 02:44:49 +0000
Message-ID: <192849.patch.bc9118507cf7@nixpkgs.nixlore.dev>
In-Reply-To: <192849@nixpkgs.nixlore.dev>
References: <192849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192849/commits/bc9118507cf7ae9a4ea6a78937ee901c931744fc
X-GitHub-Login: sheldonneuberger-sc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Redirect stderr, because some vscode wrappers (like nixpkgs'
  vscodeEnv) will print info that breaks this script.
- Add EXCLUDE param to exclude some extensions from being updated, which
  is useful for installed extensions that aren't in the marketplace.
---
 .../extensions/update_installed_exts.sh       | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh b/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh
index 6fff7454493a..935da4abb6d6 100755
--- a/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh
+++ b/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh
@@ -3,7 +3,11 @@
 # shellcheck shell=bash
 set -eu -o pipefail
 
-# can be added to your configuration with the following command and snippet:
+# Optional EXCLUDE env var can be set to a string with a space-separated list
+# of extensions to exclude from the output, e.g.:
+# $ EXCLUDE="pub1.foo pub2.bar" ./update_installed_exts.sh
+#
+# Can be added to your configuration with the following command and snippet:
 # $ ./pkgs/applications/editors/vscode/extensions/update_installed_exts.sh > extensions.nix
 #
 # packages = with pkgs;
@@ -78,13 +82,16 @@ trap clean_up SIGINT
 # Begin the printing of the nix expression that will house the list of extensions.
 printf '{ extensions = [\n'
 
-# Note that we are only looking to update extensions that are already installed.
-for i in $($CODE --list-extensions)
+# Note that we are only looking to update extensions that are already
+# installed. Some vscode wrappers will output info to stderr so we ignore that.
+for i in $($CODE --list-extensions 2> /dev/null)
 do
-    OWNER=$(echo "$i" | cut -d. -f1)
-    EXT=$(echo "$i" | cut -d. -f2)
+    if ! echo "${EXCLUDE:-}" | grep -w -q $i; then
+        OWNER=$(echo "$i" | cut -d. -f1)
+        EXT=$(echo "$i" | cut -d. -f2)
 
-    get_vsixpkg "$OWNER" "$EXT"
+        get_vsixpkg "$OWNER" "$EXT"
+    fi
 done
 # Close off the nix expression.
 printf '];\n}'
