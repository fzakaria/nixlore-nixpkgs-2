From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: let overrideAttrs accept attrset OR function
Date: Wed, 17 Nov 2021 03:32:17 +0000
Message-ID: <146347.patch.074d047507f8@nixpkgs.nixlore.dev>
In-Reply-To: <146347@nixpkgs.nixlore.dev>
References: <146347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146347/commits/074d047507f88b809fd37784c6085ece6caef16c
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes overrideAttrs usable in the same way that `override` can be used.
It allows the first argument of `overrideAttrs` to be either a function
or an attrset, instead of only a function:

hello.overrideAttrs (old: { postBuild = "echo hello"; })
hello.overrideAttrs { postBuild = "echo hello"; }

Previously only the first example was possible.

Co-authored-by: adisbladis <adisbladis@gmail.com>
---
 pkgs/stdenv/generic/make-derivation.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 8fa306370494..8d9d3c7c7bae 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -378,7 +378,12 @@ in
 lib.extendDerivation
   validity.handled
   ({
-     overrideAttrs = f: stdenv.mkDerivation (attrs // (f attrs));
+      overrideAttrs = f: let
+        f' =
+          if builtins.typeOf f == "set"
+          then (if lib.hasAttr "__functor" f then f else (_: f))
+          else f;
+      in stdenv.mkDerivation (attrs // (f' attrs));
 
      # A derivation that always builds successfully and whose runtime
      # dependencies are the original derivations build time dependencies
