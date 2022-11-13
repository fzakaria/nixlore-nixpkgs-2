From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/78] dart.fetch-dart-deps: Verify the pubspec.lock as well as pubspec.yaml
Date: Sun, 13 Nov 2022 13:26:16 +0000
Message-ID: <201027.patch.5fa3b4104121@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027/commits/5fa3b41041212a468e50b9b36256b3fc74d91ea8
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

88275ca6d6ceeaecfc9c7d1a313c198bb888d287 inadvertently stopped the pubspec.lock from changing, as it copied the file before running pub get.

pub get can modify the pubspec.lock to update it to newer formats (for example by adding hashes and updating URLs, see an example diff below). We do not need the modifications at any later stage, so we can preserve the original file.

      boolean_selector:
        dependency: transitive
        description:
          name: boolean_selector
    +      sha256: "6cfb5af12253eaf2b368f07bacc5a80d1301a071c73360d746b7f2e32d762c66"
    +      url: "https://pub.dev"
    -      url: "https://pub.dartlang.org"
        source: hosted
    +    version: "2.1.1"
    -    version: "2.1.0"
---
 .../dart/fetch-dart-deps/setup-hook.sh              | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/build-support/dart/fetch-dart-deps/setup-hook.sh b/pkgs/build-support/dart/fetch-dart-deps/setup-hook.sh
index eaca3a31e7db..1a5f86e475c0 100644
--- a/pkgs/build-support/dart/fetch-dart-deps/setup-hook.sh
+++ b/pkgs/build-support/dart/fetch-dart-deps/setup-hook.sh
@@ -29,18 +29,13 @@ _setupPubCache() {
     done
 
     # ensure we're using a lockfile for the right package version
-    if [ -e pubspec.lock ]; then
-        # FIXME: currently this is broken. in theory this should not break, but flutter has it's own way of doing things.
-        # diff -u pubspec.lock "$deps/pubspec/pubspec.lock"
-        true
-    else
+    if [ ! -e pubspec.lock ]; then
         cp -v "$deps/pubspec/pubspec.lock" .
         # Sometimes the pubspec.lock will get opened in write mode, even when offline.
         chmod u+w pubspec.lock
-    fi
-    if ! diff -u pubspec.yaml "$deps/pubspec/pubspec.yaml"; then
-      echo 1>&2 -e   'The pubspec.yaml of the project derivation differs from the one in the dependency derivation.' \
+    elif [ ! { diff -u pubspec.lock "$deps/pubspec/pubspec.lock" && diff -u pubspec.yaml "$deps/pubspec/pubspec.yaml" } ]; then
+        echo 1>&2 -e 'The pubspec.lock or pubspec.yaml of the project derivation differs from the one in the dependency derivation.' \
                    '\nYou most likely forgot to update the vendorHash while updating the sources.'
-      exit 1
+        exit 1
     fi
 }
