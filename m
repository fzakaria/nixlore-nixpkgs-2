From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noto-fonts: use poetry2nix for python build dependencies
Date: Sun, 30 Aug 2020 23:32:44 +0000
Message-ID: <96706.patch.a6c5b58c723e@nixpkgs.nixlore.dev>
In-Reply-To: <96706@nixpkgs.nixlore.dev>
References: <96706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96706/commits/a6c5b58c723e45cc5342a6411245a91aa486ad1e
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python dependencies are only used during the build of the font
artifacts, so instead of having to manually package the transitive
dependency graph for every single update, let’s just use a poetry lock
file that can be bumped semi-automatically.
---
 pkgs/data/fonts/noto-fonts/default.nix    |  6 ++-
 pkgs/data/fonts/noto-fonts/poetry.lock    | 48 +++++++++++++++++++++++
 pkgs/data/fonts/noto-fonts/pyproject.toml | 11 ++++++
 3 files changed, 63 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/data/fonts/noto-fonts/poetry.lock
 create mode 100644 pkgs/data/fonts/noto-fonts/pyproject.toml

diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
index 40a6c8874393..02bde79fa3a3 100644
--- a/pkgs/data/fonts/noto-fonts/default.nix
+++ b/pkgs/data/fonts/noto-fonts/default.nix
@@ -12,6 +12,7 @@
 , which
 , imagemagick
 , zopfli
+, poetry2nix
 }:
 
 let
@@ -112,8 +113,9 @@ in
 
   noto-fonts-emoji = let
     version = "unstable-2020-08-20";
-    emojiPythonEnv =
-      python3.withPackages (p: with p; [ fonttools nototools ]);
+    emojiPythonEnv = poetry2nix.mkPoetryEnv {
+      projectDir = ./.;
+    };
   in stdenv.mkDerivation {
     pname = "noto-fonts-emoji";
     inherit version;
diff --git a/pkgs/data/fonts/noto-fonts/poetry.lock b/pkgs/data/fonts/noto-fonts/poetry.lock
new file mode 100644
index 000000000000..98b16d0c0a0a
--- /dev/null
+++ b/pkgs/data/fonts/noto-fonts/poetry.lock
@@ -0,0 +1,48 @@
+[[package]]
+category = "main"
+description = "Tools to manipulate font files"
+name = "fonttools"
+optional = false
+python-versions = ">=3.6"
+version = "4.14.0"
+
+[package.extras]
+all = ["fs (>=2.2.0,<3)", "lxml (>=4.0,<5)", "zopfli (>=0.1.4)", "lz4 (>=1.7.4.2)", "matplotlib", "sympy", "brotli (>=1.0.1)", "scipy", "brotlipy (>=0.7.0)", "munkres", "unicodedata2 (>=13.0.0)", "xattr"]
+graphite = ["lz4 (>=1.7.4.2)"]
+interpolatable = ["scipy", "munkres"]
+lxml = ["lxml (>=4.0,<5)"]
+plot = ["matplotlib"]
+symfont = ["sympy"]
+type1 = ["xattr"]
+ufo = ["fs (>=2.2.0,<3)"]
+unicode = ["unicodedata2 (>=13.0.0)"]
+woff = ["zopfli (>=0.1.4)", "brotli (>=1.0.1)", "brotlipy (>=0.7.0)"]
+
+[[package]]
+category = "main"
+description = "Noto font tools"
+name = "notofonttools"
+optional = false
+python-versions = ">=3.7"
+version = "0.2.11"
+
+[package.dependencies]
+fontTools = "*"
+
+[package.extras]
+shapediff = ["booleanoperations", "defcon", "pillow"]
+
+[metadata]
+content-hash = "2773d30b50571394428d2f7c11e873b5e69ec16ad934ebf1b68cdddefd5bcdaf"
+lock-version = "1.0"
+python-versions = "^3.8"
+
+[metadata.files]
+fonttools = [
+    {file = "fonttools-4.14.0-py3-none-any.whl", hash = "sha256:78a061adbc58ea2e7a6428866aca5f47e119920848fda3cc195e6e843263d390"},
+    {file = "fonttools-4.14.0.zip", hash = "sha256:65744b52eee9da4e6ece77e0f8be1f79ab75f30d0b161ce667e9e2e2ed00b0d1"},
+]
+notofonttools = [
+    {file = "notofonttools-0.2.11-py3-none-any.whl", hash = "sha256:a05ffb34df8600eb02f0df8a013429f4ca02393d138ca256fec78515d7e32d75"},
+    {file = "notofonttools-0.2.11.tar.gz", hash = "sha256:d6cf474d6a2859353901a1600165ed59e188667d4178e746bf37107b138955ac"},
+]
diff --git a/pkgs/data/fonts/noto-fonts/pyproject.toml b/pkgs/data/fonts/noto-fonts/pyproject.toml
new file mode 100644
index 000000000000..8a456ea1ce62
--- /dev/null
+++ b/pkgs/data/fonts/noto-fonts/pyproject.toml
@@ -0,0 +1,11 @@
+[tool.poetry]
+name = "noto-emoji"
+
+[tool.poetry.dependencies]
+python = "^3.8"
+notofonttools = ">=0.2.4"
+fonttools = "^4.14.0"
+
+[build-system]
+requires = ["poetry>=0.12"]
+build-backend = "poetry.masonry.api"
