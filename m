From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsStatic` shouldn't imply musl.
Date: Sun, 16 Oct 2022 23:57:26 +0000
Message-ID: <196329.c1280098715@nixpkgs.nixlore.dev>
In-Reply-To: <196329@nixpkgs.nixlore.dev>
References: <196329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196329#issuecomment-1280098715
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this is all that should be needed to make the pkgsStatic package set use static glibc.

```diff
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -250,7 +250,6 @@ let
     extend = f: self.appendOverlays [f];
 
     # Fully static packages.
-    # Currently uses Musl on Linux (couldn’t get static glibc to work).
     pkgsStatic = nixpkgsFun ({
       overlays = [ (self': super': {
         pkgsStatic = super';
@@ -258,9 +257,7 @@ let
     } // lib.optionalAttrs stdenv.hostPlatform.isLinux {
       crossSystem = {
         isStatic = true;
-        parsed = makeMuslParsedPlatform stdenv.hostPlatform.parsed;
-      } // lib.optionalAttrs (stdenv.hostPlatform.system == "powerpc64-linux") {
-        gcc.abi = "elfv2";
+        parsed = stdenv.hostPlatform.parsed;
       };
     });
   };
```

This currently fails to build static glibc during stdenv bootstrap.
