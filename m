From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! rustup: build only with 2/3 of the cores to avoid OOM
Date: Sat, 11 Feb 2023 20:25:29 +0000
Message-ID: <215871.patch.a91d93468470@nixpkgs.nixlore.dev>
In-Reply-To: <215871@nixpkgs.nixlore.dev>
References: <215871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215871/commits/a91d934684700e1a0614f7e813c0f5a7e59e6dde
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/rustup/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/rustup/default.nix b/pkgs/development/tools/rust/rustup/default.nix
index 9cb2fa8b9b19..4bb92916bc86 100644
--- a/pkgs/development/tools/rust/rustup/default.nix
+++ b/pkgs/development/tools/rust/rustup/default.nix
@@ -64,7 +64,7 @@ rustPlatform.buildRustPackage rec {
   preBuild = ''
     if [[ "$NIX_BUILD_CORES" -ge "$(nproc)" ]]; then
       (( NIX_BUILD_CORES = $(nproc) * 66 / 100 ))
-    if
+    fi
   '';
 
   postInstall = ''
