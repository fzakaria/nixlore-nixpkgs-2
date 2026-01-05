From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: `overridePythonAttrs` should support `final: prev:` style overrides
Date: Mon, 05 Jan 2026 13:35:22 +0000
Message-ID: <258246.c3710451054@nixpkgs.nixlore.dev>
In-Reply-To: <258246@nixpkgs.nixlore.dev>
References: <258246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258246#issuecomment-3710451054
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this issue should be left open, as `overridePythonAttrs` still cannot use `final: prev:` style. With the following diff:
```diff
diff --git i/doc/languages-frameworks/python.section.md w/doc/languages-frameworks/python.section.md
index fa9f06744406..9ceff2a1314f 100644
--- i/doc/languages-frameworks/python.section.md
+++ w/doc/languages-frameworks/python.section.md
@@ -275,11 +275,11 @@ with import <nixpkgs> { };
     python =
       let
         packageOverrides = self: super: {
-          pandas = super.pandas.overridePythonAttrs (old: rec {
+          pandas = super.pandas.overridePythonAttrs (finalAttrs: prevAttrs: {
             version = "0.19.1";
             src = fetchPypi {
               pname = "pandas";
-              inherit version;
+              inherit (finalAttrs) version;
               hash = "sha256-JQn+rtpy/OA2deLszSKEuxyttqBzcAil50H+JDHUdCE=";
             };
           });
diff --git i/pkgs/top-level/all-packages.nix w/pkgs/top-level/all-packages.nix
index 45fda231747f..c476e05e4d17 100644
--- i/pkgs/top-level/all-packages.nix
+++ w/pkgs/top-level/all-packages.nix
@@ -6669,6 +6669,28 @@ with pkgs;
 
   botanEsdm = botan3.override { withEsdm = true; };
 
+  my-python = let
+    python =
+      let
+        packageOverrides = self: super: {
+          pandas = super.pandas.overridePythonAttrs (finalAttrs: prevAttrs: {
+            version = "0.19.1";
+            src = fetchPypi {
+              pname = "pandas";
+              inherit (finalAttrs) version;
+              hash = "sha256-JQn+rtpy/OA2deLszSKEuxyttqBzcAil50H+JDHUdCE=";
+            };
+          });
+        };
+      in
+      pkgs.python3.override {
+        inherit packageOverrides;
+        self = python;
+      };
+
+  in
+  python.withPackages (ps: [ ps.pandas ]);
+
   c-ares = callPackage ../development/libraries/c-ares { };
 
   c-aresMinimal = callPackage ../development/libraries/c-ares {
```
This command:
```sh
nix build -Lf. my-python
```
Fails:
```nix
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'python3-3.13.11-env'
         whose name attribute is located at /home/doron/repos/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'passAsFile' of derivation 'python3-3.13.11-env'
         at /home/doron/repos/nixpkgs/pkgs/build-support/trivial-builders/default.nix:81:9:
           80|         inherit buildCommand name;
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);
             |         ^
           82|       }

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: expected a set but found a function: «lambda @ /home/doron/repos/nixpkgs/pkgs/top-level/all-packages.nix:6676:66»
```
