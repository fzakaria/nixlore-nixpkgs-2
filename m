From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-gpu-tools: 1.25 -> 1.26
Date: Sat, 04 Sep 2021 07:59:43 +0000
Message-ID: <135931.c912930409@nixpkgs.nixlore.dev>
In-Reply-To: <135931@nixpkgs.nixlore.dev>
References: <135931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135931#issuecomment-912930409
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried `intel_gpu_top` and it works for me.

Documentation can be generated with the following change:
```diff
diff --git a/pkgs/development/tools/misc/intel-gpu-tools/default.nix b/pkgs/development/tools/misc/intel-gpu-tools/default.nix
index d7ee98db80a..eca59819ba0 100644
--- a/pkgs/development/tools/misc/intel-gpu-tools/default.nix
+++ b/pkgs/development/tools/misc/intel-gpu-tools/default.nix
@@ -19,6 +19,7 @@
 , procps
 , utilmacros
 , gtk-doc
+, docbook_xsl
 , openssl
 , peg
 , elfutils
@@ -44,7 +45,7 @@ stdenv.mkDerivation rec {
     sha256 = "1dwvxh1yplsh1a7h3gpp40g91v12cfxy6yy99s1v9yr2kwxikm1n";
   };
 
-  nativeBuildInputs = [ pkg-config utilmacros meson ninja flex bison gtk-doc docutils ];
+  nativeBuildInputs = [ pkg-config utilmacros meson ninja flex bison gtk-doc docutils docbook_xsl ];
   buildInputs = [
     libdrm
     libpciaccess
@@ -74,10 +75,6 @@ stdenv.mkDerivation rec {
 
   NIX_CFLAGS_COMPILE = [ "-Wno-error=array-bounds" ];
 
-  mesonFlags = [
-    "-Ddocs=disabled"
-  ];
-
   preConfigure = ''
     patchShebangs tests man
   '';
```
