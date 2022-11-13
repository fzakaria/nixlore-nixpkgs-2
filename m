From: "gilice" <104317939+gilice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/78] flutter.buildFlutterApplication: Add an explanation when a pubspec mismatch occurs
Date: Sun, 13 Nov 2022 13:26:10 +0000
Message-ID: <201027.patch.4e68ee327e38@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027/commits/4e68ee327e38541f0edf4d1d8d757f5ca914a055
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dart/fetch-dart-deps/setup-hook.sh | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/dart/fetch-dart-deps/setup-hook.sh b/pkgs/build-support/dart/fetch-dart-deps/setup-hook.sh
index dcb0cc0622e8..eaca3a31e7db 100644
--- a/pkgs/build-support/dart/fetch-dart-deps/setup-hook.sh
+++ b/pkgs/build-support/dart/fetch-dart-deps/setup-hook.sh
@@ -38,5 +38,9 @@ _setupPubCache() {
         # Sometimes the pubspec.lock will get opened in write mode, even when offline.
         chmod u+w pubspec.lock
     fi
-    diff -u pubspec.yaml "$deps/pubspec/pubspec.yaml"
+    if ! diff -u pubspec.yaml "$deps/pubspec/pubspec.yaml"; then
+      echo 1>&2 -e   'The pubspec.yaml of the project derivation differs from the one in the dependency derivation.' \
+                   '\nYou most likely forgot to update the vendorHash while updating the sources.'
+      exit 1
+    fi
 }
