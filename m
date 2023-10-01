From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetch-npm-deps: Reduce flaky network issues by limiting parallelism
Date: Sun, 01 Oct 2023 15:46:04 +0000
Message-ID: <258428.patch.170b848d1cf6@nixpkgs.nixlore.dev>
In-Reply-To: <258428@nixpkgs.nixlore.dev>
References: <258428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258428/commits/170b848d1cf6993d77571500980e78a14c91252c
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes fails flaky with errors like:

> [55] Failed sending data to the peer

that are difficult to reproduce at times, and cause a lot of
frustration as the general answer is to just keep retrying.

Testing with `nix-build --check -A bitwarden.npmDeps`, I got these
results:

- 2 cores: 20 / 20 runs succeeded in ~35 min total
- 4 cores: 18 / 20 runs succeeded in ~17 min total
- 8 cores: 11 / 20 runs succeeded in ~ 8 min total

This isn’t the ideal solution as it doesn’t fix the problem, but it is
at least something to temper the frequent flaky failures without
sacrificing too much runtime.

See
https://github.com/NixOS/nixpkgs/issues/256873
https://github.com/NixOS/nixpkgs/issues/257805
---
 .../node/fetch-npm-deps/src/main.rs              | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/node/fetch-npm-deps/src/main.rs b/pkgs/build-support/node/fetch-npm-deps/src/main.rs
index 9d86bd8091a7..b6f96511e8c2 100644
--- a/pkgs/build-support/node/fetch-npm-deps/src/main.rs
+++ b/pkgs/build-support/node/fetch-npm-deps/src/main.rs
@@ -5,6 +5,7 @@ use anyhow::{anyhow, bail};
 use rayon::prelude::*;
 use serde_json::{Map, Value};
 use std::{
+    cmp,
     collections::HashMap,
     env, fs,
     path::{Path, PathBuf},
@@ -185,13 +186,16 @@ fn main() -> anyhow::Result<()> {
         process::exit(1);
     }
 
-    if let Ok(jobs) = env::var("NIX_BUILD_CORES") {
-        if !jobs.is_empty() {
+    if let Ok(jobs_str) = env::var("NIX_BUILD_CORES") {
+        if !jobs_str.is_empty() {
+            let jobs = cmp::min(
+                4,
+                jobs_str
+                    .parse()
+                    .expect("NIX_BUILD_CORES must be a whole number"),
+            );
             rayon::ThreadPoolBuilder::new()
-                .num_threads(
-                    jobs.parse()
-                        .expect("NIX_BUILD_CORES must be a whole number"),
-                )
+                .num_threads(jobs)
                 .build_global()
                 .unwrap();
         }
