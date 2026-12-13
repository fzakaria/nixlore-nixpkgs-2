From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melos: 8.10.1 -> 8.10.2
Date: Sun, 13 Dec 2026 16:21:11 +0000
Message-ID: <601915.patch.96fe684411aa@nixpkgs.nixlore.dev>
In-Reply-To: <601915@nixpkgs.nixlore.dev>
References: <601915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601915/commits/96fe684411aab49e2d6dbaa53e0f161abcac963c
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/melos/package.nix       | 10 +---
 pkgs/by-name/me/melos/pubspec.lock.json | 76 +++++++++++--------------
 2 files changed, 35 insertions(+), 51 deletions(-)

diff --git a/pkgs/by-name/me/melos/package.nix b/pkgs/by-name/me/melos/package.nix
index 0f037b7f7f04..ef546e114e39 100644
--- a/pkgs/by-name/me/melos/package.nix
+++ b/pkgs/by-name/me/melos/package.nix
@@ -5,12 +5,12 @@
 }:
 buildDartApplication (finalAttrs: {
   pname = "melos";
-  version = "8.10.1";
+  version = "8.10.2";
   src = fetchFromGitHub {
     owner = "invertase";
     repo = "melos";
     tag = "melos-v${finalAttrs.version}";
-    hash = "sha256-nkJM6265dXO86rVNwWb7f6PQm7SCTC+rOtruTEfdU5o=";
+    hash = "sha256-cUjO7W6BabXdNmWjMXD+I206PI4TvHEw1uPKoyIj+4E=";
   };
 
   patches = [
@@ -23,14 +23,8 @@ buildDartApplication (finalAttrs: {
 
   # hard code the path to the melos templates
   preBuild = ''
-    substituteInPlace packages/melos/lib/src/common/utils.dart \
-      --replace-fail "final melosPackageFileUri = await Isolate.resolvePackageUri(melosPackageUri);" "return \"$out\";"
-    substituteInPlace packages/melos/lib/src/common/utils.dart \
-      --replace-fail "return p.normalize('\''${melosPackageFileUri!.toFilePath()}/../..');" " "
     substituteInPlace packages/melos/bin/melos.dart \
       --replace-fail "__NIX_MELOS_PACKAGE_ROOT__" "$out"
-    mkdir --parents $out
-    cp --recursive packages/melos/templates $out/
   '';
 
   passthru = {
diff --git a/pkgs/by-name/me/melos/pubspec.lock.json b/pkgs/by-name/me/melos/pubspec.lock.json
index 39fd848b020b..a69ba47bfb7e 100644
--- a/pkgs/by-name/me/melos/pubspec.lock.json
+++ b/pkgs/by-name/me/melos/pubspec.lock.json
@@ -64,31 +64,31 @@
       "dependency": "transitive",
       "description": {
         "name": "build",
-        "sha256": "8a5c5761af8e31748bba3c82f68925ace40f3225c3eea25be9beb57eca7cd7a8",
+        "sha256": "50df3d1558953a0d936401c1687cc41dbc039f9132f538c7bcb2aac2a580ae7f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.11"
+      "version": "5.0.0"
     },
     "built_collection": {
       "dependency": "transitive",
       "description": {
         "name": "built_collection",
-        "sha256": "44922ecebd8e3d0cef743dadd3b54df4e87e2a4c52a29465a1872aa9e192caa8",
+        "sha256": "68c430bce63c47a00d7c978545777d2f6315bb1dbbb098d4f60cfd3148b8bc61",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.1.2"
+      "version": "6.0.0"
     },
     "built_value": {
       "dependency": "transitive",
       "description": {
         "name": "built_value",
-        "sha256": "f87ea98192116f7093cb214551ce1929caae0681fdba282b3d8b4462adee7bb7",
+        "sha256": "c909bcf7b192256e8dc710efb11df369fdf069aa4f0615f49371d00eb0d7679f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.13.0"
+      "version": "8.13.1"
     },
     "charcode": {
       "dependency": "transitive",
@@ -124,21 +124,21 @@
       "dependency": "transitive",
       "description": {
         "name": "cli_launcher",
-        "sha256": "ff37bcc6d5fa25ab7ddcf255a60900b28e4e1712d34495e5f7952e0982933913",
+        "sha256": "f220baca314b7f646ec6b030d5266992535ae11bd46c8d4b5b1f0442daad612a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.3.4+1"
+      "version": "0.3.5"
     },
     "cli_util": {
       "dependency": "transitive",
       "description": {
         "name": "cli_util",
-        "sha256": "89b8801ba49f8b593fbf2d3e59efd0f566c46cd4ba6837ae2610c72b52a0f899",
+        "sha256": "d074d976edc0137e8730a064b22c8e5ea25c7ef7dde32bd94ab736934fb815f5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.6.0"
+      "version": "0.6.2"
     },
     "code_builder": {
       "dependency": "transitive",
@@ -174,11 +174,11 @@
       "dependency": "transitive",
       "description": {
         "name": "coverage",
-        "sha256": "ff89e37c19355194e279d26dafe8e4bece46c9ea63a30be4dc68214f5bc290d3",
+        "sha256": "8877574b53777c6627f436538eaf4a0485eebb49e19a3cace38474af60584613",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.16.0"
+      "version": "1.16.2"
     },
     "crypto": {
       "dependency": "transitive",
@@ -264,11 +264,11 @@
       "dependency": "transitive",
       "description": {
         "name": "http",
-        "sha256": "87721a4a50b19c7f1d49001e51409bddc46303966ce89a65af4f4e6004896412",
+        "sha256": "79f17b885a65319586e991fd2a5adaf1cb5d42e2a5c284ed9eb214fb7fa0346c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.6.0"
+      "version": "1.7.0"
     },
     "http_multi_server": {
       "dependency": "transitive",
@@ -284,11 +284,11 @@
       "dependency": "transitive",
       "description": {
         "name": "http_parser",
-        "sha256": "178d74305e7866013777bab2c3d8726205dc5a4dd935297175b19a23a2e66571",
+        "sha256": "4cd9cbf928bc9317e66a752acb5a2bc04b35a69d3297526d6e754eca29b672be",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.1.2"
+      "version": "4.1.3"
     },
     "io": {
       "dependency": "transitive",
@@ -354,11 +354,11 @@
       "dependency": "transitive",
       "description": {
         "name": "mockito",
-        "sha256": "6c1970612452260366064d4df80fdb3eece1ec5e52610ae34a0e51f2f3d8e64f",
+        "sha256": "6f7c2be55f1f80ce6b601274c20d38fe23c40de540826a58d404278aa108e50c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.8.1"
+      "version": "5.9.0"
     },
     "mustache_template": {
       "dependency": "transitive",
@@ -370,16 +370,6 @@
       "source": "hosted",
       "version": "2.0.6"
     },
-    "node_preamble": {
-      "dependency": "transitive",
-      "description": {
-        "name": "node_preamble",
-        "sha256": "6e7eac89047ab8a8d26cf16127b5ed26de65209847630400f9aefd7cd5c730db",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.0.2"
-    },
     "package_config": {
       "dependency": "transitive",
       "description": {
@@ -404,11 +394,11 @@
       "dependency": "transitive",
       "description": {
         "name": "petitparser",
-        "sha256": "2f1564aadb14215e478563b5406cb80729d022158c01dc50c96013c2f7eb4790",
+        "sha256": "e26319313eacfffd9bd6050936e8f737348774320a1413df686c5568abfa14f8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.1.0"
+      "version": "7.3.0"
     },
     "platform": {
       "dependency": "transitive",
@@ -494,21 +484,21 @@
       "dependency": "transitive",
       "description": {
         "name": "shelf_packages_handler",
-        "sha256": "89f967eca29607c933ba9571d838be31d67f53f6e4ee15147d5dc2934fee1b1e",
+        "sha256": "7b777031586485816f79d8ea15470dcac045aee762d77b930185ae23374721ab",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.2"
+      "version": "3.0.3"
     },
     "shelf_static": {
       "dependency": "transitive",
       "description": {
         "name": "shelf_static",
-        "sha256": "480504af9e5323899c5be26a4f6c2fc4437d50954d39842f0290f4ae733d57b4",
+        "sha256": "fe0820d26d78b824abb2d5bfdecf10606b586144c43b8304402c1c3fb1df62dd",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.0"
+      "version": "1.2.1"
     },
     "shelf_web_socket": {
       "dependency": "transitive",
@@ -604,31 +594,31 @@
       "dependency": "transitive",
       "description": {
         "name": "test",
-        "sha256": "44b2fccf4407bcdb5e105c064c5d6b5e2a640c87761f8b03cdce8cf532d98cfa",
+        "sha256": "832518d26b7dd905f033a88a98b27d1dcdccbe033cb67503a4f6b944ca4f042c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.33.0"
+      "version": "1.34.0"
     },
     "test_api": {
       "dependency": "transitive",
       "description": {
         "name": "test_api",
-        "sha256": "47481c58bb92d0b1d218f0510ff5647e768f8e1256d07077a151fb520923b51d",
+        "sha256": "66fba8bafcac29831bcc317f93836447cdf6dc24da57d773d0be5665f5d8d544",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.15"
+      "version": "0.7.16"
     },
     "test_core": {
       "dependency": "transitive",
       "description": {
         "name": "test_core",
-        "sha256": "9dec4c178bd61493e1cd2060ffe701fcb61c43da2493e99590fb1b0cc82eb4af",
+        "sha256": "90e3f37f3a08b6932e6029425fd0216a25ca971d599723d4d00b58708c0486f6",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.6.21"
+      "version": "0.6.22"
     },
     "typed_data": {
       "dependency": "transitive",
@@ -704,11 +694,11 @@
       "dependency": "transitive",
       "description": {
         "name": "xml",
-        "sha256": "0fe8cc98946def31cbcbc8734aa4067031e6f65ea3a78a508060bfed2200bfeb",
+        "sha256": "e50aca797a31e0cc84de6fad87088c28adc6ea9f0cc41528c4218024e2253f59",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.1.0"
+      "version": "7.2.0"
     },
     "yaml": {
       "dependency": "direct dev",
@@ -732,6 +722,6 @@
     }
   },
   "sdks": {
-    "dart": ">=3.13.0 <4.0.0"
+    "dart": ">=3.14.0 <4.0.0"
   }
 }
