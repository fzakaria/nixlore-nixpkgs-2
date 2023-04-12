From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki: 2.1.60 -> 2.1.61
Date: Wed, 12 Apr 2023 11:23:07 +0000
Message-ID: <225882.patch.59c2e8e2b5a1@nixpkgs.nixlore.dev>
In-Reply-To: <225882@nixpkgs.nixlore.dev>
References: <225882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225882/commits/59c2e8e2b5a1dacbae681435c19b8bdc77403d74
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rote update
---
 pkgs/games/anki/Cargo.lock                    | 33 +++++-------
 pkgs/games/anki/default.nix                   | 16 ++----
 ...ownload-nodejs-if-NODE_BINARY-is-set.patch | 53 -------------------
 .../0001-Skip-formatting-python-code.patch    | 31 +++++++++++
 ...ing-YARN_BINARY-for-the-build-system.patch | 36 -------------
 .../0003-Skip-formatting-python-code.patch    | 31 -----------
 6 files changed, 48 insertions(+), 152 deletions(-)
 delete mode 100644 pkgs/games/anki/patches/0001-Don-t-download-nodejs-if-NODE_BINARY-is-set.patch
 create mode 100644 pkgs/games/anki/patches/0001-Skip-formatting-python-code.patch
 delete mode 100644 pkgs/games/anki/patches/0002-Allow-setting-YARN_BINARY-for-the-build-system.patch
 delete mode 100644 pkgs/games/anki/patches/0003-Skip-formatting-python-code.patch

