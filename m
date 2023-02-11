From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rustup: build only with 2/3 of the cores to avoid OOM
Date: Sat, 11 Feb 2023 20:25:28 +0000
Message-ID: <215871.patch.3ef167856dc8@nixpkgs.nixlore.dev>
In-Reply-To: <215871@nixpkgs.nixlore.dev>
References: <215871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215871/commits/3ef167856dc84657ec596e58c1d4e99e4780a61a
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/rustup/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/tools/rust/rustup/default.nix b/pkgs/development/tools/rust/rustup/default.nix
index 6f9466b60d20..9cb2fa8b9b19 100644
--- a/pkgs/development/tools/rust/rustup/default.nix
+++ b/pkgs/development/tools/rust/rustup/default.nix
@@ -57,6 +57,16 @@ rustPlatform.buildRustPackage rec {
 
   doCheck = !stdenv.isAarch64 && !stdenv.isDarwin;
 
+  # Currently rustup requires 1GB per compile thread, which exceed's some
+  # contributors memory. Therefore we limit parallism to 2/3 of the available
+  # cores. This is a bit adhoc based on current common hardware configuration
+  # and might need to be adjusted in future.
+  preBuild = ''
+    if [[ "$NIX_BUILD_CORES" -ge "$(nproc)" ]]; then
+      (( NIX_BUILD_CORES = $(nproc) * 66 / 100 ))
+    if
+  '';
+
   postInstall = ''
     pushd $out/bin
     mv rustup-init rustup
