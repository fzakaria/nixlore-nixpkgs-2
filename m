From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librsvg: move `vala` to `buildInputs` to fix cross compilation
Date: Sat, 11 Mar 2023 00:52:41 +0000
Message-ID: <220583.patch.5c99f564daf3@nixpkgs.nixlore.dev>
In-Reply-To: <220583@nixpkgs.nixlore.dev>
References: <220583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220583/commits/5c99f564daf375edb6521b1eef3adc001059d7d6
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in #220499 the vala feature was enabled on cross-compiled builds.
before this, cross-compiled builds didn't use vala, hiding the error.
---
 pkgs/development/libraries/librsvg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
index 6dbe9055db98..c746a0052f62 100644
--- a/pkgs/development/libraries/librsvg/default.nix
+++ b/pkgs/development/libraries/librsvg/default.nix
@@ -60,7 +60,6 @@ stdenv.mkDerivation rec {
     rustc
     cargo-auditable-cargo-wrapper
     python3Packages.docutils
-    vala
     rustPlatform.cargoSetupHook
   ] ++ lib.optionals withIntrospection [
     gobject-introspection
@@ -72,6 +71,7 @@ stdenv.mkDerivation rec {
     bzip2
     pango
     libintl
+    vala
   ] ++ lib.optionals stdenv.isDarwin [
     ApplicationServices
     Foundation
