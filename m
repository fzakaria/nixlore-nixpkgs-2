From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] millet: 0.10.0 -> 0.10.1
Date: Sun, 04 Jun 2023 07:48:31 +0000
Message-ID: <235894.patch.71adbbc7f370@nixpkgs.nixlore.dev>
In-Reply-To: <235894@nixpkgs.nixlore.dev>
References: <235894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235894/commits/71adbbc7f370b6dc0f62253943f6946e745fa81d
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/azdavis/millet/compare/v0.10.0...v0.10.1

Changelog: https://github.com/azdavis/millet/raw/v0.10.1/docs/CHANGELOG.md
---
 .../tools/language-servers/millet/Cargo.lock  | 83 +++++++++++--------
 .../tools/language-servers/millet/default.nix |  4 +-
 2 files changed, 50 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/tools/language-servers/millet/Cargo.lock b/pkgs/development/tools/language-servers/millet/Cargo.lock
index 019f8a6005bc..b279fbe48d84 100644
--- a/pkgs/development/tools/language-servers/millet/Cargo.lock
+++ b/pkgs/development/tools/language-servers/millet/Cargo.lock
@@ -28,7 +28,7 @@ dependencies = [
 
 [[package]]
 name = "analysis"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "config",
  "diagnostic",
@@ -108,7 +108,7 @@ checksum = "baf1de4339761588bc0619e3cbc0120ee582ebb74b53b4efbf79117bd2da40fd"
 
 [[package]]
 name = "chain-map"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "fast-hash",
  "str-util",
@@ -121,7 +121,7 @@ source = "git+https://github.com/azdavis/language-util.git#13b015c6a11357b2b9a7e
 
 [[package]]
 name = "cm-syntax"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "lex-util",
  "paths",
@@ -138,9 +138,19 @@ dependencies = [
  "fast-hash",
 ]
 
+[[package]]
+name = "codespan-reporting"
+version = "0.11.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "3538270d33cc669650c4b093848450d380def10c331d38c768e34cac80576e6e"
+dependencies = [
+ "termcolor",
+ "unicode-width",
+]
+
 [[package]]
 name = "config"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "fast-hash",
  "serde",
@@ -385,7 +395,7 @@ dependencies = [
 
 [[package]]
 name = "input"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "cm-syntax",
  "config",
@@ -444,7 +454,7 @@ checksum = "1dabfe0d01e15fde0eba33b9de62475c59e681a47ce4ffe0534af2577a3f8524"
 
 [[package]]
 name = "lang-srv"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "analysis",
  "anyhow",
@@ -472,7 +482,7 @@ checksum = "e2abad23fbc42b3700f2f279844dc832adb2b2eb069b2df918f455c4e18cc646"
 
 [[package]]
 name = "lex-util"
-version = "0.10.0"
+version = "0.10.1"
 
 [[package]]
 name = "libc"
@@ -547,9 +557,10 @@ dependencies = [
 
 [[package]]
 name = "millet-cli"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "analysis",
+ "codespan-reporting",
  "config",
  "diagnostic",
  "env_logger",
@@ -558,11 +569,13 @@ dependencies = [
  "paths",
  "pico-args",
  "sml-naive-fmt",
+ "text-pos",
+ "text-size-util",
 ]
 
 [[package]]
 name = "millet-ls"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "anyhow",
  "env_logger",
@@ -591,7 +604,7 @@ dependencies = [
 
 [[package]]
 name = "mlb-hir"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "fast-hash",
  "paths",
@@ -602,7 +615,7 @@ dependencies = [
 
 [[package]]
 name = "mlb-statics"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "config",
  "diagnostic",
@@ -626,7 +639,7 @@ dependencies = [
 
 [[package]]
 name = "mlb-syntax"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "lex-util",
  "paths",
@@ -698,7 +711,7 @@ dependencies = [
 
 [[package]]
 name = "panic-hook"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "better-panic",
 ]
@@ -892,7 +905,7 @@ dependencies = [
 
 [[package]]
 name = "slash-var-path"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "fast-hash",
  "str-util",
@@ -900,14 +913,14 @@ dependencies = [
 
 [[package]]
 name = "sml-comment"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "sml-syntax",
 ]
 
 [[package]]
 name = "sml-dynamics"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "fast-hash",
  "fmt-util",
@@ -918,7 +931,7 @@ dependencies = [
 
 [[package]]
 name = "sml-dynamics-tests"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "config",
  "sml-dynamics",
@@ -933,7 +946,7 @@ dependencies = [
 
 [[package]]
 name = "sml-file-syntax"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "config",
  "elapsed",
@@ -947,7 +960,7 @@ dependencies = [
 
 [[package]]
 name = "sml-fixity"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "fast-hash",
  "once_cell",
@@ -956,7 +969,7 @@ dependencies = [
 
 [[package]]
 name = "sml-hir"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "la-arena",
  "sml-lab",
@@ -967,7 +980,7 @@ dependencies = [
 
 [[package]]
 name = "sml-hir-lower"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "config",
  "diagnostic",
@@ -981,14 +994,14 @@ dependencies = [
 
 [[package]]
 name = "sml-lab"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "str-util",
 ]
 
 [[package]]
 name = "sml-lex"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "diagnostic",
  "lex-util",
@@ -1002,7 +1015,7 @@ source = "git+https://github.com/azdavis/sml-libs.git#7ae671a607a143fd8529e34019
 
 [[package]]
 name = "sml-naive-fmt"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "fast-hash",
  "sml-comment",
@@ -1011,11 +1024,11 @@ dependencies = [
 
 [[package]]
 name = "sml-namespace"
-version = "0.10.0"
+version = "0.10.1"
 
 [[package]]
 name = "sml-parse"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "diagnostic",
  "event-parse",
@@ -1027,14 +1040,14 @@ dependencies = [
 
 [[package]]
 name = "sml-path"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "str-util",
 ]
 
 [[package]]
 name = "sml-scon"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "num-bigint",
  "num-traits",
@@ -1043,7 +1056,7 @@ dependencies = [
 
 [[package]]
 name = "sml-statics"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "chain-map",
  "config",
@@ -1065,7 +1078,7 @@ dependencies = [
 
 [[package]]
 name = "sml-statics-types"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "chain-map",
  "code-h2-md-map",
@@ -1082,7 +1095,7 @@ dependencies = [
 
 [[package]]
 name = "sml-symbol-kind"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "sml-namespace",
  "sml-statics-types",
@@ -1090,7 +1103,7 @@ dependencies = [
 
 [[package]]
 name = "sml-syntax"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "char-name",
  "code-h2-md-map",
@@ -1103,7 +1116,7 @@ dependencies = [
 
 [[package]]
 name = "sml-ty-var-scope"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "fast-hash",
  "sml-hir",
@@ -1171,7 +1184,7 @@ dependencies = [
 
 [[package]]
 name = "tests"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "analysis",
  "cm-syntax",
@@ -1505,7 +1518,7 @@ dependencies = [
 
 [[package]]
 name = "xtask"
-version = "0.10.0"
+version = "0.10.1"
 dependencies = [
  "anyhow",
  "flate2",
diff --git a/pkgs/development/tools/language-servers/millet/default.nix b/pkgs/development/tools/language-servers/millet/default.nix
index 662bdd93956d..f3942867b731 100644
--- a/pkgs/development/tools/language-servers/millet/default.nix
+++ b/pkgs/development/tools/language-servers/millet/default.nix
@@ -2,13 +2,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "millet";
-  version = "0.10.0";
+  version = "0.10.1";
 
   src = fetchFromGitHub {
     owner = "azdavis";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-QAXvkSGC7IydFXcWdrVf9QlMBlJVFDLNgfXu+P6yWlE=";
+    hash = "sha256-f5vftRc/hI0erXZiU+0HbNHPqNUUz6Df2+uIGsRu2+M=";
   };
 
   cargoLock = {
