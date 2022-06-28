From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] lib.types: Add new type `secret`
Date: Tue, 28 Jun 2022 18:42:18 +0000
Message-ID: <179471.patch.b1a07bc5f05f@nixpkgs.nixlore.dev>
In-Reply-To: <179471@nixpkgs.nixlore.dev>
References: <179471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179471/commits/b1a07bc5f05f64639fa76dbf5ab886521994ee00
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Secrets are values that are needed as part of a program's
configuration, but should not end up in the world-readable Nix
store. They can for example be passwords or encryption keys. A service
may want to read them either verbatim in its config file or be pointed
to files containing them. The typical way to implement this for
services in NixOS has been to manually implement specific handling for
any secret data the user may need/want to provide, adding specific
options for every possible parameter. This is true even for services
with `settings`-style options (see
https://github.com/NixOS/rfcs/pull/42).

To alleviate this, add a `secret` type that can represent arbitrary
secret values in a config. To create different types of secrets, the
`mkSecret`, `mkEncryptedSecret` and `mkSecretFile` functions are
used. All take a path to a file which should be copied to a
service-readable location and contains secret data. They differ by
what data the file contains or in how it's used:

- `mkSecret` takes a path to a plaintext file which will be
  substituted for its contents during runtime

- `mkEncryptedSecret` takes a path to an encrypted systemd credential
  file which will be substituted for its unencrypted contents during
  runtime

- `mkSecretFile` takes a path to a file which will be kept in path
  form, but updated to reflect where the file is copied during runtime
---
 lib/default.nix |  3 ++-
 lib/types.nix   | 41 +++++++++++++++++++++++++++++++++++++++++
 2 files changed, 43 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index 0424db36b2e9..2f8813bd0473 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -142,7 +142,8 @@ let
       unknownModule mkOption mkPackageOption mkPackageOptionMD
       mdDoc literalMD;
     inherit (self.types) isType setType defaultTypeMerge defaultFunctor
-      isOptionType mkOptionType;
+      isOptionType mkOptionType isSecret mkSecret mkEncryptedSecret
+      mkSecretFile;
     inherit (self.asserts)
       assertMsg assertOneOf;
     inherit (self.debug) traceIf traceVal traceValFn
diff --git a/lib/types.nix b/lib/types.nix
index 666e6502d161..376f395aa5c0 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -104,6 +104,40 @@ rec {
     binOp   = a: b: null;
   };
 
+
+  isSecret = isType "secret";
+  mkSecret = path:
+    assert lib.assertMsg (types.path.check path)
+      "lib.mkSecret: argument must be a path";
+    {
+      _type = "secret";
+      _secret = {
+        type = "file-content";
+        inherit path;
+      };
+    };
+  mkEncryptedSecret = path:
+    assert lib.assertMsg (types.path.check path)
+      "lib.mkEncryptedSecret: argument must be a path";
+    {
+      _type = "secret";
+      _secret = {
+        type = "file-content-encrypted";
+        inherit path;
+      };
+    };
+  mkSecretFile = path:
+    assert lib.assertMsg (types.path.check path)
+      "lib.mkSecretFile: argument must be a path";
+    {
+      _type = "secret";
+      _secret = {
+        type = "file-path";
+        inherit path;
+      };
+    };
+
+
   isOptionType = isType "option-type";
   mkOptionType =
     { # Human-readable representation of the type, should be equivalent to
@@ -275,6 +309,13 @@ rec {
       merge = mergeEqualOption;
     };
 
+    secret = mkOptionType {
+      name = "secret";
+      description = "secret";
+      check = isSecret;
+      merge = mergeEqualOption;
+    };
+
     int = mkOptionType {
       name = "int";
       description = "signed integer";
