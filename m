From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustc: fix build for embedded targets
Date: Sat, 10 Sep 2022 15:50:27 +0000
Message-ID: <190694.patch.e63e1c14154d@nixpkgs.nixlore.dev>
In-Reply-To: <190694@nixpkgs.nixlore.dev>
References: <190694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190694/commits/e63e1c14154d0c029b0415741d3d27973ba01938
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/rustc.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 5fd374160746..d2d835bb1eee 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -110,6 +110,8 @@ in stdenv.mkDerivation rec {
   ] ++ optionals (stdenv.isDarwin && stdenv.isx86_64) [
     # https://github.com/rust-lang/rust/issues/92173
     "--set rust.jemalloc"
+  ] ++ optionals ((rust.toTargetOs stdenv.targetPlatform) == "none") [
+    "--disable-docs"
   ];
 
   # The bootstrap.py will generated a Makefile that then executes the build.
