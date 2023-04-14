From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] lanzaboote: init at 0.3.0
Date: Fri, 14 Apr 2023 12:33:16 +0000
Message-ID: <226145.patch.c29dfa75449d@nixpkgs.nixlore.dev>
In-Reply-To: <226145@nixpkgs.nixlore.dev>
References: <226145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226145/commits/c29dfa75449d02af0064a66c5820cdda656a8204
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/lanzaboote/default.nix | 23 +++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/misc/lanzaboote/default.nix b/pkgs/tools/misc/lanzaboote/default.nix
index edf36b6a4829..3aea9b4681f8 100644
--- a/pkgs/tools/misc/lanzaboote/default.nix
+++ b/pkgs/tools/misc/lanzaboote/default.nix
@@ -1,25 +1,28 @@
-{ rustPlatform, stdenv, fetchFromGitHub, lib }: rustPlatform.buildRustPackage rec {
+{ rustPlatform, stdenv, fetchFromGitHub, lib, breakpointHook }: rustPlatform.buildRustPackage {
   pname = "lanzaboote-stub";
-  version = "0.2.0";
+  version = "0.3.0";
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = "lanzaboote";
-    rev = "v${version}";
-    hash = "sha256-PHnTsEOF5AzGJyc5E80L2aik3MsZ9G6EjZZg2dkh3vI=";
+    rev = "83a357eb7c261c82e2fa6412216b3c4f8f0d1d18";
+    hash = "sha256-jWmTTUejSCa5qO0D/FJMbgXKdFEllRdvA+jG0KX+MfY=";
   };
   sourceRoot = "source/rust/stub";
 
-  cargoHash = "sha256-84KwSNnnW167KiyCgHDk7bDEUlYuS+TGtFKh3sMQOKo=";
+  cargoHash = "sha256-FlnheCgowYsEHcFMn6k8ESxDuggbO4tNdQlOjUIj7oE=";
 
-
-  # Needs unstable (TODO: remove this hack):
-  RUSTC_BOOTSTRAP = 1;
   # TODO: limit supported platforms to UEFI
   meta.platforms = lib.platforms.all;
 
-
   # `cc-wrapper`/our clang doesn't understand MSVC link opts (hack):
-  RUSTFLAGS = "-C linker=${stdenv.cc.targetPrefix}ld.lld -C linker-flavor=ld.lld";
+  RUSTFLAGS = "-Clinker=${stdenv.cc.targetPrefix}ld.lld -Clinker-flavor=lld-link";
+
+  # `/`-style parameters are confused for bad paths.
+  NIX_ENFORCE_PURITY = 0;
+  hardeningDisable = [ "all" ];
+  auditable = false;
+
+  # nativeBuildInputs = [ breakpointHook ];
 
   # Note: broken on i686-uefi: `flush_instruction_cache` is called but not
   # defined