diff --git a/pkgs/games/anki/Cargo.lock b/pkgs/games/anki/Cargo.lock
index 800fe4af1ddd..4ede682cc1e5 100644
--- a/pkgs/games/anki/Cargo.lock
+++ b/pkgs/games/anki/Cargo.lock
@@ -2011,7 +2011,9 @@ dependencies = [
  "anki",
  "futures",
  "itertools",
+ "lazy_static",
  "linkcheck",
+ "regex",
  "reqwest",
  "strum",
  "tokio",
@@ -2406,9 +2408,9 @@ checksum = "624a8340c38c1b80fd549087862da4ba43e08858af025b236e509b6649fc13d5"
 
 [[package]]
 name = "openssl"
-version = "0.10.45"
+version = "0.10.48"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "b102428fd03bc5edf97f62620f7298614c45cedf287c271e7ed450bbaf83f2e1"
+checksum = "518915b97df115dd36109bfa429a48b8f737bd05508cf9588977b599648926d2"
 dependencies = [
  "bitflags",
  "cfg-if",
@@ -2438,9 +2440,9 @@ checksum = "ff011a302c396a5197692431fc1948019154afc178baf7d8e37367442a4601cf"
 
 [[package]]
 name = "openssl-sys"
-version = "0.9.80"
+version = "0.9.83"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "23bbbf7854cd45b83958ebe919f0e8e516793727652e27fda10a8384cfc790b7"
+checksum = "666416d899cf077260dac8698d60a60b435a46d57e82acb1be3d0dad87284e5b"
 dependencies = [
  "autocfg",
  "cc",
@@ -3167,15 +3169,6 @@ version = "0.6.28"
 source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "456c603be3e8d448b072f410900c09faf164fbce2d480456f50eea6e25f9c848"
 
-[[package]]
-name = "remove_dir_all"
-version = "0.5.3"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "3acd125665422973a33ac9d3dd2df85edad0f4ae9b00dafb1a05e43a9f5ef8e7"
-dependencies = [
- "winapi",
-]
-
 [[package]]
 name = "reqwest"
 version = "0.11.13"
@@ -3804,16 +3797,15 @@ checksum = "9410d0f6853b1d94f0e519fb95df60f29d2c1eff2d921ffdf01a4c8a3b54f12d"
 
 [[package]]
 name = "tempfile"
-version = "3.3.0"
+version = "3.4.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "5cdb1ef4eaeeaddc8fbd371e5017057064af0911902ef36b39801f67cc6d79e4"
+checksum = "af18f7ae1acd354b992402e9ec5864359d693cd8a79dcbef59f76891701c1e95"
 dependencies = [
  "cfg-if",
  "fastrand",
- "libc",
  "redox_syscall",
- "remove_dir_all",
- "winapi",
+ "rustix",
+ "windows-sys",
 ]
 
 [[package]]
@@ -4413,12 +4405,11 @@ checksum = "9d5b2c62b4012a3e1eca5a7e077d13b3bf498c4073e33ccd58626607748ceeca"
 
 [[package]]
 name = "walkdir"
-version = "2.3.2"
+version = "2.3.3"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "808cf2735cd4b6866113f648b791c6adc5714537bc222d9347bb203386ffda56"
+checksum = "36df944cda56c7d8d8b7496af378e6b16de9284591917d307c9b4d313c44e698"
 dependencies = [
  "same-file",
- "winapi",
  "winapi-util",
 ]
 
diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
index 74baea43729e..e339b8c0fee1 100644
--- a/pkgs/games/anki/default.nix
+++ b/pkgs/games/anki/default.nix
@@ -22,14 +22,14 @@
 
 let
   pname = "anki";
-  version = "2.1.60";
-  rev = "76d8807315fcc2675e7fa44d9ddf3d4608efc487";
+  version = "2.1.61";
+  rev = "0c1eaf4ce66c1b90867af9a79b95d9e507262cf8";
 
   src = fetchFromGitHub {
     owner = "ankitects";
     repo = "anki";
     rev = version;
-    hash = "sha256-hNrf6asxF7r7QK2XO150yiRjyHAYKN8OFCFYX0SAiwA=";
+    hash = "sha256-prTGilOw7SfxWevnMsuGq8Zp5uLfVHzTkoAU57NzqHk=";
     fetchSubmodules = true;
   };
 
@@ -86,7 +86,7 @@ let
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${src}/yarn.lock";
-    hash = "sha256-bAtmMGWi5ETIidFFnG3jzJg2mSBnH5ONO2/Lr9A3PpQ=";
+    hash = "sha256-jP0ltYVB52LolGtN/GGjM4I7ira16rRTXfyJlrdjTX4=";
   };
 
   # https://discourse.nixos.org/t/mkyarnpackage-lockfile-has-incorrect-entry/21586/3
@@ -122,13 +122,7 @@ python3.pkgs.buildPythonApplication {
   patches = [
     ./patches/gl-fixup.patch
     ./patches/no-update-check.patch
-    # Upstreamed in https://github.com/ankitects/anki/pull/2446
-    # We can drop these once we update to an anki version that includes them
-    # already
-    ./patches/0001-Don-t-download-nodejs-if-NODE_BINARY-is-set.patch
-    ./patches/0002-Allow-setting-YARN_BINARY-for-the-build-system.patch
-    # Not upstreamed
-    ./patches/0003-Skip-formatting-python-code.patch
+    ./patches/0001-Skip-formatting-python-code.patch
   ];
 
   inherit cargoDeps;
diff --git a/pkgs/games/anki/patches/0001-Don-t-download-nodejs-if-NODE_BINARY-is-set.patch b/pkgs/games/anki/patches/0001-Don-t-download-nodejs-if-NODE_BINARY-is-set.patch
deleted file mode 100644
index 3232bee6d7e0..000000000000
--- a/pkgs/games/anki/patches/0001-Don-t-download-nodejs-if-NODE_BINARY-is-set.patch
+++ /dev/null
@@ -1,53 +0,0 @@
-From 53740ca75d167fab5c403a462e21ecd717b1dafa Mon Sep 17 00:00:00 2001
-From: Euan Kemp <euank@euank.com>
-Date: Fri, 17 Mar 2023 22:38:04 +0900
-Subject: [PATCH 1/2] Don't download nodejs if NODE_BINARY is set
-
-Some build environments, such as nixpkgs, restrict network access and
-thus would prefer to not download anything at all. Setting PROTOC_BINARY
-and friends makes the build system not download stuff, and the same
-should be true for nodejs
----
- build/ninja_gen/src/node.rs | 19 +++++++++----------
- 1 file changed, 9 insertions(+), 10 deletions(-)
-
-diff --git a/build/ninja_gen/src/node.rs b/build/ninja_gen/src/node.rs
-index df05e149d..d08c7011e 100644
---- a/build/ninja_gen/src/node.rs
-+++ b/build/ninja_gen/src/node.rs
-@@ -105,16 +105,6 @@ pub fn setup_node(
-     binary_exports: &[&'static str],
-     mut data_exports: HashMap<&str, Vec<Cow<str>>>,
- ) -> Result<()> {
--    download_and_extract(
--        build,
--        "node",
--        archive,
--        hashmap! {
--            "bin" => vec![if cfg!(windows) { "node.exe" } else { "bin/node" }],
--            "npm" => vec![if cfg!(windows) { "npm.cmd " } else { "bin/npm" }]
--        },
--    )?;
--
-     let node_binary = match std::env::var("NODE_BINARY") {
-         Ok(path) => {
-             assert!(
-@@ -124,6 +114,15 @@ pub fn setup_node(
-             path.into()
-         }
-         Err(_) => {
-+            download_and_extract(
-+                build,
-+                "node",
-+                archive,
-+                hashmap! {
-+                    "bin" => vec![if cfg!(windows) { "node.exe" } else { "bin/node" }],
-+                    "npm" => vec![if cfg!(windows) { "npm.cmd " } else { "bin/npm" }]
-+                },
-+            )?;
-             inputs![":extract:node:bin"]
-         }
-     };
--- 
-2.39.2
-
diff --git a/pkgs/games/anki/patches/0001-Skip-formatting-python-code.patch b/pkgs/games/anki/patches/0001-Skip-formatting-python-code.patch
new file mode 100644
index 000000000000..b35ddec1a267
--- /dev/null
+++ b/pkgs/games/anki/patches/0001-Skip-formatting-python-code.patch
@@ -0,0 +1,31 @@
+From ed5090b237bca768dbf7dfc3b4414b955879f15e Mon Sep 17 00:00:00 2001
+From: Euan Kemp <euank@euank.com>
+Date: Fri, 7 Apr 2023 20:22:34 +0900
+Subject: [PATCH 3/3] Skip formatting python code
+
+---
+ pylib/tools/hookslib.py | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/pylib/tools/hookslib.py b/pylib/tools/hookslib.py
+index 6361c633e..95ecb64a2 100644
+--- a/pylib/tools/hookslib.py
++++ b/pylib/tools/hookslib.py
+@@ -82,7 +82,7 @@ class Hook:
+         code = f"""\
+ class {self.classname()}:
+ {classdoc}{self.list_code()}
+-    
++
+     def append(self, callback: {self.callable()}) -> None:
+         '''{appenddoc}'''
+         self._hooks.append(callback)
+@@ -208,4 +208,4 @@ def write_file(path: str, hooks: list[Hook], prefix: str, suffix: str):
+         os.environ["USERPROFILE"] = os.environ["HOME"]
+     with open(path, "wb") as file:
+         file.write(code.encode("utf8"))
+-    subprocess.run([sys.executable, "-m", "black", "-q", path], check=True)
++    # subprocess.run([sys.executable, "-m", "black", "-q", path], check=True)
+-- 
+2.39.2
+
diff --git a/pkgs/games/anki/patches/0002-Allow-setting-YARN_BINARY-for-the-build-system.patch b/pkgs/games/anki/patches/0002-Allow-setting-YARN_BINARY-for-the-build-system.patch
deleted file mode 100644
index 1dbba76ae081..000000000000
--- a/pkgs/games/anki/patches/0002-Allow-setting-YARN_BINARY-for-the-build-system.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-From 16af7d4cabcf10797bd110c905a9d7694bde0fb4 Mon Sep 17 00:00:00 2001
-From: Euan Kemp <euank@euank.com>
-Date: Fri, 17 Mar 2023 23:07:05 +0900
-Subject: [PATCH 2/2] Allow setting YARN_BINARY for the build system
-
----
- build/ninja_gen/src/node.rs | 13 ++++++++++++-
- 1 file changed, 12 insertions(+), 1 deletion(-)
-
-diff --git a/build/ninja_gen/src/node.rs b/build/ninja_gen/src/node.rs
-index d08c7011e..c1e2ce1b3 100644
---- a/build/ninja_gen/src/node.rs
-+++ b/build/ninja_gen/src/node.rs
-@@ -129,7 +129,18 @@ pub fn setup_node(
-     let node_binary = build.expand_inputs(node_binary);
-     build.variable("node_binary", &node_binary[0]);
- 
--    build.add("yarn", YarnSetup {})?;
-+    match std::env::var("YARN_BINARY") {
-+        Ok(path) => {
-+            assert!(
-+                Utf8Path::new(&path).is_absolute(),
-+                "YARN_BINARY must be absolute"
-+            );
-+            build.add_resolved_files_to_group("yarn:bin", &vec![path]);
-+        },
-+        Err(_) => {
-+            build.add("yarn", YarnSetup {})?;
-+        },
-+    };
- 
-     for binary in binary_exports {
-         data_exports.insert(
--- 
-2.39.2
-
diff --git a/pkgs/games/anki/patches/0003-Skip-formatting-python-code.patch b/pkgs/games/anki/patches/0003-Skip-formatting-python-code.patch
deleted file mode 100644
index b35ddec1a267..000000000000
--- a/pkgs/games/anki/patches/0003-Skip-formatting-python-code.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-From ed5090b237bca768dbf7dfc3b4414b955879f15e Mon Sep 17 00:00:00 2001
-From: Euan Kemp <euank@euank.com>
-Date: Fri, 7 Apr 2023 20:22:34 +0900
-Subject: [PATCH 3/3] Skip formatting python code
-
----
- pylib/tools/hookslib.py | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/pylib/tools/hookslib.py b/pylib/tools/hookslib.py
-index 6361c633e..95ecb64a2 100644
---- a/pylib/tools/hookslib.py
-+++ b/pylib/tools/hookslib.py
-@@ -82,7 +82,7 @@ class Hook:
-         code = f"""\
- class {self.classname()}:
- {classdoc}{self.list_code()}
--    
-+
-     def append(self, callback: {self.callable()}) -> None:
-         '''{appenddoc}'''
-         self._hooks.append(callback)
-@@ -208,4 +208,4 @@ def write_file(path: str, hooks: list[Hook], prefix: str, suffix: str):
-         os.environ["USERPROFILE"] = os.environ["HOME"]
-     with open(path, "wb") as file:
-         file.write(code.encode("utf8"))
--    subprocess.run([sys.executable, "-m", "black", "-q", path], check=True)
-+    # subprocess.run([sys.executable, "-m", "black", "-q", path], check=True)
--- 
-2.39.2
-
