From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] igraph: use ctest and skip failing test on macOS
Date: Sun, 27 Aug 2023 20:12:21 +0000
Message-ID: <251849.patch.d17ab0a655ac@nixpkgs.nixlore.dev>
In-Reply-To: <251849@nixpkgs.nixlore.dev>
References: <251849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251849/commits/d17ab0a655ac19642ff96cf5aebb935a8dc83a39
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/igraph/default.nix | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/development/libraries/igraph/default.nix b/pkgs/development/libraries/igraph/default.nix
index c0e20ba7f594a..ad7b1a2ea6e95 100644
--- a/pkgs/development/libraries/igraph/default.nix
+++ b/pkgs/development/libraries/igraph/default.nix
@@ -83,6 +83,27 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  checkPhase = let
+    excludedTests = lib.optionals stdenv.isDarwin [
+      # Let's skip this test, because even though it catches a bug in macOS 13,
+      # it should not stop this package from being used.
+      #
+      #   https://github.com/igraph/igraph/issues/2340
+      #
+      "example::safelocale"
+    ];
+    excludedTestsRegex = lib.optionalString (excludedTests != [])
+      "(${lib.concatStringsSep "|" excludedTests})";
+  in ''
+    runHook preCheck
+
+    cmake --build . --target build_tests
+    ctest -j4 --progress --output-on-failure --timeout 60 \
+      -E "${excludedTestsRegex}"
+
+    runHook postCheck
+  '';
+
   postInstall = ''
     mkdir -p "$out/share"
     cp -r doc "$out/share"
