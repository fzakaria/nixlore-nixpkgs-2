From: "Christian Burger" <christian@krikkel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: Instructions to add a new module test to nixosTests
Date: Sat, 25 Jun 2022 09:37:24 +0000
Message-ID: <178966.patch.34423cc4b9ee@nixpkgs.nixlore.dev>
In-Reply-To: <178966@nixpkgs.nixlore.dev>
References: <178966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178966/commits/34423cc4b9eebd9593cf6a41560efbfd4be3a9ed
X-GitHub-Login: christian-burger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Documented where a new module test has to be added to be useful.

Without adding a newly created module test to `nixosTests` it is not
actually used when running the automated tests for NixOS. Neither is it
available to be included into a package's test.
---
 .../manual/development/writing-nixos-tests.section.md    | 5 +++++
 .../from_md/development/writing-nixos-tests.section.xml  | 9 +++++++++
 2 files changed, 14 insertions(+)

diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index f4f4056ad988..8904dce0c186 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -21,6 +21,11 @@ import ./make-test-python.nix {
 }
 ```
 
+For the test to be actually used by NixOS' automatic testing framework, it has
+to be put into `nixos/tests/allTests.nix`. In doing so it is available for
+package testing in `nixosTests` as well (see:
+[Linking NixOS tests to package](#sec-linking-nixos-tests-to-packages)).
+
 The attribute `testScript` is a bit of Python code that executes the
 test (described below). During the test, it will start one or more
 virtual machines, the configuration of which is described by
diff --git a/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml b/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml
index 46367bdd345d..b68c813bf57f 100644
--- a/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml
+++ b/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml
@@ -21,6 +21,15 @@ import ./make-test-python.nix {
     '';
 }
 </programlisting>
+  <para>
+    For the test to be actually used by NixOS’ automatic testing
+    framework, it has to be put into
+    <literal>nixos/tests/allTests.nix</literal>. In doing so it is
+    available for package testing in <literal>nixosTests</literal> as
+    well (see:
+    <link linkend="sec-linking-nixos-tests-to-packages">Linking NixOS
+    tests to package</link>).
+  </para>
   <para>
     The attribute <literal>testScript</literal> is a bit of Python code
     that executes the test (described below). During the test, it will
