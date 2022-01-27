From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lib.makeExtensible: make the extender available in the fixed point
Date: Thu, 27 Jan 2022 21:08:38 +0000
Message-ID: <157056.patch.457622b3f01c@nixpkgs.nixlore.dev>
In-Reply-To: <157056@nixpkgs.nixlore.dev>
References: <157056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157056/commits/457622b3f01c5ea3a1baca6f6f634b430b4e4235
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is necessary for `lib` to still be extensible in the modules
evaluated by `evalModules`.
Also inline the call to `fix'` for performance.
---
 lib/fixed-points.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
index bf1567a22a66..2dfc2ad9db7e 100644
--- a/lib/fixed-points.nix
+++ b/lib/fixed-points.nix
@@ -107,7 +107,10 @@ rec {
   # Same as `makeExtensible` but the name of the extending attribute is
   # customized.
   makeExtensibleWithCustomName = extenderName: rattrs:
-    fix' rattrs // {
-      ${extenderName} = f: makeExtensibleWithCustomName extenderName (extends f rattrs);
-   };
+    let
+      self = rattrs self // {
+        ${extenderName} = f: makeExtensibleWithCustomName extenderName (extends f rattrs);
+        __unfix__ = rattrs; # TODO: remove this?
+      };
+    in self;
 }
