From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] testers: convert to a format that is kind of compatible with nixdoc
Date: Wed, 20 Apr 2022 14:54:35 +0000
Message-ID: <169449.patch.3cc2e86bab4d@nixpkgs.nixlore.dev>
In-Reply-To: <169449@nixpkgs.nixlore.dev>
References: <169449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169449/commits/3cc2e86bab4dcfa1abc7c835fae6336b068cd77e
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Examples: support has to be added to https://github.com/nix-community/nixdoc

'nixdoc --category testers --description "nixpkgs testers" --file ./pkgs/build-support/testers/default.nix'
---
 pkgs/build-support/testers/default.nix        | 62 ++++++++++++-------
 .../testers/test-equal-derivation.nix         | 17 -----
 2 files changed, 39 insertions(+), 40 deletions(-)

diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
index b63ba5742b2b..e5a8dbc79609 100644
--- a/pkgs/build-support/testers/default.nix
+++ b/pkgs/build-support/testers/default.nix
@@ -1,31 +1,47 @@
 { pkgs, lib, callPackage, runCommand }:
 {
+
+  /* Checks that two packages produce the exact same build instructions.
+
+     This can be used to make sure that a certain difference of configuration,
+     such as the presence of an overlay does not cause a cache miss.
+
+     When the derivations are equal, the return value is an empty file.
+     Otherwise, the build log explains the difference via `nix-diff`.
+
+     Example:
+
+         testEqualDerivation
+           "The hello package must stay the same when enabling checks."
+           hello
+           (hello.overrideAttrs(o: { doCheck = true; }))
+  */
   testEqualDerivation = callPackage ./test-equal-derivation.nix { };
 
   /* Checks the command output contains the specified version
-   *
-   * Although simplistic, this test assures that the main program
-   * can run. While there's no substitute for a real test case,
-   * it does catch dynamic linking errors and such. It also provides
-   * some protection against accidentally building the wrong version,
-   * for example when using an 'old' hash in a fixed-output derivation.
-   *
-   * Examples:
-   *
-   * passthru.tests.version = testVersion { package = hello; };
-   *
-   * passthru.tests.version = testVersion {
-   *   package = seaweedfs;
-   *   command = "weed version";
-   * };
-   *
-   * passthru.tests.version = testVersion {
-   *   package = key;
-   *   command = "KeY --help";
-   *   # Wrong '2.5' version in the code. Drop on next version.
-   *   version = "2.5";
-   * };
-   */
+
+     Although simplistic, this test assures that the main program
+     can run. While there's no substitute for a real test case,
+     it does catch dynamic linking errors and such. It also provides
+     some protection against accidentally building the wrong version,
+     for example when using an 'old' hash in a fixed-output derivation.
+
+     Examples:
+
+       passthru.tests.version = testVersion { package = hello; };
+
+       passthru.tests.version = testVersion {
+         package = seaweedfs;
+         command = "weed version";
+       };
+
+       passthru.tests.version = testVersion {
+         package = key;
+         command = "KeY --help";
+         # Wrong '2.5' version in the code. Drop on next version.
+         version = "2.5";
+       };
+  */
   testVersion =
     { package,
       command ? "${package.meta.mainProgram or package.pname or package.name} --version",
diff --git a/pkgs/build-support/testers/test-equal-derivation.nix b/pkgs/build-support/testers/test-equal-derivation.nix
index 652f3716b2a7..610d5f585576 100644
--- a/pkgs/build-support/testers/test-equal-derivation.nix
+++ b/pkgs/build-support/testers/test-equal-derivation.nix
@@ -1,22 +1,5 @@
 { lib, runCommand, emptyFile, nix-diff }:
 
-/*
-  Checks that two packages produce the exact same build instructions.
-
-  This can be used to make sure that a certain difference of configuration,
-  such as the presence of an overlay does not cause a cache miss.
-
-  When the derivations are equal, the return value is an empty file.
-  Otherwise, the build log explains the difference via `nix-diff`.
-
-  Example:
-
-      testEqualDerivation
-        "The hello package must stay the same when enabling checks."
-        hello
-        (hello.overrideAttrs(o: { doCheck = true; }))
-
-*/
 assertion: a: b:
 let
   drvA = builtins.unsafeDiscardOutputDependency a.drvPath or (throw "testEqualDerivation second argument must be a package");
