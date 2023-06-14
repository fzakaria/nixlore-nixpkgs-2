From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/23] build-rust-package: by default set well known environment variables to build with system libraries
Date: Wed, 14 Jun 2023 23:33:31 +0000
Message-ID: <237849.patch.1ebb0b735451@nixpkgs.nixlore.dev>
In-Reply-To: <237849@nixpkgs.nixlore.dev>
References: <237849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237849/commits/1ebb0b7354510c99e757a1e6ddb5e6cb5fd5e4a7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/rust/build-rust-package/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index aa620132c1af..c84f57ffff49 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -46,6 +46,7 @@
 , checkFeatures ? buildFeatures
 , useNextest ? false
 , auditable ? !cargo-auditable.meta.broken
+, useSystemLibraries ? true
 
 , depsExtraArgs ? {}
 
@@ -169,4 +170,12 @@ stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "carg
       "wasm32-wasi"
     ];
   } // meta;
-})
+} // lib.optionalAttrs useSystemLibraries (
+# doesn't work on darwin
+lib.optionalAttrs stdenv.isLinux {
+  OPENSSL_NO_VENDOR = 1;
+} // {
+  RUSTONIG_SYSTEM_LIBONIG = true;
+  SODIUM_USE_PKG_CONFIG = true;
+  ZSTD_SYS_USE_PKG_CONFIG = true;
+}))
