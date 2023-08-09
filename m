From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Wed, 09 Aug 2023 21:43:43 +0000
Message-ID: <246577.r1570608611@nixpkgs.nixlore.dev>
In-Reply-To: <246577@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#pullrequestreview-1570608611
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This PR allows me to build a statically linked `hello` with clang16 with the following extra modifications:

```diff
diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index f29bdf671c8c..9c8ff82e1ec4 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -61,7 +61,8 @@ rec {
       if stdenv.hostPlatform.isDarwin
       then throw "Cannot build fully static binaries on Darwin/macOS"
       else (mkDerivationSuper args).overrideAttrs(finalAttrs: {
-        NIX_CFLAGS_LINK = toString (finalAttrs.NIX_CFLAGS_LINK or "") + " -static";
+        NIX_CFLAGS_LINK = toString (finalAttrs.NIX_CFLAGS_LINK or "") + " -static -Wl,--no-dynamic-linker";
       } // lib.optionalAttrs (!(finalAttrs.dontAddStaticConfigureFlags or false)) {
         configureFlags = (finalAttrs.configureFlags or []) ++ [
             "--disable-shared" # brrr...
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3b27655c631b..4623e93080df 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16306,7 +16306,7 @@ with pkgs;
       /**/ if platform.isDarwin then 11
       else if platform.isFreeBSD then 12
       else if platform.isAndroid then 12
-      else if platform.isLinux then 11
+      else if platform.isLinux then 16
       else if platform.isWasm then 12
       else 14;
     # We take the "max of the mins". Why? Since those are lower bounds of the
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 3886ae04e492..65dda7012363 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -269,6 +269,24 @@ let
         gcc.abi = "elfv2";
       };
     });
+
+    # Fully static packages built with clang.
+    # Currently uses Musl on Linux (couldn’t get static glibc to work).
+    pkgsStaticLLVM = nixpkgsFun ({
+      overlays = [ (self': super': {
+        pkgsStaticLLVM = super';
+      })] ++ overlays;
+      crossSystem = {
+        useLLVM = true;
+        isStatic = true;
+        parsed =
+          if stdenv.isLinux
+          then makeMuslParsedPlatform stdenv.hostPlatform.parsed
+          else stdenv.hostPlatform.parsed;
+      } // lib.optionalAttrs (stdenv.hostPlatform.system == "powerpc64-linux") {
+        gcc.abi = "elfv2";
+      };
+    });
   };
 
   # The complete chain of package set builders, applied from top to bottom.
```

That is pretty great!

Reviewed-by: tobim <tobim@users.noreply.github.com>
