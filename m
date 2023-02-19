From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/31] pkgs.tests.stdenv: Test __cleanAttrs
Date: Sun, 19 Feb 2023 23:31:20 +0000
Message-ID: <217243.patch.854693c49316@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243/commits/854693c49316988e720cd2e72dedfafb46f45109
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/stdenv/default.nix | 55 ++++++++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)

diff --git a/pkgs/test/stdenv/default.nix b/pkgs/test/stdenv/default.nix
index c7bb07f625ed..00df0e156500 100644
--- a/pkgs/test/stdenv/default.nix
+++ b/pkgs/test/stdenv/default.nix
@@ -6,6 +6,7 @@
 , lib
 , runCommand
 , testers
+, emptyFile
 }:
 
 let
@@ -273,4 +274,58 @@ in
       };
 
   };
+
+  cleanAttrs_version_is_optional =
+    assert (stdenv.mkDerivation {
+      __cleanAttrs = true;
+      name = "hi";
+    })?version == false;
+
+    # test ok, now make nix-build happy.
+    emptyFile;
+
+  /*
+    Changes to mkDerivation and friends must not cause attributes to be added
+    unless absolutely necessary.
+   */
+  cleanAttrs_does_not_leak_impl_details_and_is_lazy =
+    assert builtins.attrNames (stdenv.mkDerivation {
+      name = "hello";
+      version = "1.0";
+      __cleanAttrs = true;
+      outputs = ["out" "dev"];
+      passthru.my-foo = throw "no need to eval this passthru.foo value";
+      someNonStandardAttr = throw "no need to eval most derivation attributes";
+      meta.maintainers = with lib.maintainers; [ roberth ];
+    }) == [
+      "all"
+      "dev"
+
+      # drvPath is an implementation detail, but still required by Nix as of 2023
+      # https://github.com/NixOS/nix/issues/6507
+      "drvPath"
+
+      "internals"
+      "meta"
+
+      # a public attribute from passthru
+      "my-foo"
+
+      "name"
+      "out" "outPath" "outputName" "outputs"
+
+      # overriding is always messing with internals, but not
+                       # covered by cleanAttrs. It would be disproportionately
+                       # disruptive.
+      "overrideAttrs"
+
+      # type = "derivation";
+      "type"
+
+      # optional, but specified in our case
+      "version"
+    ];
+
+    # test ok, now make nix-build happy.
+    emptyFile;
 }
