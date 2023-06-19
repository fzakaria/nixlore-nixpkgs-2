From: "yvt" <i@yvt.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitui: apply extrawurst/gitui#1646
Date: Mon, 19 Jun 2023 14:49:14 +0000
Message-ID: <238595.patch.3d3c875a2146@nixpkgs.nixlore.dev>
In-Reply-To: <238595@nixpkgs.nixlore.dev>
References: <238595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238595/commits/3d3c875a2146657c8b01e242c4a8187954cb3a75
X-GitHub-Login: yvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes test failure in `test_visualize_newline` by backporting the patch
from <https://github.com/extrawurst/gitui/pull/1646>.
---
 pkgs/applications/version-management/gitui/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/version-management/gitui/default.nix b/pkgs/applications/version-management/gitui/default.nix
index a161fb2c6b1b..74586e996e2a 100644
--- a/pkgs/applications/version-management/gitui/default.nix
+++ b/pkgs/applications/version-management/gitui/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , rustPlatform
 , fetchFromGitHub
+, fetchpatch
 , libiconv
 , openssl
 , pkg-config
@@ -23,6 +24,15 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "sha256-MZrx72poA6uOIulWIQkfOr9gy5qr5f61UtLITfES/rk=";
 
+  patches = [
+    # Fix errors in test `test_visualize_newline` on Rust 1.70
+    # <https://github.com/extrawurst/gitui/pull/1646>
+    (fetchpatch {
+      url = "https://github.com/extrawurst/gitui/commit/c1e3e978a225d57bf365f61e0d35394ad1e85950.patch";
+      hash = "sha256-N1dkEbjsUpBnAbXhk0qyywbjZoMkTVGNM6EDAKdwNi0=";
+    })
+  ];
+
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ openssl ]
