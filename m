From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] make-derivation.nix: Remove unnecessary TODO
Date: Tue, 20 Apr 2021 11:53:37 +0000
Message-ID: <119942.patch.41b3688ba122@nixpkgs.nixlore.dev>
In-Reply-To: <119942@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942/commits/41b3688ba1222b61d19e6f810c9a1867eef69141
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The goal was to keep the number of calls to a minimum, but that
would come at the cost of clobbering git blame and possibly not
improving readability.
---
 pkgs/stdenv/generic/make-derivation.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index ac661d9429ff..afb6eed632a9 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -10,7 +10,7 @@ let
     inherit (stdenv) hostPlatform;
   };
 
-  makeOverlayable = mkDerivationSimple: # TODO(@robert): turn mkDerivationSimple into let binding.
+  makeOverlayable = mkDerivationSimple:
     fnOrAttrs:
       if builtins.isFunction fnOrAttrs
       then makeDerivationExtensible mkDerivationSimple fnOrAttrs
@@ -65,7 +65,6 @@ let
 
 in
 
-# TODO(@roberth): inline makeOverlayable; reindenting whole rest of this file.
 makeOverlayable (overrideAttrs:
 
 
