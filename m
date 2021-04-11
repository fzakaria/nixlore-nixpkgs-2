From: "Jade" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] callCabal2nix: detect invalid names and print a good error
Date: Sun, 11 Apr 2021 11:01:10 +0000
Message-ID: <119123.patch.9c21659fff55@nixpkgs.nixlore.dev>
In-Reply-To: <119123@nixpkgs.nixlore.dev>
References: <119123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119123/commits/9c21659fff55fb0b7d1fd618f840cf1eadffd79d
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A friend used an invalid haskell package name, which resulted in a very
bad error message from callCabal2nix, on account of them calling
`cabal init` from their project directory, `bad_name`, which generated a
`bad-name.cabal` file. They didn't notice and did something like
`callCabal2nix "bad_name" ./. {};` in their overlay, generating an
*atrocious* error message on the file not existing:

```
building '/nix/store/00000000000000000000000000000000-cabal2nix-bad_name.drv'...
installing
cabal2nix: nix-prefetch-url: createProcess: runInteractiveProcess: exec: does not exist (No such file or directory)
builder for '/nix/store/00000000000000000000000000000000-cabal2nix-bad_name.drv' failed with exit code 1
error: build of '/nix/store/00000000000000000000000000000000-cabal2nix-bad_name.drv' failed
```

We can and should detect this and throw an assertion explaining what
went wrong on our side.
---
 .../haskell-modules/make-package-set.nix      | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index 2641892672af..5a6fe8f26d93 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -204,6 +204,17 @@ in package-set { inherit pkgs lib callPackage; } self // {
     # Creates a Haskell package from a source package by calling cabal2nix on the source.
     callCabal2nixWithOptions = name: src: extraCabal2nixOptions: args:
       let
+        # Haskell package names must consist of one or more dash separated
+        # groups (that are not only numbers, hence the middle match of one
+        # alphabetic character before allowing any other legal character).
+        # See https://www.haskell.org/cabal/release/latest/doc/users-guide/developing-packages.html#package-names-and-versions
+        #
+        # If this constraint is violated, cabal2nix can fail in unfortunate
+        # ways or change the name of the package to fit the format.  It's
+        # better to fail and tell the user what happened.
+        nameRe = "^[[:digit:]]*[[:alpha:]][[:alnum:]]*(-[[:digit:]]*[[:alpha:]][[:alnum:]]*)*$";
+        nameIsOk = name: builtins.isList (builtins.match nameRe name);
+
         filter = path: type:
                    pkgs.lib.hasSuffix "${name}.cabal" path ||
                    baseNameOf path == "package.yaml";
@@ -213,9 +224,11 @@ in package-set { inherit pkgs lib callPackage; } self // {
                   then pkgs.lib.cleanSourceWith { inherit src filter; }
                 else src;
         };
-      in overrideCabal (callPackageKeepDeriver expr args) (orig: {
-           inherit src;
-         });
+      in
+        assert (lib.assertMsg (nameIsOk name) "Invalid name of Haskell package: ${name}");
+          overrideCabal (callPackageKeepDeriver expr args) (orig: {
+            inherit src;
+          });
 
     callCabal2nix = name: src: args: self.callCabal2nixWithOptions name src "" args;
 
