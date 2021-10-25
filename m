From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stdenv: DO NOT MERGE: require "big-parallel" machines to run most derivations
Date: Mon, 25 Oct 2021 22:47:21 +0000
Message-ID: <142904.patch.a5cef9f1d25d@nixpkgs.nixlore.dev>
In-Reply-To: <142904@nixpkgs.nixlore.dev>
References: <142904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142904/commits/a5cef9f1d25ddf4fcba18cbe3cebcdc9b99e0fa6
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid jobs with small parallelism on hydra (-j2) and try hard to
use only bug machines. It will make the run slower, but will hopefully
get more useful results.
---
 pkgs/stdenv/generic/make-derivation.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 49737299fc48..9cd53bd7a58b 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -318,7 +318,8 @@ else let
     } // lib.optionalAttrs (hardeningDisable != [] || hardeningEnable != [] || stdenv.hostPlatform.isMusl) {
       NIX_HARDENING_ENABLE = enabledHardeningOptions;
     } // lib.optionalAttrs (stdenv.hostPlatform.isx86_64 && stdenv.hostPlatform ? gcc.arch) {
-      requiredSystemFeatures = attrs.requiredSystemFeatures or [] ++ [ "gccarch-${stdenv.hostPlatform.gcc.arch}" ];
+      # Prefer --cores <a-lot> on hyrda
+      requiredSystemFeatures = attrs.requiredSystemFeatures or [] ++ [ "gccarch-${stdenv.hostPlatform.gcc.arch}" ] ++ [ "big-parallel" ];
     } // lib.optionalAttrs (stdenv.buildPlatform.isDarwin) {
       inherit __darwinAllowLocalNetworking;
       # TODO: remove lib.unique once nix has a list canonicalization primitive
