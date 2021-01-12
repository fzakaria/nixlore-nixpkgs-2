From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] copy-modules-closure: consistent naming
Date: Tue, 12 Jan 2021 09:19:17 +0000
Message-ID: <109094.patch.aa9fc46e8fdb@nixpkgs.nixlore.dev>
In-Reply-To: <109094@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094/commits/aa9fc46e8fdb08d8cd7924d61cd3dcebafc8518b
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/kernel/copy-modules-closure/main.rs | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/kernel/copy-modules-closure/main.rs b/pkgs/build-support/kernel/copy-modules-closure/main.rs
index d6f892b94c38..a70732a02355 100644
--- a/pkgs/build-support/kernel/copy-modules-closure/main.rs
+++ b/pkgs/build-support/kernel/copy-modules-closure/main.rs
@@ -16,14 +16,14 @@ use std::hash::Hash;
 fn main() {
     let args : Vec<OsString> = env::args_os().collect();
     let allow_missing = env::var_os("allowMissing").is_some();
-    let firmware = env::var_os("firmware").unwrap();
+    let firmware_dir = env::var_os("firmware").unwrap();
     let out_dir = env::var_os("out").unwrap();
     let kernel_dir = env::var_os("kernel").unwrap();
     let version = env::var_os("version").unwrap();
 
     let kernel_dir = Path::new(&kernel_dir).to_path_buf();
     let out_dir = Path::new(&out_dir).to_path_buf();
-    let firmware_dir = Path::new(&firmware).to_path_buf();
+    let firmware_dir = Path::new(&firmware_dir).to_path_buf();
     let kernel = KernelData { path : kernel_dir, version : version };
 
     // resolve the root modules
