From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rust/cargo.nix: disable audit if audit.meta.broken
Date: Sat, 22 Apr 2023 20:56:44 +0000
Message-ID: <227683.patch.ad3a53265807@nixpkgs.nixlore.dev>
In-Reply-To: <227683@nixpkgs.nixlore.dev>
References: <227683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227683/commits/ad3a53265807daf53c1e64482ad710a93fe8f1ce
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not much point in auditing things that can't be built.
---
 pkgs/development/compilers/rust/cargo.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
index 7c094ac4ef9c..705d172e4fcf 100644
--- a/pkgs/development/compilers/rust/cargo.nix
+++ b/pkgs/development/compilers/rust/cargo.nix
@@ -2,13 +2,13 @@
 , file, curl, pkg-config, python3, openssl, cmake, zlib
 , installShellFiles, makeWrapper, rustPlatform, rustc
 , CoreFoundation, Security
-, auditable ? true
+, auditable ? !cargo-auditable.meta.broken
 , cargo-auditable
 }:
 
-rustPlatform.buildRustPackage.override {
+rustPlatform.buildRustPackage.override (lib.optionalAttrs (!cargo-auditable.meta.broken) {
   cargo-auditable = cargo-auditable.bootstrap;
-} {
+}) {
   pname = "cargo";
   inherit (rustc) version src;
 
