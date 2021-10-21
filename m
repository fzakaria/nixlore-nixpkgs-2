From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv.mkDerivation: default meta.mainProgram to pname
Date: Thu, 21 Oct 2021 14:16:41 +0000
Message-ID: <142474.patch.734f1a4cfb86@nixpkgs.nixlore.dev>
In-Reply-To: <142474@nixpkgs.nixlore.dev>
References: <142474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142474/commits/734f1a4cfb86b30756ee15f3bbdbb6e919aa1f58
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 56cfa0c503f8..600374b89ae4 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -357,6 +357,7 @@ else let
         in [( lib.findFirst hasOutput null (["bin" "out"] ++ outputs) )]
           ++ lib.optional (hasOutput "man") "man";
     }
+    // lib.optionalAttrs (attrs ? pname) { mainProgram = attrs.pname; }
     // attrs.meta or {}
     # Fill `meta.position` to identify the source location of the package.
     // lib.optionalAttrs (pos != null) {
