From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib.systems.elaborate: make placeholder functions always identical
Date: Tue, 20 Jun 2023 07:18:01 +0000
Message-ID: <238715.patch.ab454912fead@nixpkgs.nixlore.dev>
In-Reply-To: <238715@nixpkgs.nixlore.dev>
References: <238715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238715/commits/ab454912fead50f15b60d5d1bc2e2abdb5e1c51e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comparing platform sets using `==` works for most cases since the in the
native case, the platform sets would not only be equal, but the same
identical value (in terms of memory location). This is, however,
technically not always the case, e.g. when specifying crossSystem
explicitly, cases can arise when we should use a native stdenv, but
don't since the functions wouldn't compare as equal due to them being
constructed in separate invocations of `lib.system.elaborate`. This
problem is described in #237427 and motivated #237512 as an equality
predicate that ignors the functions.

Since the functions in the platform attribute set no longer relate to
the platform set at all, we can use the same function value for every
placeholder deprecation error function in the attribute set—consequently
they will all compare as equal even for independently constructed
platform sets.

This is achieved by floating the funtions into a let binding in
`lib/systems/default.nix`, ensuring that they are only constructed once
per nixpkgs instance, i.e. when that file is imported. (Consequently,
comparison of platform sets should be reliable as long as they come from
the same instance of nixpkgs.)

    let
      inherit (
        import <nixpkgs> {
          localSystem = "x86_64-linux";
          crossSystem.system = "x86_64-linux";
        }
      ) buildPlatform
        hostPlatform
        ;
    in

    buildPlatform == hostPlatform
    # => true

This property is also verified with new test cases.
---
 lib/systems/default.nix | 30 +++++++++++++++++++++++++-----
 lib/tests/systems.nix   | 24 ++++++++++++++++++++++++
 2 files changed, 49 insertions(+), 5 deletions(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index d52c7a5abaca..6bb9187011aa 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -33,6 +33,26 @@ let
      then "${pkgs.mmixware}/bin/mmix"
      else null;
 
+ # These definitions have to be floated out into a `let … in` binding to ensure
+ # that they are the same exact value struct in the evaluating Nix
+ # implementation. Due to a quirk in how equality is implemented, values including
+ # functions are considered equal if they have the same memory location as long as
+ # they are inside a container value and not compared directly. Thus any attribute
+ # set will compare equal to itself even if it contains functions.
+ # By floating the functions out of the attribute set construction we'll ensure
+ # that the functions have the same memory location regardless of what call to
+ # lib.systems.elaborate produced them. This ensures that platform sets will be
+ # equal even if they have been constructed by different calls to lib.systems.elaborate
+ # —as long as their other contents are the same.
+ #
+ # For details see:
+ # - https://github.com/NixOS/nix/issues/3371
+ # - https://code.tvl.fyi/about/tvix/docs/value-pointer-equality.md
+ isCompatiblePlaceholder      = _: throw "2022-05-23: isCompatible has been removed in favor of canExecute, refer to the 22.11 changelog for details";
+ canExecutePlaceholder        = _: throw "2023-06-17: `platform.canExecute` has been removed in favor of `lib.systems.canExecute platform`";
+ emulatorAvailablePlaceholder = _: throw "2023-06-17: `platform.emulatorAvailable` has been removed in favor of `lib.systems.emulatorAvailable platform`";
+ emulatorPlaceholder          = _: throw "2023-06-17: `platform.emulator` has been removed in favor of `lib.systems.emulator platform`";
+
 in rec {
   doubles = import ./doubles.nix { inherit lib; };
   parse = import ./parse.nix { inherit lib; };
@@ -108,11 +128,11 @@ in rec {
       # Either of these can be losslessly-extracted from `parsed` iff parsing succeeds.
       system = parse.doubleFromSystem final.parsed;
       config = parse.tripleFromSystem final.parsed;
-      # Determine whether we can execute binaries built for the provided platform.
-      isCompatible      = _: throw "2022-05-23: isCompatible has been removed in favor of canExecute, refer to the 22.11 changelog for details";
-      canExecute        = _: throw "2022-06-17: `platform.canExecute` has been removed in favor of `lib.systems.canExecute platform`";
-      emulatorAvailable = _: throw "2022-06-17: `platform.emulatorAvailable` has been removed in favor of `lib.systems.emulatorAvailable platform`";
-      emulator          = _: throw "2022-06-17: `platform.emulator` has been removed in favor of `lib.systems.emulator platform`";
+      # Placeholders for removed functions that inform the user about their replacements
+      isCompatible      = isCompatiblePlaceholder;
+      canExecute        = canExecutePlaceholder;
+      emulatorAvailable = emulatorAvailablePlaceholder;
+      emulator          = emulatorPlaceholder;
       # Derived meta-data
       libc =
         /**/ if final.isDarwin              then "libSystem"
diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
index 862496313e90..478d1bab0d6d 100644
--- a/lib/tests/systems.nix
+++ b/lib/tests/systems.nix
@@ -48,6 +48,30 @@ lib.runTests (
   testunix = mseteq unix (linux ++ darwin ++ freebsd ++ openbsd ++ netbsd ++ illumos ++ cygwin ++ redox);
 })
 
+# Verify that pointer equality doesn't influence the result of comparing two
+# platform sets that are the same, but have been constructed by independent calls
+# to `lib.systems.elaborate`.
+// builtins.listToAttrs (builtins.map (input: {
+  name = "test_equality_same_argument_${input}";
+  value = {
+    expr = lib.systems.elaborate input == lib.systems.elaborate input;
+    expected = true;
+  };
+}) [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" "x86_64-unknown-linux-musl" "powerpc64le-unknown-linux-gnu" "riscv64-linux" ])
+
+# Verify that pointer equality doesn't influence the result of comparing two
+# platform sets that are the same, but have been constructed by two different,
+# but effectively equivalent arguments to `lib.systems.elaborate` (in one case
+# we pass the `system` as a string, the other time it is placed in a skeleton
+# platform attribute set).
+// builtins.listToAttrs (builtins.map (system: {
+  name = "test_equality_equivalent_argument_${system}";
+  value = {
+    expr = lib.systems.elaborate system == lib.systems.elaborate { inherit system; };
+    expected = true;
+  };
+}) [ "x86_64-linux" "riscv64-linux" "aarch64-linux" "aarch64-darwin" "x86_64-netbsd" ])
+
 // {
   test_equals_example_x86_64-linux = {
     expr = lib.systems.equals (lib.systems.elaborate "x86_64-linux") (lib.systems.elaborate "x86_64-linux");
