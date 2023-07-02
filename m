From: "Christoph Herzog" <chris@theduke.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tokio-console: 0.1.7 -> 0.1.8
Date: Sun, 02 Jul 2023 12:34:35 +0000
Message-ID: <241097.patch.97f8d17b104b@nixpkgs.nixlore.dev>
In-Reply-To: <241097@nixpkgs.nixlore.dev>
References: <241097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241097/commits/97f8d17b104b2d0c722454045a51eb3d45124419
X-GitHub-Login: theduke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/tokio-console/cargo-lock.patch      | 22 +++++++++++++++++++
 .../tools/tokio-console/default.nix           |  8 ++++---
 2 files changed, 27 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/tools/tokio-console/cargo-lock.patch

diff --git a/pkgs/development/tools/tokio-console/cargo-lock.patch b/pkgs/development/tools/tokio-console/cargo-lock.patch
new file mode 100644
index 000000000000..64f1f809b8d1
--- /dev/null
+++ b/pkgs/development/tools/tokio-console/cargo-lock.patch
@@ -0,0 +1,22 @@
+diff --git a/Cargo.lock b/Cargo.lock
+index 845e3dc..19eaab4 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -267,7 +267,7 @@ dependencies = [
+ 
+ [[package]]
+ name = "console-subscriber"
+-version = "0.1.8"
++version = "0.1.9"
+ dependencies = [
+  "console-api",
+  "crossbeam-channel",
+@@ -1433,7 +1433,7 @@ dependencies = [
+ 
+ [[package]]
+ name = "tokio-console"
+-version = "0.1.7"
++version = "0.1.8"
+ dependencies = [
+  "atty",
+  "clap",
diff --git a/pkgs/development/tools/tokio-console/default.nix b/pkgs/development/tools/tokio-console/default.nix
index 8c9b2803a0ae..c40c636bee3d 100644
--- a/pkgs/development/tools/tokio-console/default.nix
+++ b/pkgs/development/tools/tokio-console/default.nix
@@ -6,19 +6,21 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "tokio-console";
-  version = "0.1.7";
+  version = "0.1.8";
 
   src = fetchFromGitHub {
     owner = "tokio-rs";
     repo = "console";
     rev = "tokio-console-v${version}";
-    sha256 = "sha256-yTNLKpBkzzN0X73CjN/UXRGjAGOnCCgJa6A6loA6baM=";
+    sha256 = "089wabzhbdd3s23n3qandwqmfwg3l7rrv9sn12x8a0xczr9kh30m";
   };
 
-  cargoSha256 = "sha256-K/auhqlL/K6RYE0lHyvSUqK1cOwJBBZD3QTUevZzLXQ=";
+  cargoSha256 = "sha256-tJErAv+7HLUDLG/UhbzrIY90o/ak9jjvVnI3nlQzQO4=";
 
   nativeBuildInputs = [ protobuf ];
 
+  cargoPatches = [ ./cargo-lock.patch ];
+
   # uses currently unstable tokio features
   RUSTFLAGS = "--cfg tokio_unstable";
 
