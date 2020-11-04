From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Lean] incomplete derivation
Date: Wed, 04 Nov 2020 14:14:27 +0000
Message-ID: <102647.c721755807@nixpkgs.nixlore.dev>
In-Reply-To: <102647@nixpkgs.nixlore.dev>
References: <102647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102647#issuecomment-721755807
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch fixes all remaining issues, which proves that in NixOS 20.09 expression for Lean is broken:
```
--- default.nix~	1970-01-01 00:00:01.000000000 +0000
+++ default.nix	1970-01-01 00:00:01.000000000 +0000
@@ -15,8 +15,16 @@
   buildInputs = [ gmp ];
   enableParallelBuilding = true;
 
+  cmakeDir = "../src";
+
+  doCheck = true;
+
   preConfigure = ''
-    cd src
+    patchShebangs \
+      tests/lean/interactive \
+      tests/lean/widget
+    mv tests/lean/interactive/complete_trailing_period.lean \
+       tests/lean/interactive/complete_trailing_period.lean~
   '';
 
   postInstall = stdenv.lib.optionalString stdenv.isDarwin ''
```
