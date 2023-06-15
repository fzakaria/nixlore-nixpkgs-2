From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rust/default-crate-overrides: add zstd-sys
Date: Thu, 15 Jun 2023 19:46:28 +0000
Message-ID: <237967.patch.8bec0f9f870a@nixpkgs.nixlore.dev>
In-Reply-To: <237967@nixpkgs.nixlore.dev>
References: <237967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237967/commits/8bec0f9f870a732ff9c717204ab14fcb3b904637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default-crate-overrides.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index 4285e69ebbb1..8dd518789e8f 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -41,6 +41,7 @@
 , sqlite
 , udev
 , zlib
+, zstd
 }:
 
 let
@@ -307,4 +308,10 @@ in
   xcb = attrs: {
     buildInputs = [ python3 ];
   };
+
+  zstd-sys = attrs: {
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+    nativeBuildInputs = [ pkg-config ];
+    buildInputs = [ zstd ];
+  };
 }
