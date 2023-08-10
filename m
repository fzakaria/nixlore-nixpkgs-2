From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zig_0_9: rename patches
Date: Thu, 10 Aug 2023 03:11:42 +0000
Message-ID: <248265.patch.81c9bbcabcef@nixpkgs.nixlore.dev>
In-Reply-To: <248265@nixpkgs.nixlore.dev>
References: <248265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248265/commits/81c9bbcabcefb3a41c0f9be99643c6b1c3a54107
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/0.9.nix        |  5 +-
 .../000-0.9-read-dynstr-at-rpath-offset.patch | 39 +++++++++++++++
 ...001-0.9-bump-macos-supported-version.patch | 50 +++++++++++++++++++
 pkgs/development/compilers/zig/rpath.patch    | 39 ---------------
 pkgs/development/compilers/zig/ventura.patch  | 50 -------------------
 5 files changed, 91 insertions(+), 92 deletions(-)
 create mode 100644 pkgs/development/compilers/zig/000-0.9-read-dynstr-at-rpath-offset.patch
 create mode 100644 pkgs/development/compilers/zig/001-0.9-bump-macos-supported-version.patch
 delete mode 100644 pkgs/development/compilers/zig/rpath.patch
 delete mode 100644 pkgs/development/compilers/zig/ventura.patch

