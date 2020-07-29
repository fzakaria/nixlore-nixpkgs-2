From: "Lily Ballard" <lily@sb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] stdenv.mkDerivation: Allow overrideAttrs to take `self: super:`
Date: Wed, 29 Jul 2020 22:33:52 +0000
Message-ID: <94198.patch.5145abeeef2d@nixpkgs.nixlore.dev>
In-Reply-To: <94198@nixpkgs.nixlore.dev>
References: <94198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94198/commits/5145abeeef2d0c3431784ad0c7244bb9f5d82830
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

overrideAttrs normally only takes a single `super:` attribute. With this
change it can now optionally take `self: super:` instead. This is
detected by checking if the result of passing `super` is a function.
---
 pkgs/stdenv/generic/make-derivation.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index aa9904b428e2..a31ec6838ec2 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -354,6 +354,13 @@ in rec {
     attrs:
     let
       attrFun = if lib.isFunction attrs then attrs else (_: attrs);
-      overrideAttrs = f: mkDerivation (self: let super = attrFun self; in super // (f super));
+      overrideAttrs = f: mkDerivation (self:
+        let
+          super = attrFun self;
+          f' = f super;
+          feval = if lib.isFunction f'
+            then f self super # it's a new-style `self: super:` function
+            else f'; # it's an old-style `super:` function
+        in super // feval);
     in mkDerivation' (lib.fix attrFun) overrideAttrs;
 }
