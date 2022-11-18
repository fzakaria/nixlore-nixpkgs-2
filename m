From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tests.splicing: add
Date: Fri, 18 Nov 2022 06:07:25 +0000
Message-ID: <201734.patch.f8af7e8b5333@nixpkgs.nixlore.dev>
In-Reply-To: <201734@nixpkgs.nixlore.dev>
References: <201734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201734/commits/f8af7e8b53335b3f4b4f6e4bb0b84f304a7fd492
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/default.nix          |  2 ++
 pkgs/test/splicing/default.nix | 40 ++++++++++++++++++++++++++++++++++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/test/splicing/default.nix

diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 71d065179d17..8e0e6b957f11 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -49,6 +49,8 @@ with pkgs;
 
   cross = callPackage ./cross {};
 
+  splicing = callPackage ./splicing {};
+
   php = recurseIntoAttrs (callPackages ./php {});
 
   pkg-config = recurseIntoAttrs (callPackage ../top-level/pkg-config/tests.nix { });
diff --git a/pkgs/test/splicing/default.nix b/pkgs/test/splicing/default.nix
new file mode 100644
index 000000000000..4ac88114b9c8
--- /dev/null
+++ b/pkgs/test/splicing/default.nix
@@ -0,0 +1,40 @@
+{ pkgs, stdenvNoCC, lib, }:
+let
+  pkgsCross = pkgs.pkgsCross.aarch64-multiplatform.__splicedPackages;
+  tests =
+    let
+      pythonInNativeBuildInputs = lib.elemAt pkgsCross.python3Packages.xpybutil.nativeBuildInputs 0;
+      overridenAttr = pkgsCross.hello.overrideAttrs (_: { something = "hello"; });
+    in
+    [
+      ({
+        name = "pythonInNativeBuildInputsShouldBeNative";
+        expr = pythonInNativeBuildInputs.stdenv.hostPlatform.system == "x86_64-linux";
+        expected = true;
+      })
+      ({
+        name = "overridenAttrShouldHaveSplicedAndSomething";
+        expr = if overridenAttr ? __spliced then overridenAttr.something == overridenAttr.__spliced.buildHost.something else false;
+        expected = true;
+      })
+      ({
+        name = "splicedShouldBeOverriden";
+        expr = pkgsCross.nix.aws-sdk-cpp.cmakeFlags == pkgsCross.nix.aws-sdk-cpp.__spliced.hostTarget.cmakeFlags;
+        expected = true;
+      })
+      ({
+        name = "notCrossOverriden";
+        expr = (pkgs.hello.overrideAttrs (_: _: { passthru = { o = "works"; }; })) ? o;
+        expected = true;
+      })
+    ];
+in
+{
+  test-splicing = stdenvNoCC.mkDerivation {
+    name = "test-splicing";
+    passthru = { inherit tests; };
+    buildCommand = ''
+      touch $out
+    '' + lib.concatMapStringsSep "\n" (t: "([[ ${lib.boolToString t.expr} == ${lib.boolToString t.expected} ]] && echo '${t.name} success') || (echo '${t.name} fail' && exit 1)") tests;
+  };
+}