diff --git a/pkgs/development/compilers/zig/0.9.nix b/pkgs/development/compilers/zig/0.9.nix
index fa72647d6cc0..d648c9c2eb64 100644
--- a/pkgs/development/compilers/zig/0.9.nix
+++ b/pkgs/development/compilers/zig/0.9.nix
@@ -16,12 +16,11 @@ import ./generic.nix args {
 
   patches = [
     # Fix index out of bounds reading RPATH (cherry-picked from 0.10-dev)
-    ./rpath.patch
+    ./000-0.9-read-dynstr-at-rpath-offset.patch
     # Fix build on macOS 13 (cherry-picked from 0.10-dev)
-    ./ventura.patch
+    ./001-0.9-bump-macos-supported-version.patch
   ];
 
-  # TODO: remove on next upgrade
   prePatch =
     let
       zig_0_10_0 = fetchFromGitHub {
diff --git a/pkgs/development/compilers/zig/000-0.9-read-dynstr-at-rpath-offset.patch b/pkgs/development/compilers/zig/000-0.9-read-dynstr-at-rpath-offset.patch
new file mode 100644
index 000000000000..70633193f944
--- /dev/null
+++ b/pkgs/development/compilers/zig/000-0.9-read-dynstr-at-rpath-offset.patch
@@ -0,0 +1,39 @@
+commit ebcdbd9b3c9d437780aee4d6af76bbd2ab32ea06
+Author: LeRoyce Pearson <contact@leroycepearson.dev>
+Date:   2022-07-17 16:01:22 -0600
+
+    Read dynstr starting at rpath offset
+    
+    Since we know the offset, we may as well read starting there. Still expects
+    rpath to fit in 4096 bytes; that might be worth fixing in the future.
+    
+    Fixes issue #12112
+
+diff --git a/lib/std/zig/system/NativeTargetInfo.zig b/lib/std/zig/system/NativeTargetInfo.zig
+index af41fc790579..ad0b6d5ce1e1 100644
+--- a/lib/std/zig/system/NativeTargetInfo.zig
++++ b/lib/std/zig/system/NativeTargetInfo.zig
+@@ -652,14 +652,19 @@ pub fn abiAndDynamicLinkerFromFile(
+             } else null;
+ 
+             if (dynstr) |ds| {
+-                const strtab_len = std.math.min(ds.size, strtab_buf.len);
+-                const strtab_read_len = try preadMin(file, &strtab_buf, ds.offset, strtab_len);
+-                const strtab = strtab_buf[0..strtab_read_len];
+                 // TODO this pointer cast should not be necessary
+                 const rpoff_usize = std.math.cast(usize, rpoff) catch |err| switch (err) {
+                     error.Overflow => return error.InvalidElfFile,
+                 };
+-                const rpath_list = mem.sliceTo(std.meta.assumeSentinel(strtab[rpoff_usize..].ptr, 0), 0);
++                if (rpoff_usize > ds.size) return error.InvalidElfFile;
++                const rpoff_file = ds.offset + rpoff_usize;
++                const rp_max_size = ds.size - rpoff_usize;
++
++                const strtab_len = std.math.min(rp_max_size, strtab_buf.len);
++                const strtab_read_len = try preadMin(file, &strtab_buf, rpoff_file, strtab_len);
++                const strtab = strtab_buf[0..strtab_read_len];
++
++                const rpath_list = mem.sliceTo(std.meta.assumeSentinel(strtab.ptr, 0), 0);
+                 var it = mem.tokenize(u8, rpath_list, ":");
+                 while (it.next()) |rpath| {
+                     var dir = fs.cwd().openDir(rpath, .{}) catch |err| switch (err) {
diff --git a/pkgs/development/compilers/zig/001-0.9-bump-macos-supported-version.patch b/pkgs/development/compilers/zig/001-0.9-bump-macos-supported-version.patch
new file mode 100644
index 000000000000..07b90e223553
--- /dev/null
+++ b/pkgs/development/compilers/zig/001-0.9-bump-macos-supported-version.patch
@@ -0,0 +1,50 @@
+From 98285b17b3887de37b630da66f09a44f42ddbe01 Mon Sep 17 00:00:00 2001
+From: Jakub Konka <kubkon@jakubkonka.com>
+Date: Tue, 25 Oct 2022 11:46:42 +0200
+Subject: [PATCH] darwin: bump max macOS version to 13.0
+
+---
+ lib/std/target.zig | 4 ++--
+ src/target.zig     | 2 ++
+ 2 files changed, 4 insertions(+), 2 deletions(-)
+
+diff --git a/lib/std/target.zig b/lib/std/target.zig
+index d791e3b0350..7fbad5baa3c 100644
+--- a/lib/std/target.zig
++++ b/lib/std/target.zig
+@@ -277,13 +277,13 @@ pub const Target = struct {
+                         .aarch64 => VersionRange{
+                             .semver = .{
+                                 .min = .{ .major = 11, .minor = 6 },
+-                                .max = .{ .major = 12, .minor = 0 },
++                                .max = .{ .major = 13, .minor = 0 },
+                             },
+                         },
+                         .x86_64 => VersionRange{
+                             .semver = .{
+                                 .min = .{ .major = 10, .minor = 13 },
+-                                .max = .{ .major = 12, .minor = 0 },
++                                .max = .{ .major = 13, .minor = 0 },
+                             },
+                         },
+                         else => unreachable,
+diff --git a/src/target.zig b/src/target.zig
+index 9e2d26dac65..fc585912c45 100644
+--- a/src/target.zig
++++ b/src/target.zig
+@@ -18,6 +18,7 @@ pub const available_libcs = [_]ArchOsAbi{
+     .{ .arch = .aarch64, .os = .windows, .abi = .gnu },
+     .{ .arch = .aarch64, .os = .macos, .abi = .gnu, .os_ver = .{ .major = 11, .minor = 0 } },
+     .{ .arch = .aarch64, .os = .macos, .abi = .gnu, .os_ver = .{ .major = 12, .minor = 0 } },
++    .{ .arch = .aarch64, .os = .macos, .abi = .gnu, .os_ver = .{ .major = 13, .minor = 0 } },
+     .{ .arch = .armeb, .os = .linux, .abi = .gnueabi },
+     .{ .arch = .armeb, .os = .linux, .abi = .gnueabihf },
+     .{ .arch = .armeb, .os = .linux, .abi = .musleabi },
+@@ -73,6 +74,7 @@ pub const available_libcs = [_]ArchOsAbi{
+     .{ .arch = .x86_64, .os = .macos, .abi = .gnu, .os_ver = .{ .major = 10, .minor = 0 } },
+     .{ .arch = .x86_64, .os = .macos, .abi = .gnu, .os_ver = .{ .major = 11, .minor = 0 } },
+     .{ .arch = .x86_64, .os = .macos, .abi = .gnu, .os_ver = .{ .major = 12, .minor = 0 } },
++    .{ .arch = .x86_64, .os = .macos, .abi = .gnu, .os_ver = .{ .major = 13, .minor = 0 } },
+ };
+ 
+ pub fn libCGenericName(target: std.Target) [:0]const u8 {
diff --git a/pkgs/development/compilers/zig/rpath.patch b/pkgs/development/compilers/zig/rpath.patch
deleted file mode 100644
index 70633193f944..000000000000
--- a/pkgs/development/compilers/zig/rpath.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-commit ebcdbd9b3c9d437780aee4d6af76bbd2ab32ea06
-Author: LeRoyce Pearson <contact@leroycepearson.dev>
-Date:   2022-07-17 16:01:22 -0600
-
-    Read dynstr starting at rpath offset
-    
-    Since we know the offset, we may as well read starting there. Still expects
-    rpath to fit in 4096 bytes; that might be worth fixing in the future.
-    
-    Fixes issue #12112
-
-diff --git a/lib/std/zig/system/NativeTargetInfo.zig b/lib/std/zig/system/NativeTargetInfo.zig
-index af41fc790579..ad0b6d5ce1e1 100644
---- a/lib/std/zig/system/NativeTargetInfo.zig
-+++ b/lib/std/zig/system/NativeTargetInfo.zig
-@@ -652,14 +652,19 @@ pub fn abiAndDynamicLinkerFromFile(
-             } else null;
- 
-             if (dynstr) |ds| {
--                const strtab_len = std.math.min(ds.size, strtab_buf.len);
--                const strtab_read_len = try preadMin(file, &strtab_buf, ds.offset, strtab_len);
--                const strtab = strtab_buf[0..strtab_read_len];
-                 // TODO this pointer cast should not be necessary
-                 const rpoff_usize = std.math.cast(usize, rpoff) catch |err| switch (err) {
-                     error.Overflow => return error.InvalidElfFile,
-                 };
--                const rpath_list = mem.sliceTo(std.meta.assumeSentinel(strtab[rpoff_usize..].ptr, 0), 0);
-+                if (rpoff_usize > ds.size) return error.InvalidElfFile;
-+                const rpoff_file = ds.offset + rpoff_usize;
-+                const rp_max_size = ds.size - rpoff_usize;
-+
-+                const strtab_len = std.math.min(rp_max_size, strtab_buf.len);
-+                const strtab_read_len = try preadMin(file, &strtab_buf, rpoff_file, strtab_len);
-+                const strtab = strtab_buf[0..strtab_read_len];
-+
-+                const rpath_list = mem.sliceTo(std.meta.assumeSentinel(strtab.ptr, 0), 0);
-                 var it = mem.tokenize(u8, rpath_list, ":");
-                 while (it.next()) |rpath| {
-                     var dir = fs.cwd().openDir(rpath, .{}) catch |err| switch (err) {
diff --git a/pkgs/development/compilers/zig/ventura.patch b/pkgs/development/compilers/zig/ventura.patch
deleted file mode 100644
index 07b90e223553..000000000000
--- a/pkgs/development/compilers/zig/ventura.patch
+++ /dev/null
@@ -1,50 +0,0 @@
-From 98285b17b3887de37b630da66f09a44f42ddbe01 Mon Sep 17 00:00:00 2001
-From: Jakub Konka <kubkon@jakubkonka.com>
-Date: Tue, 25 Oct 2022 11:46:42 +0200
-Subject: [PATCH] darwin: bump max macOS version to 13.0
-
----
- lib/std/target.zig | 4 ++--
- src/target.zig     | 2 ++
- 2 files changed, 4 insertions(+), 2 deletions(-)
-
-diff --git a/lib/std/target.zig b/lib/std/target.zig
-index d791e3b0350..7fbad5baa3c 100644
---- a/lib/std/target.zig
-+++ b/lib/std/target.zig
-@@ -277,13 +277,13 @@ pub const Target = struct {
-                         .aarch64 => VersionRange{
-                             .semver = .{
-                                 .min = .{ .major = 11, .minor = 6 },
--                                .max = .{ .major = 12, .minor = 0 },
-+                                .max = .{ .major = 13, .minor = 0 },
-                             },
-                         },
-                         .x86_64 => VersionRange{
-                             .semver = .{
-                                 .min = .{ .major = 10, .minor = 13 },
--                                .max = .{ .major = 12, .minor = 0 },
-+                                .max = .{ .major = 13, .minor = 0 },
-                             },
-                         },
-                         else => unreachable,
-diff --git a/src/target.zig b/src/target.zig
-index 9e2d26dac65..fc585912c45 100644
---- a/src/target.zig
-+++ b/src/target.zig
-@@ -18,6 +18,7 @@ pub const available_libcs = [_]ArchOsAbi{
-     .{ .arch = .aarch64, .os = .windows, .abi = .gnu },
-     .{ .arch = .aarch64, .os = .macos, .abi = .gnu, .os_ver = .{ .major = 11, .minor = 0 } },
-     .{ .arch = .aarch64, .os = .macos, .abi = .gnu, .os_ver = .{ .major = 12, .minor = 0 } },
-+    .{ .arch = .aarch64, .os = .macos, .abi = .gnu, .os_ver = .{ .major = 13, .minor = 0 } },
-     .{ .arch = .armeb, .os = .linux, .abi = .gnueabi },
-     .{ .arch = .armeb, .os = .linux, .abi = .gnueabihf },
-     .{ .arch = .armeb, .os = .linux, .abi = .musleabi },
-@@ -73,6 +74,7 @@ pub const available_libcs = [_]ArchOsAbi{
-     .{ .arch = .x86_64, .os = .macos, .abi = .gnu, .os_ver = .{ .major = 10, .minor = 0 } },
-     .{ .arch = .x86_64, .os = .macos, .abi = .gnu, .os_ver = .{ .major = 11, .minor = 0 } },
-     .{ .arch = .x86_64, .os = .macos, .abi = .gnu, .os_ver = .{ .major = 12, .minor = 0 } },
-+    .{ .arch = .x86_64, .os = .macos, .abi = .gnu, .os_ver = .{ .major = 13, .minor = 0 } },
- };
- 
- pub fn libCGenericName(target: std.Target) [:0]const u8 {
