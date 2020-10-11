From: "Gabor Greif" <gabor@dfinity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Some tweaks
Date: Sun, 11 Oct 2020 23:26:32 +0000
Message-ID: <100282.patch.b517ca5ce1b4@nixpkgs.nixlore.dev>
In-Reply-To: <100282@nixpkgs.nixlore.dev>
References: <100282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100282/commits/b517ca5ce1b409653210f847dfaca42c5bc7fe08
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/update_installed_exts.sh | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/update_installed_exts.sh b/pkgs/misc/vscode-extensions/update_installed_exts.sh
index fdbc14fb2642..f5ac9abda9c3 100755
--- a/pkgs/misc/vscode-extensions/update_installed_exts.sh
+++ b/pkgs/misc/vscode-extensions/update_installed_exts.sh
@@ -8,7 +8,7 @@ function fail() {
     exit 1
 }
 
-# Helper to clean up after ourself if we're killed by SIGINT
+# Helper to clean up after ourselves if we're killed by SIGINT.
 function clean_up() {
     TDIR="${TMPDIR:-/tmp}"
     echo "Script killed, cleaning up tmpdirs: $TDIR/vscode_exts_*" >&2
@@ -18,7 +18,7 @@ function clean_up() {
 function get_vsixpkg() {
     N="$1.$2"
 
-    # Create a tempdir for the extension download
+    # Create a tempdir for the extension download.
     EXTTMP=$(mktemp -d -t vscode_exts_XXXXXXXX)
 
     URL="https://$1.gallery.vsassets.io/_apis/public/gallery/publisher/$1/extension/$2/latest/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage"
@@ -32,7 +32,7 @@ function get_vsixpkg() {
 
     # Clean up.
     rm -Rf "$EXTTMP"
-    # I don't like 'rm -Rf' lurking in my scripts but this seems appropriate
+    # I don't like 'rm -Rf' lurking in my scripts but this seems appropriate.
 
     cat <<-EOF
   {
@@ -44,7 +44,7 @@ function get_vsixpkg() {
 EOF
 }
 
-# See if can find our code binary somewhere.
+# See if we can find our code binary somewhere.
 if [ $# -ne 0 ]; then
     CODE=$1
 else
