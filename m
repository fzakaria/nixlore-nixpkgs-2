From: "Juan Ibiapina" <juanibiapina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ruby: refactor fetching patches
Date: Fri, 28 Oct 2022 10:15:13 +0000
Message-ID: <198249.patch.6bdffe34fb17@nixpkgs.nixlore.dev>
In-Reply-To: <198249@nixpkgs.nixlore.dev>
References: <198249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198249/commits/6bdffe34fb17121ab2007b0ff4adebb42d75ffa3
X-GitHub-Login: juanibiapina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change fetches all patches for a majMin ruby version instead of
having them hardcoded. The hardcoded list referred to all patches in
each directory anyway, so the final ruby artifact keeps the same
checksum.

For reference: /nix/store/3qs2d97q3pq9qgn5hj6a3g2dw3qfnkj5-ruby-3.1.2
---
 .../development/interpreters/ruby/default.nix |  2 +-
 .../interpreters/ruby/patchsets.nix           | 24 +++++--------------
 2 files changed, 7 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 686dac1ae00f..f3eec8ffc255 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -94,7 +94,7 @@ let
           (ops useRailsExpress
             (import ./patchsets.nix {
               inherit patchSet;
-              version = ver.majMinTiny;
+              version = ver.majMin;
             })
           )
           ++ op (lib.versionOlder ver.majMin "3.1") ./do-not-regenerate-revision.h.patch
diff --git a/pkgs/development/interpreters/ruby/patchsets.nix b/pkgs/development/interpreters/ruby/patchsets.nix
index f83361b5a02c..8dd6530a9fbb 100644
--- a/pkgs/development/interpreters/ruby/patchsets.nix
+++ b/pkgs/development/interpreters/ruby/patchsets.nix
@@ -1,20 +1,8 @@
 { patchSet, version }:
 
-{
-  "2.7.6" = [
-    "${patchSet}/patches/ruby/2.7/head/railsexpress/01-fix-with-openssl-dir-option.patch"
-    "${patchSet}/patches/ruby/2.7/head/railsexpress/02-fix-broken-tests-caused-by-ad.patch"
-    "${patchSet}/patches/ruby/2.7/head/railsexpress/03-improve-gc-stats.patch"
-    "${patchSet}/patches/ruby/2.7/head/railsexpress/04-more-detailed-stacktrace.patch"
-    "${patchSet}/patches/ruby/2.7/head/railsexpress/05-malloc-trim.patch"
-  ];
-  "3.0.4" = [
-    "${patchSet}/patches/ruby/3.0/head/railsexpress/01-fix-with-openssl-dir-option.patch"
-    "${patchSet}/patches/ruby/3.0/head/railsexpress/02-improve-gc-stats.patch"
-    "${patchSet}/patches/ruby/3.0/head/railsexpress/03-malloc-trim.patch"
-  ];
-  "3.1.2" = [
-    "${patchSet}/patches/ruby/3.1/head/railsexpress/01-improve-gc-stats.patch"
-    "${patchSet}/patches/ruby/3.1/head/railsexpress/02-malloc-trim.patch"
-  ];
-}.${version}
+let
+  directory = "${patchSet}/patches/ruby/${version}/head/railsexpress";
+  files = builtins.attrNames (builtins.readDir directory);
+  patches = map (file: "${directory}/${file}") files;
+in
+  patches
