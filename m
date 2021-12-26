From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/compilers/rust/clippy.nix
Date: Sun, 26 Dec 2021 10:49:52 +0000
Message-ID: <152211.patch.4386fc23637d@nixpkgs.nixlore.dev>
In-Reply-To: <152211@nixpkgs.nixlore.dev>
References: <152211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152211/commits/4386fc23637de8ee65d854c45aab27d3deeffee5
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/clippy.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/rust/clippy.nix b/pkgs/development/compilers/rust/clippy.nix
index d8cfb395159d..124539c23fc5 100644
--- a/pkgs/development/compilers/rust/clippy.nix
+++ b/pkgs/development/compilers/rust/clippy.nix
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage {
   doCheck = false;
 
   postBuild = ''
-    ln -s src/tools/clippy/target target
+    export CARGO_TARGET_DIR="$(pwd)/target"
   '';
 
   preFixup = lib.optionalString stdenv.isDarwin ''
