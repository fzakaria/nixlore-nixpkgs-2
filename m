From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/35] doc/coding-conventions: Update Linking NixOS module tests to package
Date: Mon, 06 Jun 2022 14:17:10 +0000
Message-ID: <176557.patch.28bf46f3bfae@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557/commits/28bf46f3bfaed6446e93aa67670e920ff1ac83ff
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coding-conventions.chapter.md             | 35 +++++++++++++++++--
 1 file changed, 33 insertions(+), 2 deletions(-)

diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
index 2530b14a2f7b..c81a4bf175c1 100644
--- a/doc/contributing/coding-conventions.chapter.md
+++ b/doc/contributing/coding-conventions.chapter.md
@@ -659,7 +659,9 @@ Here are examples of package tests:
 
 Like [package tests](#ssec-package-tests-writing) as shown above, [NixOS module tests](https://nixos.org/manual/nixos/stable/#sec-nixos-tests) can also be linked to a package, so that the tests can be easily run when changing the related package.
 
-For example, assuming we're packaging `nginx`, we can link its module test via `passthru.tests`:
+The basic way to set the `tests` attribute is the following.
+
+We use the `nginx` package as an example:
 
 ```nix
 { stdenv, lib, nixosTests }:
@@ -668,7 +670,36 @@ stdenv.mkDerivation {
   ...
 
   passthru.tests = {
-    nginx = nixosTests.nginx;
+    # This sets `pkg.tests.nixos` to the nginx test,
+    # where `pkg` may be the `pkgs.nginx` package.
+    nixos = nixosTests.nginx;
+  };
+
+  ...
+}
+```
+
+However, we're not guaranteed that `nixosTests.nginx` uses our package definition.
+Furthermore, some `nixosTests` have a test matrix that tests multiple versions.
+
+Let's look at `cassandra` for a more complete example:
+
+```nix
+{ stdenv, lib, nixosTests }:
+
+# 1. `finalAttrs.finalPackage` is the correct package, even after `overrideAttrs`.
+stdenv.mkDerivation (finalAttrs: {
+  ...
+
+  passthru.tests = {
+    # 2. The cassandra test is defined using the module based runner, so we can
+    #    modify it with `extend`.
+    nixos = nixosTests.cassandra.extend {
+      # 3. We don't need to parameterize the package.
+      matrix.version.enable = false;
+      # 4. We set the correct package ourselves instead.
+      params.testPackage = finalAttrs.finalPackage;
+    };
   };
 
   ...
