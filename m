From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stdenv/make-derivation: add -static to name if building statically
Date: Tue, 13 Apr 2021 10:38:53 +0000
Message-ID: <119317.patch.851c0f1cb782@nixpkgs.nixlore.dev>
In-Reply-To: <119317@nixpkgs.nixlore.dev>
References: <119317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119317/commits/851c0f1cb782bcc476ec115a72d0329da4af68dc
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 65ef2ea28347..74609412782c 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -196,8 +196,9 @@ in rec {
         // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
           name =
             let
+              staticMarker = lib.optionalString stdenv.hostPlatform.isStatic "-static";
               name' = attrs.name or
-                "${attrs.pname}-${attrs.version}";
+                "${attrs.pname}${staticMarker}-${attrs.version}";
               # Fixed-output derivations like source tarballs shouldn't get a host
               # suffix. But we have some weird ones with run-time deps that are
               # just used for their side-affects. Those might as well since the
