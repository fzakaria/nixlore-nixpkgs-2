From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] build-rust-crate: add global libiconv darwin buildInputs
Date: Wed, 01 Sep 2021 06:28:49 +0000
Message-ID: <136353.patch.0fe1b38ebc0d@nixpkgs.nixlore.dev>
In-Reply-To: <136353@nixpkgs.nixlore.dev>
References: <136353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136353/commits/0fe1b38ebc0d3b11ebd9e4f00af158ab10ec7e53
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/build-rust-crate/default.nix | 3 ++-
 pkgs/build-support/rust/default-crate-overrides.nix  | 3 +--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
index ac4b79ae4d88..13b153315f7f 100644
--- a/pkgs/build-support/rust/build-rust-crate/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/default.nix
@@ -13,6 +13,7 @@
 , rust
 , cargo
 , jq
+, libiconv
 }:
 
 let
@@ -258,7 +259,7 @@ crate_: lib.makeOverridable
       version = crate.version;
       depsBuildBuild = [ pkgsBuildBuild.stdenv.cc ];
       nativeBuildInputs = [ rust stdenv.cc cargo jq ] ++ (crate.nativeBuildInputs or [ ]) ++ nativeBuildInputs_;
-      buildInputs = (crate.buildInputs or [ ]) ++ buildInputs_;
+      buildInputs = lib.optionals stdenv.isDarwin [ libiconv ] ++ (crate.buildInputs or [ ]) ++ buildInputs_;
       dependencies = map lib.getLib dependencies_;
       buildDependencies = map lib.getLib buildDependencies_;
 
diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index bed4fda092a9..e14cbcc1183d 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -3,7 +3,6 @@
 , pkg-config
 , curl
 , darwin
-, libiconv
 , libgit2
 , libssh2
 , openssl
@@ -40,7 +39,7 @@ in
 
   cargo = attrs: {
     buildInputs = [ openssl zlib curl ]
-      ++ lib.optionals stdenv.isDarwin [ CoreFoundation Security libiconv ];
+      ++ lib.optionals stdenv.isDarwin [ CoreFoundation Security ];
   };
 
   libz-sys = attrs: {
