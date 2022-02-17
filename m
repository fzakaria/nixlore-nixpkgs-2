From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.makeExtensible: make the extender available in the fixed point
Date: Thu, 17 Feb 2022 11:58:55 +0000
Message-ID: <160459.patch.73031b61b977@nixpkgs.nixlore.dev>
In-Reply-To: <160459@nixpkgs.nixlore.dev>
References: <160459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160459/commits/73031b61b97798803acffa36132666721960fee3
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
