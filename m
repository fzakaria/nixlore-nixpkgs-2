From: "Steve Purcell" <steve@sanityinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harlequin: init at v1.1.1
Date: Thu, 21 Sep 2023 15:27:37 +0000
Message-ID: <256516.patch.30bdb5579092@nixpkgs.nixlore.dev>
In-Reply-To: <256516@nixpkgs.nixlore.dev>
References: <256516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256516/commits/30bdb5579092a6572b44523c00cc9132811ce652
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harlequin/package.nix         | 24 +++++++++++++++++++
 pkgs/by-name/ha/harlequin/update.sh           | 16 +++++++++++++
 .../poetry2nix/overrides/build-systems.json   | 18 ++++++++++++++
 .../poetry2nix/overrides/default.nix          |  2 +-
 4 files changed, 59 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ha/harlequin/package.nix
 create mode 100755 pkgs/by-name/ha/harlequin/update.sh

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
new file mode 100644
index 000000000000..3d48227575a3
--- /dev/null
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -0,0 +1,24 @@
+{ lib, poetry2nix, fetchFromGitHub }:
+
+poetry2nix.mkPoetryApplication rec {
+  pname = "harlequin";
+  version = "1.1.1";
+  projectDir = src;
+
+  src = fetchFromGitHub {
+    owner = "tconbeer";
+    repo = "harlequin";
+    rev = "v${version}";
+    hash = "sha256-JxTcUiytDXK8Ozx8lmy/ypXIL3zW8GK+xaec7XMmnfE=";
+  };
+
+  passthru.updateScript = ./update.sh;
+
+  meta = with lib; {
+    homepage = "https://github.com/tconbeer/harlequin";
+    description = "The DuckDB IDE for your terminal";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sanityinc ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/ha/harlequin/update.sh b/pkgs/by-name/ha/harlequin/update.sh
new file mode 100755
index 000000000000..3b5a0d555ec0
--- /dev/null
+++ b/pkgs/by-name/ha/harlequin/update.sh
@@ -0,0 +1,16 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts curl jq coreutils
+
+set -euo pipefail
+
+owner=tconbeer
+repo=harlequin
+latestVersion=$(curl "https://api.github.com/repos/$owner/$repo/releases/latest" | jq -r '.tag_name' | sed 's/^v//')
+currentVersion=$(nix-instantiate --eval --expr 'with import ./package.nix {}; harlequin.version' | tr -d '"')
+
+if [[ "$currentVersion" == "$latestVersion" ]]; then
+    # Skip update when already on the latest version.
+    exit 0
+fi
+
+update-source-version harlequin "$latestVersion"
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json
index 04174d1c4354..0c576662c16e 100644
--- a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json
+++ b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json
@@ -16510,6 +16510,9 @@
   "shamir-mnemonic": [
     "setuptools"
   ],
+  "shandy-sqlfmt": [
+    "poetry-core"
+  ],
   "shap": [
     "setuptools"
   ],
@@ -17890,6 +17893,18 @@
     "poetry-core",
     "setuptools"
   ],
+  "textual-dev": [
+    "poetry-core",
+    "setuptools"
+  ],
+  "textual-textarea": [
+    "poetry-core",
+    "setuptools"
+  ],
+  "textual-fastdatatable": [
+    "poetry-core",
+    "setuptools"
+  ],
   "textwrap3": [
     "setuptools"
   ],
@@ -18247,6 +18262,9 @@
   "trectools": [
     "setuptools"
   ],
+  "tree-sitter": [
+    "setuptools"
+  ],
   "treelog": [
     "setuptools"
   ],
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix
index d96d920c7094..6a04deea33c0 100644
--- a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix
+++ b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix
@@ -585,7 +585,7 @@ lib.composeManyExtensions [
 
       duckdb = super.duckdb.overridePythonAttrs (old: {
         postPatch = lib.optionalString (!(old.src.isWheel or false)) ''
-          cd tools/pythonpkg
+          ${lib.optionalString (lib.versionOlder old.version "0.8") "cd tools/pythonpkg"}
 
           substituteInPlace setup.py \
             --replace 'multiprocessing.cpu_count()' "$NIX_BUILD_CORES" \
