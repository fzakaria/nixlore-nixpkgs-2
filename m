From: "Florian Beeres" <yuuki@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] misc/vscode-extensions: improve scripts for updating extensions
Date: Tue, 16 Feb 2021 09:06:05 +0000
Message-ID: <113280.patch.c58e9d3590b9@nixpkgs.nixlore.dev>
In-Reply-To: <113280@nixpkgs.nixlore.dev>
References: <113280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113280/commits/c58e9d3590b996fa3da4e961ce481a7f43845826
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current update_installed_exts.sh always assumes that you're trying
update all installed extensions. That makes it hard to use the
get_vsixpkg function in a different setting.

This commit removes listing extensions, since it's trivial for a user to
run `code --list-extensions` but keeps and modifies the update script,
so it's more flexible.

Documentation was added to explain how the script works and explain VSC
in Nix(OS) in general.

The actual code is mostly the same.
---
 .github/CODEOWNERS                            |   3 +-
 doc/languages-frameworks/index.xml            |   1 +
 doc/languages-frameworks/vscode.section.md    | 137 ++++++++++++++++++
 pkgs/misc/vscode-extensions/update_exts.sh    |  62 ++++++++
 .../update_installed_exts.sh                  |  74 ----------
 5 files changed, 202 insertions(+), 75 deletions(-)
 create mode 100644 doc/languages-frameworks/vscode.section.md
 create mode 100755 pkgs/misc/vscode-extensions/update_exts.sh
 delete mode 100755 pkgs/misc/vscode-extensions/update_installed_exts.sh

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 7d0681a720c5..5d9e038736b7 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -186,8 +186,9 @@
 # VimPlugins
 /pkgs/misc/vim-plugins         @jonringer @softinio
 
-# VsCode Extensions
+# VSCode extensions, and documentation
 /pkgs/misc/vscode-extensions   @jonringer
+/doc/languages-frameworks/vscode.section.md @cideM
 
 # Prometheus exporter modules and tests
 /nixos/modules/services/monitoring/prometheus/exporters.nix  @WilliButz
diff --git a/doc/languages-frameworks/index.xml b/doc/languages-frameworks/index.xml
index 4d07d2b524d7..8ec4f6aa8532 100644
--- a/doc/languages-frameworks/index.xml
+++ b/doc/languages-frameworks/index.xml
@@ -32,4 +32,5 @@
  <xi:include href="texlive.section.xml" />
  <xi:include href="titanium.section.xml" />
  <xi:include href="vim.section.xml" />
+ <xi:include href="vscode.section.xml" />
 </chapter>
