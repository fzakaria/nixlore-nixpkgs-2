From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rustc.x86_64-darwin` presumably failing on M1 machines
Date: Thu, 22 Sep 2022 23:48:57 +0000
Message-ID: <162137.c1255665588@nixpkgs.nixlore.dev>
In-Reply-To: <162137@nixpkgs.nixlore.dev>
References: <162137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162137#issuecomment-1255665588
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `JEMALLOC_SYS_WITH_LG_VADDR=47;` in the `rustc.nix` derivation seems to work for me to build `rustc.x86_64-darwin` under Rosetta 2. See below for an attempt at a patch. It would be good if someone else on aarch64-darwin hardware could test and confirm. (Also if this is the right approach.)

```
diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 5fd37416074..92dfa6bc877 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -18,7 +18,7 @@
 let
   inherit (lib) optionals optional optionalString concatStringsSep;
   inherit (darwin.apple_sdk.frameworks) Security;
-in stdenv.mkDerivation rec {
+in stdenv.mkDerivation ({
   pname = "rustc";
   inherit version;
 
@@ -197,4 +197,9 @@ in stdenv.mkDerivation rec {
     license = [ licenses.mit licenses.asl20 ];
     platforms = platforms.linux ++ platforms.darwin;
   };
-}
+} // lib.optionalAttrs stdenv.isDarwin {
+  # jemalloc’s configure script misdetects the virtual address size on Darwin under Rosetta 2.
+  # See https://github.com/jemalloc/jemalloc/issues/1997
+  # Using a value of 48 should work on both aarch64-darwin and x86_64-darwin.
+  JEMALLOC_SYS_WITH_LG_VADDR=48;
+})
```

Edit: updated patch
