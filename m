From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] millet: 0.9.8 -> 0.10.0
Date: Wed, 31 May 2023 05:40:41 +0000
Message-ID: <235129.patch.92de5c308013@nixpkgs.nixlore.dev>
In-Reply-To: <235129@nixpkgs.nixlore.dev>
References: <235129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235129/commits/92de5c308013b0f20bad474da5b0195e142c48c3
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/azdavis/millet/compare/v0.9.8...v0.10.0

Changelog: https://github.com/azdavis/millet/raw/v0.10.0/docs/CHANGELOG.md
---
 .../tools/language-servers/millet/Cargo.lock  | 78 +++++++++++--------
 .../tools/language-servers/millet/default.nix |  4 +-
 2 files changed, 46 insertions(+), 36 deletions(-)

diff --git a/pkgs/development/tools/language-servers/millet/Cargo.lock b/pkgs/development/tools/language-servers/millet/Cargo.lock
index 69520391f888..019f8a6005bc 100644
--- a/pkgs/development/tools/language-servers/millet/Cargo.lock
+++ b/pkgs/development/tools/language-servers/millet/Cargo.lock
@@ -28,7 +28,7 @@ dependencies = [
 
 [[package]]
 name = "analysis"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "config",
  "diagnostic",
@@ -44,6 +44,7 @@ dependencies = [
  "sml-namespace",
  "sml-statics",
  "sml-statics-types",
+ "sml-symbol-kind",
  "sml-syntax",
  "str-util",
  "text-pos",
@@ -107,7 +108,7 @@ checksum = "baf1de4339761588bc0619e3cbc0120ee582ebb74b53b4efbf79117bd2da40fd"
 
 [[package]]
 name = "chain-map"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "fast-hash",
  "str-util",
@@ -120,7 +121,7 @@ source = "git+https://github.com/azdavis/language-util.git#13b015c6a11357b2b9a7e
 
 [[package]]
 name = "cm-syntax"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "lex-util",
  "paths",
@@ -139,7 +140,7 @@ dependencies = [
 
 [[package]]
 name = "config"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "fast-hash",
  "serde",
@@ -384,7 +385,7 @@ dependencies = [
 
 [[package]]
 name = "input"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "cm-syntax",
  "config",
@@ -443,7 +444,7 @@ checksum = "1dabfe0d01e15fde0eba33b9de62475c59e681a47ce4ffe0534af2577a3f8524"
 
 [[package]]
 name = "lang-srv"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "analysis",
  "anyhow",
@@ -471,7 +472,7 @@ checksum = "e2abad23fbc42b3700f2f279844dc832adb2b2eb069b2df918f455c4e18cc646"
 
 [[package]]
 name = "lex-util"
-version = "0.9.8"
+version = "0.10.0"
 
 [[package]]
 name = "libc"
@@ -546,7 +547,7 @@ dependencies = [
 
 [[package]]
 name = "millet-cli"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "analysis",
  "config",
@@ -561,7 +562,7 @@ dependencies = [
 
 [[package]]
 name = "millet-ls"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "anyhow",
  "env_logger",
@@ -590,7 +591,7 @@ dependencies = [
 
 [[package]]
 name = "mlb-hir"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "fast-hash",
  "paths",
@@ -601,7 +602,7 @@ dependencies = [
 
 [[package]]
 name = "mlb-statics"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "config",
  "diagnostic",
@@ -625,7 +626,7 @@ dependencies = [
 
 [[package]]
 name = "mlb-syntax"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "lex-util",
  "paths",
@@ -697,7 +698,7 @@ dependencies = [
 
 [[package]]
 name = "panic-hook"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "better-panic",
 ]
@@ -891,7 +892,7 @@ dependencies = [
 
 [[package]]
 name = "slash-var-path"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "fast-hash",
  "str-util",
@@ -899,14 +900,14 @@ dependencies = [
 
 [[package]]
 name = "sml-comment"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "sml-syntax",
 ]
 
 [[package]]
 name = "sml-dynamics"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "fast-hash",
  "fmt-util",
@@ -917,7 +918,7 @@ dependencies = [
 
 [[package]]
 name = "sml-dynamics-tests"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "config",
  "sml-dynamics",
@@ -932,7 +933,7 @@ dependencies = [
 
 [[package]]
 name = "sml-file-syntax"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "config",
  "elapsed",
@@ -946,7 +947,7 @@ dependencies = [
 
 [[package]]
 name = "sml-fixity"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "fast-hash",
  "once_cell",
@@ -955,7 +956,7 @@ dependencies = [
 
 [[package]]
 name = "sml-hir"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "la-arena",
  "sml-lab",
@@ -966,7 +967,7 @@ dependencies = [
 
 [[package]]
 name = "sml-hir-lower"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "config",
  "diagnostic",
@@ -980,14 +981,14 @@ dependencies = [
 
 [[package]]
 name = "sml-lab"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "str-util",
 ]
 
 [[package]]
 name = "sml-lex"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "diagnostic",
  "lex-util",
@@ -1001,7 +1002,7 @@ source = "git+https://github.com/azdavis/sml-libs.git#7ae671a607a143fd8529e34019
 
 [[package]]
 name = "sml-naive-fmt"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "fast-hash",
  "sml-comment",
@@ -1010,11 +1011,11 @@ dependencies = [
 
 [[package]]
 name = "sml-namespace"
-version = "0.9.8"
+version = "0.10.0"
 
 [[package]]
 name = "sml-parse"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "diagnostic",
  "event-parse",
@@ -1026,14 +1027,14 @@ dependencies = [
 
 [[package]]
 name = "sml-path"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "str-util",
 ]
 
 [[package]]
 name = "sml-scon"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "num-bigint",
  "num-traits",
@@ -1042,7 +1043,7 @@ dependencies = [
 
 [[package]]
 name = "sml-statics"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "chain-map",
  "config",
@@ -1057,13 +1058,14 @@ dependencies = [
  "sml-namespace",
  "sml-path",
  "sml-statics-types",
+ "sml-symbol-kind",
  "str-util",
  "uniq",
 ]
 
 [[package]]
 name = "sml-statics-types"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "chain-map",
  "code-h2-md-map",
@@ -1078,9 +1080,17 @@ dependencies = [
  "str-util",
 ]
 
+[[package]]
+name = "sml-symbol-kind"
+version = "0.10.0"
+dependencies = [
+ "sml-namespace",
+ "sml-statics-types",
+]
+
 [[package]]
 name = "sml-syntax"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "char-name",
  "code-h2-md-map",
@@ -1093,7 +1103,7 @@ dependencies = [
 
 [[package]]
 name = "sml-ty-var-scope"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "fast-hash",
  "sml-hir",
@@ -1161,7 +1171,7 @@ dependencies = [
 
 [[package]]
 name = "tests"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "analysis",
  "cm-syntax",
@@ -1495,7 +1505,7 @@ dependencies = [
 
 [[package]]
 name = "xtask"
-version = "0.9.8"
+version = "0.10.0"
 dependencies = [
  "anyhow",
  "flate2",
diff --git a/pkgs/development/tools/language-servers/millet/default.nix b/pkgs/development/tools/language-servers/millet/default.nix
index 931367e2c9ed..662bdd93956d 100644
--- a/pkgs/development/tools/language-servers/millet/default.nix
+++ b/pkgs/development/tools/language-servers/millet/default.nix
@@ -2,13 +2,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "millet";
-  version = "0.9.8";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "azdavis";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-04XP5Mw41KRCB1n1iqSxBXXCiVLO8UN05SoaVqMnwjU=";
+    hash = "sha256-QAXvkSGC7IydFXcWdrVf9QlMBlJVFDLNgfXu+P6yWlE=";
   };
 
   cargoLock = {
