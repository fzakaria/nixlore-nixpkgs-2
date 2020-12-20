From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] buildGoModule: disallow goPackagePath
Date: Sun, 20 Dec 2020 11:29:50 +0000
Message-ID: <107249.patch.863706ef307a@nixpkgs.nixlore.dev>
In-Reply-To: <107249@nixpkgs.nixlore.dev>
References: <107249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107249/commits/863706ef307a4fa62370b7ee0db85f10a422e880
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is unnecessary with `buildGoModule`, it's usually cruft from `buildGoPackage` conversions.
---
 pkgs/development/go-modules/generic/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index 3714a1f6f0fb..58716d371709 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -36,6 +36,9 @@
 
 , meta ? {}
 
+# Not needed with buildGoModule
+, goPackagePath ? null
+
 , ... }@args':
 
 with builtins;
@@ -242,5 +245,7 @@ let
   });
 in if disabled then
   throw "${package.name} not supported for go ${go.meta.branch}"
+else if (goPackagePath != null) then
+  throw "`goPackagePath` not needed with `buildGoModule`"
 else
   package
