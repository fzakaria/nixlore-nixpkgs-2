From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/78] flutter.buildFlutterApplication: Allow using a custom pubspec.lock
Date: Sun, 13 Nov 2022 13:26:12 +0000
Message-ID: <201027.patch.88275ca6d6ce@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027/commits/88275ca6d6ceeaecfc9c7d1a313c198bb888d287
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dart/fetch-dart-deps/default.nix          | 26 +++++++++++++++++--
 pkgs/build-support/flutter/default.nix        |  3 ++-
 2 files changed, 26 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/dart/fetch-dart-deps/default.nix b/pkgs/build-support/dart/fetch-dart-deps/default.nix
index 58f108cd6832..cf0d66c287c9 100644
--- a/pkgs/build-support/dart/fetch-dart-deps/default.nix
+++ b/pkgs/build-support/dart/fetch-dart-deps/default.nix
@@ -13,6 +13,8 @@
 , sdkSetupScript ? ""
   # Commands to run to populate the pub cache.
 , pubGetScript ? "dart pub get"
+  # A path to a pubspec.lock file to use instead of the one in the source directory.
+, pubspecLockFile ? null
   # Arguments used in the derivation that builds the Dart package.
   # Passing these is recommended to ensure that the same steps are made to prepare the sources in both this
   # derivation and the one that builds the Dart package.
@@ -74,12 +76,32 @@ let
       '';
 
       installPhase = ''
-        ${pubGetScript}
+        _pub_get() {
+          ${pubGetScript}
+        }
 
         # so we can use lock, diff yaml
         mkdir -p "$out/pubspec"
         cp "pubspec.yaml" "$out/pubspec"
-        cp "pubspec.lock" "$out/pubspec"
+        ${lib.optionalString (pubspecLockFile != null) "install -m644 ${pubspecLockFile} pubspec.lock"}
+        if ! cp "pubspec.lock" "$out/pubspec"; then
+          echo 1>&2 -e '\nThe pubspec.lock file is missing. This is a requirement for reproducible builds.' \
+                       '\nThe following should be done to fix this issue:' \
+                       '\n  1. If you are building an application, contact the developer(s).' \
+                       '\n     The pubspec.lock file should be provided with the source code.' \
+                       '\n     https://dart.dev/guides/libraries/private-files#pubspeclock' \
+                       '\n  2. An attempt to generate and print a pubspec.lock file will be made now.' \
+                       '\n     Save it to a file, and provide the path to that file in the pubspecLockFile argument.' \
+                       '\n     This must be updated whenever the application is updated.' \
+                       '\n'
+          _pub_get
+          echo ""
+          cat 1>&2 pubspec.lock
+          echo 1>&2 -e '\nA pubspec.lock file has been printed. Please see the informational message above.'
+          exit 1
+        fi
+
+        _pub_get
 
         # nuke nondeterminism
 
diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
index f148c3d046e4..ac582de3cc0e 100644
--- a/pkgs/build-support/flutter/default.nix
+++ b/pkgs/build-support/flutter/default.nix
@@ -11,6 +11,7 @@
 
 { pubGetScript ? "flutter pub get"
 , vendorHash
+, pubspecLockFile ? null
 , nativeBuildInputs ? [ ]
 , ...
 }@args:
@@ -23,7 +24,7 @@ let
 
   deps = callPackage ../dart/fetch-dart-deps { dart = flutter; } {
     sdkSetupScript = flutterSetupScript;
-    inherit pubGetScript vendorHash;
+    inherit pubGetScript vendorHash pubspecLockFile;
     buildDrvArgs = args;
   };
   self =
