From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libdeltachat: 1.112.0 -> 1.112.1
Date: Wed, 29 Mar 2023 19:04:49 +0000
Message-ID: <223783.patch.1434d62676f1@nixpkgs.nixlore.dev>
In-Reply-To: <223783@nixpkgs.nixlore.dev>
References: <223783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223783/commits/1434d62676f12b8f4588c5999bbf55e8d286bc07
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/deltachat/deltachat-core-rust/compare/v1.112.0...v1.112.1

Changelog: https://github.com/deltachat/deltachat-core-rust/blob/v1.112.1/CHANGELOG.md
---
 .../libraries/libdeltachat/Cargo.lock         | 21 ++++++++++---------
 .../libraries/libdeltachat/default.nix        |  4 ++--
 2 files changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/libdeltachat/Cargo.lock b/pkgs/development/libraries/libdeltachat/Cargo.lock
index cbc834bfe828..a3d28410ddd5 100644
--- a/pkgs/development/libraries/libdeltachat/Cargo.lock
+++ b/pkgs/development/libraries/libdeltachat/Cargo.lock
@@ -1121,7 +1121,7 @@ dependencies = [
 [[package]]
 name = "default-net"
 version = "0.13.1"
-source = "git+https://github.com/dignifiedquire/default-net.git?branch=feat-android#7a257095bac009c4be0b93c2979801624fdd337b"
+source = "git+https://github.com/dignifiedquire/default-net.git?rev=7a257095bac009c4be0b93c2979801624fdd337b#7a257095bac009c4be0b93c2979801624fdd337b"
 dependencies = [
  "dlopen",
  "libc",
@@ -1136,7 +1136,7 @@ dependencies = [
 
 [[package]]
 name = "deltachat"
-version = "1.112.0"
+version = "1.112.1"
 dependencies = [
  "ansi_term",
  "anyhow",
@@ -1209,7 +1209,7 @@ dependencies = [
 
 [[package]]
 name = "deltachat-jsonrpc"
-version = "1.112.0"
+version = "1.112.1"
 dependencies = [
  "anyhow",
  "async-channel",
@@ -1232,7 +1232,7 @@ dependencies = [
 
 [[package]]
 name = "deltachat-repl"
-version = "1.112.0"
+version = "1.112.1"
 dependencies = [
  "ansi_term",
  "anyhow",
@@ -1247,9 +1247,10 @@ dependencies = [
 
 [[package]]
 name = "deltachat-rpc-server"
-version = "1.112.0"
+version = "1.112.1"
 dependencies = [
  "anyhow",
+ "deltachat",
  "deltachat-jsonrpc",
  "env_logger 0.10.0",
  "futures-lite",
@@ -1270,7 +1271,7 @@ dependencies = [
 
 [[package]]
 name = "deltachat_ffi"
-version = "1.112.0"
+version = "1.112.1"
 dependencies = [
  "anyhow",
  "deltachat",
@@ -3018,9 +3019,9 @@ checksum = "624a8340c38c1b80fd549087862da4ba43e08858af025b236e509b6649fc13d5"
 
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
@@ -3059,9 +3060,9 @@ dependencies = [
 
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
diff --git a/pkgs/development/libraries/libdeltachat/default.nix b/pkgs/development/libraries/libdeltachat/default.nix
index 20d1d3844ec2..ee38bfd86848 100644
--- a/pkgs/development/libraries/libdeltachat/default.nix
+++ b/pkgs/development/libraries/libdeltachat/default.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation rec {
   pname = "libdeltachat";
-  version = "1.112.0";
+  version = "1.112.1";
 
   src = fetchFromGitHub {
     owner = "deltachat";
     repo = "deltachat-core-rust";
     rev = "v${version}";
-    hash = "sha256-byUQQu+lzqTVufEHoeSd9hrDBWj92JCokzetdRITRns=";
+    hash = "sha256-+YjNaeBBY5jnwljxCtCDprWkjzASGMxf7h1OUNcEqHY=";
   };
 
   patches = [
