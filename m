From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.defaultPkgConfigPackages: Test `meta.pkgConfigModules`
Date: Tue, 07 Feb 2023 22:40:44 +0000
Message-ID: <215198.patch.a69ac59a3b55@nixpkgs.nixlore.dev>
In-Reply-To: <215198@nixpkgs.nixlore.dev>
References: <215198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215198/commits/a69ac59a3b559bf593d804b5931420b2cf05487d
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just in the tests for this alt package set, so hopefully regular
users don't see this too much.

The main purpose is to assist in crowd-sourcing adding this metadata to
more packages --- giving us todo list to coordinate around.
---
 .../test-defaultPkgConfigPackages.nix         | 28 ++++++++++++++-----
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/pkg-config/test-defaultPkgConfigPackages.nix b/pkgs/top-level/pkg-config/test-defaultPkgConfigPackages.nix
index 1979006bf262..cdfb91d01bbc 100644
--- a/pkgs/top-level/pkg-config/test-defaultPkgConfigPackages.nix
+++ b/pkgs/top-level/pkg-config/test-defaultPkgConfigPackages.nix
@@ -44,14 +44,28 @@ let
     else if !pkg ? meta.broken then
       throw "pkg-config module `${escapeNixIdentifier moduleName}` does not have a `meta.broken` attribute. This can't be right. Please check the attribute value for `${escapeNixIdentifier moduleName}` in `pkgs/top-level/pkg-config.packages.nix` in Nixpkgs."
 
-    else if pkg.meta.broken then
-      null
-
     else
-      testers.hasPkgConfigModules {
-        moduleNames = [ moduleName ];
-        package = pkg;
-      };
+
+      # TODO make hard requirement instead of warning.
+      assert lib.warnIf (!lib.elem moduleName pkg.meta.pkgConfigModules or [ ])
+        "pkg-config module `${escapeNixIdentifier moduleName}` is not listed in the `meta.pkgConfigModules` of the package it is mapped to."
+        true;
+
+      # Less urgent to make hard requirement given annoyance of
+      # `tests.pkg-config` boilerplate (see
+      # https://github.com/NixOS/nixpkgs/issues/215162).
+      assert lib.warnIf ((pkg.tests.pkg-config or false) != testers.testMetaPkgConfig pkg)
+        "pkg-config module `${escapeNixIdentifier moduleName}` does not test its `meta.pkgConfigModules`."
+        true;
+
+      if pkg.meta.broken then
+        null
+
+      else
+        testers.hasPkgConfigModules {
+          moduleNames = [ moduleName ];
+          package = pkg;
+        };
 
 in
 lib.recurseIntoAttrs allTests // { inherit tests-combined; }
