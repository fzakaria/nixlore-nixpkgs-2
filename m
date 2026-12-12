From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustup: add patch for build dir layout v2
Date: Sat, 12 Dec 2026 19:03:02 +0000
Message-ID: <601479.patch.db347b235ed5@nixpkgs.nixlore.dev>
In-Reply-To: <601479@nixpkgs.nixlore.dev>
References: <601479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601479/commits/db347b235ed5538b756937c826dd8a9cc0d883dd
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/rustup/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/rustup/default.nix b/pkgs/development/tools/rust/rustup/default.nix
index 5a58fb934262..817e0fecdc24 100644
--- a/pkgs/development/tools/rust/rustup/default.nix
+++ b/pkgs/development/tools/rust/rustup/default.nix
@@ -4,6 +4,7 @@
   runCommand,
   patchelf,
   fetchFromGitHub,
+  fetchpatch,
   rustPlatform,
   makeBinaryWrapper,
   pkg-config,
@@ -57,7 +58,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   checkFeatures = [ "test" ];
 
-  patches = lib.optionals stdenv.hostPlatform.isLinux [
+  patches = [
+    # fix tests with cargo 1.100's build dir layout v2
+    # remove in 1.29.4
+    (fetchpatch {
+      name = "build-dir-layout-v2.patch";
+      url = "https://github.com/rust-lang/rustup/commit/d1d8be200f5639cc8a79067b2d53f5285c6483e7.patch";
+      hash = "sha256-F+1v7X6Qy7gYaraS/ScobkbExbSsPCRCi7j3zb7Q1ng=";
+    })
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     (runCommand "0001-dynamically-patchelf-binaries.patch"
       {
         CC = stdenv.cc;
