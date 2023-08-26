From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] default-crate-overrides: add libseat-sys
Date: Sat, 26 Aug 2023 07:51:52 +0000
Message-ID: <251534.patch.2ea678ed48b5@nixpkgs.nixlore.dev>
In-Reply-To: <251534@nixpkgs.nixlore.dev>
References: <251534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251534/commits/2ea678ed48b5c710b6561530d6a40808d7dc4d7b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed for building `cosmic-comp` using `crate2nix` instead
of `buildRustPackage` (like
https://github.com/NixOS/nixpkgs/pull/251365/ does).
---
 pkgs/build-support/rust/default-crate-overrides.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index f04eeeaa9bf5f..92c71dfc059ce 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -40,6 +40,7 @@
 , autoconf
 , automake
 , libtool
+, seatd # =libseat
 , ...
 }:
 
@@ -172,6 +173,11 @@ in
     buildInputs = [ openssl zlib libgit2 ];
   };
 
+  libseat-sys = attrs: {
+    nativeBuildInputs = [ pkg-config ];
+    buildInputs = [ seatd ];
+  };
+
   libsqlite3-sys = attrs: {
     nativeBuildInputs = [ pkg-config ];
     buildInputs = [ sqlite ];