diff --git a/doc/languages-frameworks/vscode.section.md b/doc/languages-frameworks/vscode.section.md
new file mode 100644
index 000000000000..83933029c498
--- /dev/null
+++ b/doc/languages-frameworks/vscode.section.md
@@ -0,0 +1,137 @@
+# Visual Studio Code {#visual-studio-code}
+
+_For the free distribution Visual Studio Code (VSC) without MS branding/telemetry see [vscodium](https://nixos.wiki/wiki/VSCodium)_
+
+To install VSC just add it to `systemPackages`:
+
+```nix
+{ environment.systemPackages = with pkgs; [ vscode ]; }
+```
+
+You can also install it through [Home Manager](https://nix-community.github.io/home-manager/options.html#opt-programs.vscode.enable):
+
+```nix
+{ programs.vscode.enable = true; }
+```
+
+## Installing Extensions Through Nix
+
+There are two ways of installing VSC extensions through Nix, and you'll typically use both. The first is to install them as [Nix packages](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&query=vscode-extensions). This is especially important for extensions that require external dependencies, such as `vsliveshare`. The second is to install them directly from the VSC marketplace, in the form of a list of attribute sets. The resulting list of extensions can be passed to both `vscodeExtensions` and the `extensions` option from HM. It's recommended to use `vscodeExtensions` though, since the HM option uses an older method of handling extensions, which is not as reliable (see this [issue](https://github.com/nix-community/home-manager/issues/1260)).
+
+The snippet below shows how both types of extensions can easily be combined:
+
+```nix
+let
+  extensions = (with pkgs.vscode-extensions; [
+    bbenoist.Nix
+  ]) ++ pkgs.vscode-utils.extensionsFromVscodeMarketplace [{
+    name = "remote-ssh-edit";
+    publisher = "ms-vscode-remote";
+    version = "0.47.2";
+    sha256 = "1hp6gjh4xp2m1xlm1jsdzxw9d8frkiidhph6nvl24d0h8z34w49g";
+  }];
+  my-vscode = pkgs.vscode-with-extensions.override {
+    vscodeExtensions = extensions;
+  };
+in
+{
+  environment.systemPackages = [
+    my-vscode
+  ];
+}
+```
+
+### Obtaining Marketplace Attribute Sets
+
+The script at `https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/vscode.nix` makes updating marketplace extensions much more convenient. It takes a list of extensions on STDIN and attribute sets that you can paste into your Nix code. Here's how you can **generate Nix objects for all currently installed VSC extensions** if you want to painlessly migrate from installing extensions through VSC to having them managed by Nix.
+
+```shell
+$ code-insiders --list-extensions | pkgs/misc/vscode-extensions/update_exts.sh
+these paths will be fetched (2.18 MiB download, 11.21 MiB unpacked):
+  ...output omitted
+  {
+    name = "vscode-sql-formatter";
+    publisher = "adpyke";
+    version = "1.4.4";
+    sha256 = "06q78hnq76mdkhsfpym2w23wg9wcpikpfgz07mxk1vnm9h3jm2l3";
+  }
+  {
+    name = "vscode-theme-onelight";
+    publisher = "akamud";
+    version = "2.2.3";
+    sha256 = "1mzd77sv6lb6kfv5fvdvzggs488q553cf752byrml981ys9r7khz";
+  }
+```
+
+You can also generate objects based on whichever extension names you pass in, which is great for updating individual extensions already managed through Nix, or installing new extensions.
+
+```shell
+$ echo 'ms-toolsai.jupyter' | pkgs/misc/vscode-extensions/update_exts.sh
+{
+  name = "jupyter";
+  publisher = "ms-toolsai";
+  version = "2021.3.600686576";
+  sha256 = "1nxcq1an3lqidfgfnadwa5nbx491vwynpf63bpf8b44b3f6h3f4n";
+}
+```
+
+## Installing Extensions Through The VSC UI
+
+You can also install extensions imperatively through the VSC UI, just like you would without Nix. The downside is that it typically doesn't work for extensions that ship pre-compiled binaries, such as `vsliveshare`. But, starting with NixOS 21.05, there are two new VSC variations, `vscode-fhs` and `vscodium-fhs`, which make it a lot easier to use the VSC UI to install extensions on a NixOS system. Both `*-fhs` variations utilize `buildFHSUserEnv` to launch the editor inside of a FHS compliant environment. This reintroduces directories such as /bin, /lib/, and /usr, which allows for extensions which ship pre-compiled binaries to work with little to no additional nixification.
+
+NixOS:
+
+```nix
+{ environment.systemPackages = with pkgs; [ vscode-fhs ]; }
+```
+
+HM:
+
+```nix
+{
+  programs.vscode.enable = true;
+  # Add extension specific dependencies
+  programs.vscode.package = pkgs.vscode-fhsWithPackages (ps: with ps; [ rustup zlib ]);
+}
+```
+
+## Insiders
+
+You can pass an `isInsiders` argument to the [VSC derivation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/vscode.nix). This **only changes the name of the resulting command** and doesn't actually install the insiders version. Which version is installed depends entirely on the URL from which VSC is downloaded, most importantly the version included in the URL string. This version is hardcoded in the derivation, but you can override it.
+
+```nix
+{ pkgs, config, ... }:
+let
+  version = "latest";
+
+  latest = (pkgs.vscode.override {
+    isInsiders = true;
+  }).overrideAttrs
+    (_: rec {
+      src = builtins.fetchurl {
+        name = "VSCode_${version}_${plat}.${archive_fmt}";
+        url = "https://vscode-update.azurewebsites.net/${version}/${plat}/insider";
+        sha256 = "16qlgqfpz7pn52dw6r3xav4ly7rpl5lwck94vdpvzgld1ja9rpm0";
+      };
+    });
+
+  finalPackage = (pkgs.vscode-with-extensions.override {
+    vscode = latest;
+    vscodeExtensions = with pkgs.vscode-extensions; [ ms-vsliveshare.vsliveshare ];
+  }).overrideAttrs (old: {
+    inherit (latest) pname version;
+  });
+in
+{
+  environment.systemPackages = [
+    finalPackage
+  ];
+}
+```
+
+## VSC and Nix Shell
+
+If you use Nix shells to create custom environments on a per project basis, you'll have to adjust your VSC workflow a little bit. There are two options for making sure that VSC uses the custom Nix environment and has access to whichever commands you've added.
+
+- Start VSC from a running Nix shell: `code-insiders .`
+- Use the [`nix-env-selector` extension](https://github.com/arrterian/nix-env-selector)
diff --git a/pkgs/misc/vscode-extensions/update_exts.sh b/pkgs/misc/vscode-extensions/update_exts.sh
new file mode 100755
index 000000000000..dfaba8e24641
--- /dev/null
+++ b/pkgs/misc/vscode-extensions/update_exts.sh
@@ -0,0 +1,62 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i bash -p curl jq unzip
+set -eu -o pipefail
+
+# This script reads Visual Studio Code extension (VSC) names from STDIN and prints
+# Nix syntax with the correct and updated versions and shas.
+#
+# Examples:
+#
+# $ echo 'ms-toolsai.jupyter' | ./update_exts.sh
+#   {
+#     name = "jupyter";
+#     publisher = "ms-toolsai";
+#     version = "2020.12.414227025";
+#     sha256 = "1zv5p37qsmp2ycdaizb987b3jw45604vakasrggqk36wkhb4bn1v";
+#   }
+#
+# $ code-insiders --list-extensions | ./update_exts.sh
+# ...lots of output as shown above
+
+# Helper to just fail with a message and non-zero exit code.
+function fail() {
+    echo "$1" >&2
+    exit 1
+}
+
+# Helper to clean up after ourselves if we're killed by SIGINT.
+function clean_up() {
+    TDIR="${TMPDIR:-/tmp}"
+    echo "Script killed, cleaning up tmpdirs: $TDIR/vscode_exts_*" >&2
+    rm -Rf "$TDIR/vscode_exts_*"
+}
+
+while IFS=$'\n' read -r line; do
+  OWNER=$(echo "$line" | cut -d. -f1)
+  EXT=$(echo "$line" | cut -d. -f2)
+
+  # Create a tempdir for the extension download.
+  EXTTMP=$(mktemp -d -t vscode_exts_XXXXXXXX)
+
+  URL="https://$OWNER.gallery.vsassets.io/_apis/public/gallery/publisher/$OWNER/extension/$EXT/latest/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage"
+
+  # Quietly but delicately curl down the file, blowing up at the first sign of trouble.
+  curl --silent --show-error --fail -X GET -o "$EXTTMP/$line.zip" "$URL"
+  # Unpack the file we need to stdout then pull out the version
+  VER=$(jq -r '.version' <(unzip -qc "$EXTTMP/$line.zip" "extension/package.json"))
+  # Calculate the SHA
+  SHA=$(nix-hash --flat --base32 --type sha256 "$EXTTMP/$line.zip")
+
+  # Clean up.
+  rm -Rf "$EXTTMP"
+  # I don't like 'rm -Rf' lurking in my scripts but this seems appropriate.
+
+  cat <<-EOF
+{
+  name = "$EXT";
+  publisher = "$OWNER";
+  version = "$VER";
+  sha256 = "$SHA";
+}
+EOF
+done
diff --git a/pkgs/misc/vscode-extensions/update_installed_exts.sh b/pkgs/misc/vscode-extensions/update_installed_exts.sh
deleted file mode 100755
index 659ed8da791e..000000000000
--- a/pkgs/misc/vscode-extensions/update_installed_exts.sh
+++ /dev/null
@@ -1,74 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i bash -p curl jq unzip
-set -eu -o pipefail
-
-# Helper to just fail with a message and non-zero exit code.
-function fail() {
-    echo "$1" >&2
-    exit 1
-}
-
-# Helper to clean up after ourselves if we're killed by SIGINT.
-function clean_up() {
-    TDIR="${TMPDIR:-/tmp}"
-    echo "Script killed, cleaning up tmpdirs: $TDIR/vscode_exts_*" >&2
-    rm -Rf "$TDIR/vscode_exts_*"
-}
-
-function get_vsixpkg() {
-    N="$1.$2"
-
-    # Create a tempdir for the extension download.
-    EXTTMP=$(mktemp -d -t vscode_exts_XXXXXXXX)
-
-    URL="https://$1.gallery.vsassets.io/_apis/public/gallery/publisher/$1/extension/$2/latest/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage"
-
-    # Quietly but delicately curl down the file, blowing up at the first sign of trouble.
-    curl --silent --show-error --fail -X GET -o "$EXTTMP/$N.zip" "$URL"
-    # Unpack the file we need to stdout then pull out the version
-    VER=$(jq -r '.version' <(unzip -qc "$EXTTMP/$N.zip" "extension/package.json"))
-    # Calculate the SHA
-    SHA=$(nix-hash --flat --base32 --type sha256 "$EXTTMP/$N.zip")
-
-    # Clean up.
-    rm -Rf "$EXTTMP"
-    # I don't like 'rm -Rf' lurking in my scripts but this seems appropriate.
-
-    cat <<-EOF
-  {
-    name = "$2";
-    publisher = "$1";
-    version = "$VER";
-    sha256 = "$SHA";
-  }
-EOF
-}
-
-# See if we can find our `code` binary somewhere.
-if [ $# -ne 0 ]; then
-    CODE=$1
-else
-    CODE=$(command -v code)
-fi
-
-if [ -z "$CODE" ]; then
-    # Not much point continuing.
-    fail "VSCode executable not found"
-fi
-
-# Try to be a good citizen and clean up after ourselves if we're killed.
-trap clean_up SIGINT
-
-# Begin the printing of the nix expression that will house the list of extensions.
-printf '{ extensions = [\n'
-
-# Note that we are only looking to update extensions that are already installed.
-for i in $($CODE --list-extensions)
-do
-    OWNER=$(echo "$i" | cut -d. -f1)
-    EXT=$(echo "$i" | cut -d. -f2)
-
-    get_vsixpkg "$OWNER" "$EXT"
-done
-# Close off the nix expression.
-printf '];\n}'
