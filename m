From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] millet: 0.10.1 -> 0.11.0
Date: Fri, 16 Jun 2023 23:18:46 +0000
Message-ID: <238163.patch.2ad9d774c372@nixpkgs.nixlore.dev>
In-Reply-To: <238163@nixpkgs.nixlore.dev>
References: <238163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238163/commits/2ad9d774c3720338f86196dc948913290c9a6623
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/azdavis/millet/compare/v0.10.1...v0.11.0

Changelog: https://github.com/azdavis/millet/raw/v0.11.0/docs/CHANGELOG.md
---
 .../tools/language-servers/millet/Cargo.lock  | 84 +++++++++++--------
 .../tools/language-servers/millet/default.nix |  4 +-
 2 files changed, 51 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/tools/language-servers/millet/Cargo.lock b/pkgs/development/tools/language-servers/millet/Cargo.lock
index b279fbe48d84..f714ed150a05 100644
--- a/pkgs/development/tools/language-servers/millet/Cargo.lock
+++ b/pkgs/development/tools/language-servers/millet/Cargo.lock
@@ -28,7 +28,7 @@ dependencies = [
 
 [[package]]
 name = "analysis"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "config",
  "diagnostic",
@@ -108,7 +108,7 @@ checksum = "baf1de4339761588bc0619e3cbc0120ee582ebb74b53b4efbf79117bd2da40fd"
 
 [[package]]
 name = "chain-map"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "fast-hash",
  "str-util",
@@ -121,7 +121,7 @@ source = "git+https://github.com/azdavis/language-util.git#13b015c6a11357b2b9a7e
 
 [[package]]
 name = "cm-syntax"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "lex-util",
  "paths",
@@ -150,7 +150,7 @@ dependencies = [
 
 [[package]]
 name = "config"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "fast-hash",
  "serde",
@@ -176,6 +176,14 @@ version = "3.0.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "7704b5fdd17b18ae31c4c1da5a2e0305a2bf17b5249300a9ee9ed7b72114c636"
 
+[[package]]
+name = "cov-mark"
+version = "0.11.0"
+dependencies = [
+ "fast-hash",
+ "once_cell",
+]
+
 [[package]]
 name = "crc32fast"
 version = "1.3.2"
@@ -395,10 +403,11 @@ dependencies = [
 
 [[package]]
 name = "input"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "cm-syntax",
  "config",
+ "cov-mark",
  "diagnostic",
  "fast-hash",
  "mlb-hir",
@@ -454,7 +463,7 @@ checksum = "1dabfe0d01e15fde0eba33b9de62475c59e681a47ce4ffe0534af2577a3f8524"
 
 [[package]]
 name = "lang-srv"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "analysis",
  "anyhow",
@@ -482,7 +491,7 @@ checksum = "e2abad23fbc42b3700f2f279844dc832adb2b2eb069b2df918f455c4e18cc646"
 
 [[package]]
 name = "lex-util"
-version = "0.10.1"
+version = "0.11.0"
 
 [[package]]
 name = "libc"
@@ -557,7 +566,7 @@ dependencies = [
 
 [[package]]
 name = "millet-cli"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "analysis",
  "codespan-reporting",
@@ -575,7 +584,7 @@ dependencies = [
 
 [[package]]
 name = "millet-ls"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "anyhow",
  "env_logger",
@@ -604,7 +613,7 @@ dependencies = [
 
 [[package]]
 name = "mlb-hir"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "fast-hash",
  "paths",
@@ -615,7 +624,7 @@ dependencies = [
 
 [[package]]
 name = "mlb-statics"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "config",
  "diagnostic",
@@ -639,7 +648,7 @@ dependencies = [
 
 [[package]]
 name = "mlb-syntax"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "lex-util",
  "paths",
@@ -711,7 +720,7 @@ dependencies = [
 
 [[package]]
 name = "panic-hook"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "better-panic",
 ]
@@ -905,7 +914,7 @@ dependencies = [
 
 [[package]]
 name = "slash-var-path"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "fast-hash",
  "str-util",
@@ -913,14 +922,14 @@ dependencies = [
 
 [[package]]
 name = "sml-comment"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "sml-syntax",
 ]
 
 [[package]]
 name = "sml-dynamics"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "fast-hash",
  "fmt-util",
@@ -931,7 +940,7 @@ dependencies = [
 
 [[package]]
 name = "sml-dynamics-tests"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "config",
  "sml-dynamics",
@@ -946,7 +955,7 @@ dependencies = [
 
 [[package]]
 name = "sml-file-syntax"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "config",
  "elapsed",
@@ -960,7 +969,7 @@ dependencies = [
 
 [[package]]
 name = "sml-fixity"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "fast-hash",
  "once_cell",
@@ -969,7 +978,7 @@ dependencies = [
 
 [[package]]
 name = "sml-hir"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "la-arena",
  "sml-lab",
@@ -980,9 +989,10 @@ dependencies = [
 
 [[package]]
 name = "sml-hir-lower"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "config",
+ "cov-mark",
  "diagnostic",
  "fast-hash",
  "lex-util",
@@ -994,15 +1004,16 @@ dependencies = [
 
 [[package]]
 name = "sml-lab"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "str-util",
 ]
 
 [[package]]
 name = "sml-lex"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
+ "cov-mark",
  "diagnostic",
  "lex-util",
  "sml-syntax",
@@ -1015,7 +1026,7 @@ source = "git+https://github.com/azdavis/sml-libs.git#7ae671a607a143fd8529e34019
 
 [[package]]
 name = "sml-naive-fmt"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "fast-hash",
  "sml-comment",
@@ -1024,11 +1035,11 @@ dependencies = [
 
 [[package]]
 name = "sml-namespace"
-version = "0.10.1"
+version = "0.11.0"
 
 [[package]]
 name = "sml-parse"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "diagnostic",
  "event-parse",
@@ -1040,14 +1051,14 @@ dependencies = [
 
 [[package]]
 name = "sml-path"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "str-util",
 ]
 
 [[package]]
 name = "sml-scon"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "num-bigint",
  "num-traits",
@@ -1056,10 +1067,11 @@ dependencies = [
 
 [[package]]
 name = "sml-statics"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "chain-map",
  "config",
+ "cov-mark",
  "diagnostic",
  "elapsed",
  "fast-hash",
@@ -1078,10 +1090,11 @@ dependencies = [
 
 [[package]]
 name = "sml-statics-types"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "chain-map",
  "code-h2-md-map",
+ "cov-mark",
  "drop_bomb",
  "fast-hash",
  "fmt-util",
@@ -1095,7 +1108,7 @@ dependencies = [
 
 [[package]]
 name = "sml-symbol-kind"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "sml-namespace",
  "sml-statics-types",
@@ -1103,7 +1116,7 @@ dependencies = [
 
 [[package]]
 name = "sml-syntax"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "char-name",
  "code-h2-md-map",
@@ -1116,7 +1129,7 @@ dependencies = [
 
 [[package]]
 name = "sml-ty-var-scope"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "fast-hash",
  "sml-hir",
@@ -1184,11 +1197,12 @@ dependencies = [
 
 [[package]]
 name = "tests"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "analysis",
  "cm-syntax",
  "config",
+ "cov-mark",
  "diagnostic",
  "env_logger",
  "fast-hash",
@@ -1518,7 +1532,7 @@ dependencies = [
 
 [[package]]
 name = "xtask"
-version = "0.10.1"
+version = "0.11.0"
 dependencies = [
  "anyhow",
  "flate2",
diff --git a/pkgs/development/tools/language-servers/millet/default.nix b/pkgs/development/tools/language-servers/millet/default.nix
index f3942867b731..7698ad33fd4e 100644
--- a/pkgs/development/tools/language-servers/millet/default.nix
+++ b/pkgs/development/tools/language-servers/millet/default.nix
@@ -2,13 +2,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "millet";
-  version = "0.10.1";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "azdavis";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-f5vftRc/hI0erXZiU+0HbNHPqNUUz6Df2+uIGsRu2+M=";
+    hash = "sha256-laRJLOZQUGAaAo+2sw7zl89JeKs9yQcnfiifzWSDoFU=";
   };
 
   cargoLock = {
