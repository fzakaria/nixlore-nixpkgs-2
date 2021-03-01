From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnustep.(base|gui): fix icu 68 compatibility
Date: Mon, 01 Mar 2021 01:55:20 +0000
Message-ID: <114667.rc584403476@nixpkgs.nixlore.dev>
In-Reply-To: <114667.patch.47bae87b758f@nixpkgs.nixlore.dev>
References: <114667@nixpkgs.nixlore.dev> <114667.patch.47bae87b758f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114667#discussion_r584403476
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnustep/base/default.nix b/pkgs/desktops/gnustep/base/default.nix
> @@ -35,6 +35,10 @@ gsmakeDerivation {
>    ];
>    patches = [ ./fixup-paths.patch ];
>  
> +  postPatch = ''
> +    find -name '*.m' -exec sed -i 's|FALSE|false|g;s|TRUE|true|g' {} +

Would you mind applying https://github.com/gnustep/libs-base/commit/06fa7792a51cb970e5d010a393cb88eb127830d7 instead?
```diff
diff --git i/pkgs/desktops/gnustep/base/default.nix w/pkgs/desktops/gnustep/base/default.nix
index 158971655b5..8c312d1faa2 100644
--- i/pkgs/desktops/gnustep/base/default.nix
+++ w/pkgs/desktops/gnustep/base/default.nix
@@ -1,7 +1,7 @@
 { aspell, audiofile
 , gsmakeDerivation
 , cups
-, fetchurl
+, fetchurl, fetchpatch
 , gmp, gnutls
 , libffi, binutils-unwrapped
 , libjpeg, libtiff, libpng, giflib, libungif
@@ -33,7 +33,13 @@ gsmakeDerivation {
     portaudio
     libiberty
   ];
-  patches = [ ./fixup-paths.patch ];
+  patches = [
+    ./fixup-paths.patch
+    (fetchpatch {
+      url = "https://github.com/gnustep/libs-base/commit/06fa7792a51cb970e5d010a393cb88eb127830d7.patch";
+      sha256 = "150n1sa34av9ywc04j36jvj7ic9x6pgr123rbn2mx5fj76q23852";
+    })
+  ];
```
