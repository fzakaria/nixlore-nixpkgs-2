From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] sort insmod-list to make it reproducible
Date: Tue, 12 Jan 2021 09:19:23 +0000
Message-ID: <109094.patch.89e7fc410554@nixpkgs.nixlore.dev>
In-Reply-To: <109094@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094/commits/89e7fc41055401b4392d16da89b3f407632ea7bb
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kernel/copy-modules-closure/Cargo.lock    | 27 -------------------
 .../kernel/copy-modules-closure/main.rs       | 21 ++++++++++-----
 2 files changed, 15 insertions(+), 33 deletions(-)

diff --git a/pkgs/build-support/kernel/copy-modules-closure/Cargo.lock b/pkgs/build-support/kernel/copy-modules-closure/Cargo.lock
index 58c952e15c49..0d1f2d4b9268 100644
--- a/pkgs/build-support/kernel/copy-modules-closure/Cargo.lock
+++ b/pkgs/build-support/kernel/copy-modules-closure/Cargo.lock
@@ -2,33 +2,6 @@
 # It is not intended for manual editing.
 version = 3
 
-[[package]]
-name = "byteorder"
-version = "1.4.3"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "14c189c53d098945499cdfa7ecc63567cf3886b3332b312a5b4585d8d3a6a610"
-
 [[package]]
 name = "copy-modules-closure"
 version = "0.1.0"
-dependencies = [
- "hashers",
-]
-
-[[package]]
-name = "fxhash"
-version = "0.2.1"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "c31b6d751ae2c7f11320402d34e41349dd1016f8d5d45e48c4312bc8625af50c"
-dependencies = [
- "byteorder",
-]
-
-[[package]]
-name = "hashers"
-version = "1.0.1"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "b2bca93b15ea5a746f220e56587f71e73c6165eab783df9e26590069953e3c30"
-dependencies = [
- "fxhash",
-]
diff --git a/pkgs/build-support/kernel/copy-modules-closure/main.rs b/pkgs/build-support/kernel/copy-modules-closure/main.rs
index 05d5f4310f67..be9495a58a9b 100644
--- a/pkgs/build-support/kernel/copy-modules-closure/main.rs
+++ b/pkgs/build-support/kernel/copy-modules-closure/main.rs
@@ -41,11 +41,8 @@ fn main() {
     }).collect();
 
     let cl = closure(|module| mod_resolved_deps(&kernel,allow_missing,&module), &roots);
-    let mut insmod_list = OpenOptions::new()
-        .append(true)
-        .create(true)
-        .open(out_dir.join("insmod-list"))
-        .unwrap();
+
+    let mut insmod_data = Vec::new();
 
     for module in cl {
         for source in mod_paths(&kernel,allow_missing,&module).iter()
@@ -59,10 +56,22 @@ fn main() {
             // (which it doesn't actually use...).  Get rid of them to prevent
             // the whole kernel from being included in the initrd.
             nuke_refs(&target);
-            writeln!(insmod_list,"{}",target.display()).unwrap();
+            insmod_data.push(target.clone())
         }
         copy_firmware(&kernel,allow_missing,&firmware_dir,&out_dir,&module);
     }
+
+    let mut insmod_list = OpenOptions::new()
+        .append(true)
+        .create(true)
+        .open(out_dir.join("insmod-list"))
+        .unwrap();
+
+    insmod_data.sort_unstable();
+
+    for module in insmod_data {
+        writeln!(insmod_list,"{}",module.display()).unwrap();
+    }
 }
 
 pub struct KernelData {
