From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ocamlPackages.janeStreet: remove self - super distinction
Date: Fri, 19 Feb 2021 15:35:47 +0000
Message-ID: <113696.patch.1a448090b9ce@nixpkgs.nixlore.dev>
In-Reply-To: <113696@nixpkgs.nixlore.dev>
References: <113696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113696/commits/1a448090b9ce35addb95a0f9e7494d216f9afd05
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, we inherited non-janestreet ocaml dependencies from super
and janestreet dependencies from self which always was super.janeStreet.

This behavior is however not really what we want due to liftJaneStreet:
Users and other packages will use ocamlPackages.base etc. instead of
ocamlPackages.janeStreet.base and the like. Consequently they also would
override the top-level attributes which would mean that other janestreet
packages would not pick up on it however.

As a consequence however, overriding ocamlPackages.janeStreet.base
doesn't work. Since this was never possible, I don't think this is an
issue. It is probably a good idea to deprecate that set anyways and
printing a warning when it is used via trace.

janeStreet_0_9_0 is unchanged as the disticniton between self and super
makes sense for it.

Below is an example showing how overriding would work from an user's
perspective:

test-overlay.nix:

    self: super: {
      ocamlPackages = super.ocamlPackages.overrideScope (old: _: {
        base = old.base.overrideAttrs (_: {
          meta.broken = true;
        });
      });
    }

nix-repl> (import ./. { overlays = [ (import ./test-overlay.nix) ]; }).ocamlPackages.
stdio
error: Package ‘ocaml4.10.0-base-0.14.0’ in /home/lukas/src/nix/nixpkgs/pkgs/development/ocaml-modules/janestreet/janePackage_0_14.nix:12 is marked as broken, refusing to evaluate.

a) To temporarily allow broken packages, you can use an environment variable
   for a single invocation of the nix tools.

     $ export NIXPKGS_ALLOW_BROKEN=1

b) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.
---
 .../ocaml-modules/janestreet/0.12.nix         | 12 --------
 .../ocaml-modules/janestreet/0.14.nix         | 28 -------------------
 .../ocaml-modules/janestreet/default.nix      | 20 -------------
 pkgs/top-level/ocaml-packages.nix             |  9 ++----
 4 files changed, 3 insertions(+), 66 deletions(-)

diff --git a/pkgs/development/ocaml-modules/janestreet/0.12.nix b/pkgs/development/ocaml-modules/janestreet/0.12.nix
index 608a987e05eb..10d8886d9947 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.12.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.12.nix
@@ -1,19 +1,7 @@
 { self
-, super
 , openssl
 }:
 
-let
-  inherit (super)
-    janePackage
-    ctypes
-    num
-    octavius
-    ppxlib
-    re
-    ;
-in
-
 with self;
 
 {
diff --git a/pkgs/development/ocaml-modules/janestreet/0.14.nix b/pkgs/development/ocaml-modules/janestreet/0.14.nix
index 37692e893000..eb429b2bb6dc 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.14.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.14.nix
@@ -1,36 +1,8 @@
 { self
-, super
 , openssl
 , zstd
 }:
 
-let
-  inherit (super)
-    janePackage
-    alcotest
-    angstrom
-    angstrom-async
-    base64
-    cryptokit
-    ctypes
-    dune-configurator
-    faraday
-    inotify
-    js_of_ocaml
-    js_of_ocaml-ppx
-    lambdasoup
-    magic-mime
-    num
-    octavius
-    ppxlib
-    re
-    tyxml
-    uri-sexp
-    zarith
-    ounit
-    ;
-in
-
 with self;
 
 {
diff --git a/pkgs/development/ocaml-modules/janestreet/default.nix b/pkgs/development/ocaml-modules/janestreet/default.nix
index 1f3016b28786..679ef4a58e48 100644
--- a/pkgs/development/ocaml-modules/janestreet/default.nix
+++ b/pkgs/development/ocaml-modules/janestreet/default.nix
@@ -1,27 +1,7 @@
 { self
-, super
 , openssl
 }:
 
-let
-  inherit (super)
-    janePackage
-    ocamlbuild
-    angstrom
-    cryptokit
-    ctypes
-    magic-mime
-    ocaml-migrate-parsetree
-    octavius
-    ounit
-    ppx_deriving
-    re
-    num
-    ppxlib
-    ;
-
-in
-
 with self;
 
 {
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index aceaa1917954..790f9c465f9d 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1255,23 +1255,20 @@ let
     janeStreet =
     if lib.versionOlder "4.08" ocaml.version
     then import ../development/ocaml-modules/janestreet/0.14.nix {
-      super = self;
-      self = self.janeStreet;
+      inherit self;
       inherit (pkgs) openssl zstd;
     }
     else if lib.versionOlder "4.07" ocaml.version
     then import ../development/ocaml-modules/janestreet/0.12.nix {
-      super = self // {
+      self = self // {
         ppxlib = ppxlib.override { version = "0.8.1"; };
       };
-      self = self.janeStreet;
       inherit (pkgs) openssl;
     }
     else import ../development/ocaml-modules/janestreet {
-      super = self // {
+      self = self // {
         ppxlib = ppxlib.override { version = "0.8.1"; };
       };
-      self = self.janeStreet;
       inherit (pkgs) openssl;
     };
 
