From: "Mika Tammi" <mika.tammi@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librsvg: fix cross-compilation
Date: Sat, 11 Mar 2023 19:22:42 +0000
Message-ID: <220719.patch.b234bf03bc3e@nixpkgs.nixlore.dev>
In-Reply-To: <220719@nixpkgs.nixlore.dev>
References: <220719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220719/commits/b234bf03bc3e55c503abd6c9c9545cc7be259e85
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Mika Tammi <mika.tammi@unikie.com>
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
