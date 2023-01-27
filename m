From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inferno: 0.11.7 -> 0.11.14
Date: Fri, 27 Jan 2023 22:22:59 +0000
Message-ID: <213034.patch.fa7786d7c14a@nixpkgs.nixlore.dev>
In-Reply-To: <213034@nixpkgs.nixlore.dev>
References: <213034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213034/commits/fa7786d7c14ae18fe20e1ed3e8895b5e61ccb701
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jonhoo/inferno/compare/v0.11.7...v0.11.14

Changelog: https://github.com/jonhoo/inferno/blob/v0.11.14/CHANGELOG.md
---
 pkgs/development/tools/inferno/default.nix | 27 ++++++++++------------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/tools/inferno/default.nix b/pkgs/development/tools/inferno/default.nix
index 834a32d65b5b..bbc7fbde5541 100644
--- a/pkgs/development/tools/inferno/default.nix
+++ b/pkgs/development/tools/inferno/default.nix
@@ -1,26 +1,23 @@
-{ fetchCrate, lib, rustPlatform }:
+{ lib, rustPlatform, fetchFromGitHub }:
 
 rustPlatform.buildRustPackage rec {
   pname = "inferno";
-  version = "0.11.7";
+  version = "0.11.14";
 
-  # github version doesn't have a Cargo.lock
-  src = fetchCrate {
-    inherit pname version;
-    sha256 = "sha256-HZBCLgWC9yEo3lY7If18SILKZV3rwHv7FBVdumiTbJg=";
+  src = fetchFromGitHub {
+    owner = "jonhoo";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-0H+h4BM4x3vlI6EMeXNzcCQpW2S4czJR2GaviZ0nhEM=";
+    fetchSubmodules = true;
   };
 
-  cargoSha256 = "sha256-upO+G9569NXFuc2vpxR6E4nxJqCjg+RMlxV7oKb7v1E=";
+  cargoHash = "sha256-5VQNgZUgakQUczKs7T+c305c3I1DDSaVMO3tFXqIdIc=";
 
-  # these tests depend on a patched version of flamegraph which is included in
-  # the github repository as a submodule, but absent from the crates version
+  # skip flaky tests
   checkFlags = [
-    "--skip=collapse::dtrace::tests::test_collapse_multi_dtrace"
-    "--skip=collapse::dtrace::tests::test_collapse_multi_dtrace_simple"
-    "--skip=collapse::perf::tests::test_collapse_multi_perf"
-    "--skip=collapse::perf::tests::test_collapse_multi_perf_simple"
-    "--skip=collapse::perf::tests::test_multiple_skip_after"
-    "--skip=collapse::perf::tests::test_one_skip_after"
+    "--skip=flamegraph_base_symbol"
+    "--skip=flamegraph_multiple_base_symbol"
   ];
 
   meta = with lib; {
