From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rust/default-crate-overrides: add onig_sys
Date: Thu, 15 Jun 2023 19:46:27 +0000
Message-ID: <237967.patch.25e2d9ba2721@nixpkgs.nixlore.dev>
In-Reply-To: <237967@nixpkgs.nixlore.dev>
References: <237967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237967/commits/25e2d9ba2721800e08bfc5dcf3920efdaf4669cf
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default-crate-overrides.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index 68e36e5cc38b..4285e69ebbb1 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -30,6 +30,7 @@
 , linux-pam
 , llvmPackages
 , nettle
+, oniguruma
 , openssl
 , pango
 , pkg-config
@@ -207,6 +208,12 @@ in
     LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
   };
 
+  onig_sys = attrs: {
+    RUSTONIG_SYSTEM_LIBONIG = true;
+    nativeBuildInputs = [ pkg-config ];
+    buildInputs = [ oniguruma ];
+  };
+
   openssl = attrs: {
     buildInputs = [ openssl ];
   };
