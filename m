From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] copy-modules-closure: use deterministic hasher
Date: Tue, 12 Jan 2021 09:19:21 +0000
Message-ID: <109094.patch.987bf5e0a4d8@nixpkgs.nixlore.dev>
In-Reply-To: <109094@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094/commits/987bf5e0a4d82e9ba00cbd5ada3cdcb2ef318cb6
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kernel/copy-modules-closure/main.rs       | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/kernel/copy-modules-closure/main.rs b/pkgs/build-support/kernel/copy-modules-closure/main.rs
index 05d5f4310f67..b946c8afd3f2 100644
--- a/pkgs/build-support/kernel/copy-modules-closure/main.rs
+++ b/pkgs/build-support/kernel/copy-modules-closure/main.rs
@@ -12,6 +12,9 @@ use std::io;
 use std::collections::HashSet;
 use std::collections::VecDeque;
 use std::hash::Hash;
+use std::hash::BuildHasherDefault;
+use hashers::fx_hash::FxHasher;
+
 
 fn main() {
     let args : Vec<OsString> = env::args_os().collect();
@@ -240,7 +243,7 @@ fn parse_soft_deps(line : Vec<u8>) -> Vec<OsString> {
 
 fn mod_resolved_deps(kernel : &KernelData,
                      allow_missing : bool,
-                     module : &OsString) -> HashSet<OsString> {
+                     module : &OsString) -> HashSet<OsString,BuildHasherDefault<FxHasher>> {
     let deps = mod_deps(&kernel,allow_missing,&module);
     let soft_deps = mod_soft_deps(&kernel,allow_missing,&module);
     deps.into_iter()
@@ -265,16 +268,16 @@ fn nuke_refs(path : &Path){
 
 
 // Traverse dependency tree in DFS fashion, returns the closure in form of a HashSet.
-fn closure<F : Fn(&T) -> HashSet<T>,T : Hash + Eq + Clone>(
+fn closure<F : Fn(&T) -> HashSet<T,BuildHasherDefault<FxHasher>>,T : Hash + Eq + Clone>(
     f : F,
-    start : &HashSet<T>
+    start : &VecDeque<T>
     )
-    -> HashSet<T> {
+    -> HashSet<T,BuildHasherDefault<FxHasher>> {
 
-    let mut visited = HashSet::new();
+    let mut visited = new_hash_set();
     let mut todo : VecDeque::<T> = start.iter().cloned().collect();
     while let Some(p) = todo.pop_front() {
-        let deps : HashSet<T> = f(&p);
+        let deps : HashSet<T,BuildHasherDefault<FxHasher>> = f(&p);
         visited.insert(p);
         for dep in deps {
             if !visited.contains(&dep) {
@@ -285,6 +288,11 @@ fn closure<F : Fn(&T) -> HashSet<T>,T : Hash + Eq + Clone>(
     return visited;
 }
 
+fn new_hash_set<T>() -> HashSet<T,BuildHasherDefault<FxHasher>> {
+  let hasher = BuildHasherDefault::<FxHasher>::default();
+  HashSet::with_hasher(hasher)
+}
+
 fn to_os(bs : &[u8]) -> OsString {
     OsString::from_vec(bs.to_vec())
 }
