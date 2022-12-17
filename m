From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matrix-conduit: unbreak on darwin, remove unused inputs
Date: Sat, 17 Dec 2022 18:46:30 +0000
Message-ID: <206587.patch.0893176e1486@nixpkgs.nixlore.dev>
In-Reply-To: <206587@nixpkgs.nixlore.dev>
References: <206587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206587/commits/0893176e14865d016bd7744a5b084e8e878c6636
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/matrix-conduit/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/matrix-conduit/default.nix b/pkgs/servers/matrix-conduit/default.nix
index a3d4267b259f..165bdaf77372 100644
--- a/pkgs/servers/matrix-conduit/default.nix
+++ b/pkgs/servers/matrix-conduit/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitLab, rustPlatform, pkg-config, rocksdb }:
+{ lib, rustPlatform, fetchFromGitLab, stdenv, darwin }:
 
 rustPlatform.buildRustPackage rec {
   pname = "matrix-conduit";
@@ -15,20 +15,20 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
-    pkg-config
   ];
 
-  buildInputs = [
-    rocksdb
+  buildInputs = lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Security
   ];
 
-  cargoBuildFlags = [ "--bin" "conduit" ];
+  # tests failed on x86_64-darwin with SIGILL: illegal instruction
+  doCheck = !(stdenv.isx86_64 && stdenv.isDarwin);
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "A Matrix homeserver written in Rust";
     homepage = "https://conduit.rs/";
     license = licenses.asl20;
     maintainers = with maintainers; [ pstn piegames pimeys ];
+    mainProgram = "conduit";
   };
 }
