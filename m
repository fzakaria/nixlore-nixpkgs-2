From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] Revert "copy-modules-closure: use deterministic hasher"
Date: Tue, 12 Jan 2021 09:19:22 +0000
Message-ID: <109094.patch.b5ca4a2a4d78@nixpkgs.nixlore.dev>
In-Reply-To: <109094@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094/commits/b5ca4a2a4d78b2ccea36a89a6b865680b831c6f3
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 987bf5e0a4d82e9ba00cbd5ada3cdcb2ef318cb6.
---
 .../kernel/copy-modules-closure/main.rs       | 20 ++++++-------------
 1 file changed, 6 insertions(+), 14 deletions(-)

diff --git a/pkgs/build-support/kernel/copy-modules-closure/main.rs b/pkgs/build-support/kernel/copy-modules-closure/main.rs
index b946c8afd3f2..05d5f4310f67 100644
--- a/pkgs/build-support/kernel/copy-modules-closure/main.rs
+++ b/pkgs/build-support/kernel/copy-modules-closure/main.rs
@@ -12,9 +12,6 @@ use std::io;
 use std::collections::HashSet;
 use std::collections::VecDeque;
 use std::hash::Hash;
-use std::hash::BuildHasherDefault;
-use hashers::fx_hash::FxHasher;
-
 
 fn main() {
     let args : Vec<OsString> = env::args_os().collect();
@@ -243,7 +240,7 @@ fn parse_soft_deps(line : Vec<u8>) -> Vec<OsString> {
 
 fn mod_resolved_deps(kernel : &KernelData,
                      allow_missing : bool,
-                     module : &OsString) -> HashSet<OsString,BuildHasherDefault<FxHasher>> {
+                     module : &OsString) -> HashSet<OsString> {
     let deps = mod_deps(&kernel,allow_missing,&module);
     let soft_deps = mod_soft_deps(&kernel,allow_missing,&module);
     deps.into_iter()
@@ -268,16 +265,16 @@ fn nuke_refs(path : &Path){
 
 
 // Traverse dependency tree in DFS fashion, returns the closure in form of a HashSet.
-fn closure<F : Fn(&T) -> HashSet<T,BuildHasherDefault<FxHasher>>,T : Hash + Eq + Clone>(
+fn closure<F : Fn(&T) -> HashSet<T>,T : Hash + Eq + Clone>(
     f : F,
-    start : &VecDeque<T>
+    start : &HashSet<T>
     )
-    -> HashSet<T,BuildHasherDefault<FxHasher>> {
+    -> HashSet<T> {
 
-    let mut visited = new_hash_set();
+    let mut visited = HashSet::new();
     let mut todo : VecDeque::<T> = start.iter().cloned().collect();
     while let Some(p) = todo.pop_front() {
-        let deps : HashSet<T,BuildHasherDefault<FxHasher>> = f(&p);
+        let deps : HashSet<T> = f(&p);
         visited.insert(p);
         for dep in deps {
             if !visited.contains(&dep) {
@@ -288,11 +285,6 @@ fn closure<F : Fn(&T) -> HashSet<T,BuildHasherDefault<FxHasher>>,T : Hash + Eq +
     return visited;
 }
 
-fn new_hash_set<T>() -> HashSet<T,BuildHasherDefault<FxHasher>> {
-  let hasher = BuildHasherDefault::<FxHasher>::default();
-  HashSet::with_hasher(hasher)
-}
-
 fn to_os(bs : &[u8]) -> OsString {
     OsString::from_vec(bs.to_vec())
 }
