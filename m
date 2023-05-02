From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] kicad.base: disable `qa_common`, `qa_python`, `qa_pcbnew` tests on macOS
Date: Tue, 02 May 2023 12:30:25 +0000
Message-ID: <229468.patch.938c7992cc7f@nixpkgs.nixlore.dev>
In-Reply-To: <229468@nixpkgs.nixlore.dev>
References: <229468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229468/commits/938c7992cc7faa0de3acaf3061324bd95d9a3f48
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have not dug into exactly why these tests are failing; the wxWidget
errors are what's described in this issue:
https://gitlab.com/kicad/code/kicad/-/issues/13859

The exact test binaries that are produced by the package run fine
outside of the sandbox but fail within it; perhaps something to do with
a headless session vs not.
---
 .../science/electronics/kicad/base.nix        | 22 ++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
index 76cc8d91568a..73d8c9317f67 100644
--- a/pkgs/applications/science/electronics/kicad/base.nix
+++ b/pkgs/applications/science/electronics/kicad/base.nix
@@ -135,14 +135,26 @@ stdenv.mkDerivation rec {
   XDG_CACHE_HOME = "$TMP";
   # failing tests still attempt to create $HOME though
 
-  cmakeFlags = [
+  cmakeFlags = let
+    excludedTests = []
+      # https://gitlab.com/kicad/code/kicad/-/issues/12491
+      # should be resolved in the next release
+      ++ lib.optionals stable ["qa_eeschema"]
+      # !!! These tests fail within the sandbox on macOS (but run fine outside of
+      # it).
+      #
+      # `qa_common` and `qa_pcbnew` fail due to wxWidget errors; same error msg
+      # as what's described here: https://gitlab.com/kicad/code/kicad/-/issues/13859
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        "qa_common" "qa_python" "qa_pcbnew"
+      ]
+    ;
+  in [
     "-DKICAD_USE_EGL=ON"
     "-DOCC_INCLUDE_DIR=${opencascade-occt}/include/opencascade"
   ]
-  ++ optionals (stable) [
-    # https://gitlab.com/kicad/code/kicad/-/issues/12491
-    # should be resolved in the next release
-    "-DCMAKE_CTEST_ARGUMENTS='--exclude-regex;qa_eeschema'"
+  ++ optionals (excludedTests != []) [
+    "-DCMAKE_CTEST_ARGUMENTS='--exclude-regex;\"${builtins.concatStringsSep "|" excludedTests}\"'"
   ]
   ++ optional (stable && !withNgspice) "-DKICAD_SPICE=OFF"
   ++ optionals (!withScripting) [
