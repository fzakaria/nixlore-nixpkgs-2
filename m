From: "gilice" <104317939+gilice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/31] fluffychat: 1.11.2 -> 1.12.1
Date: Mon, 25 Sep 2023 00:43:50 +0000
Message-ID: <257166.patch.8137b82bb3d8@nixpkgs.nixlore.dev>
In-Reply-To: <257166@nixpkgs.nixlore.dev>
References: <257166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257166/commits/8137b82bb3d89d6955a8034e443a6be7e9c75893
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b59147582366aedf9d515d7e5301efc7f746f6e3)
---
 .../instant-messengers/fluffychat/default.nix |  10 +-
 .../instant-messengers/fluffychat/deps.json   | 643 ++++++++----------
 2 files changed, 302 insertions(+), 351 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
index 2a8ebf35c873..09d2af372a28 100644
--- a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
+++ b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
@@ -1,24 +1,24 @@
 { lib
 , fetchFromGitLab
 , imagemagick
-, flutter37
+, flutter
 , makeDesktopItem
 , gnome
 }:
 
-flutter37.buildFlutterApplication rec {
-  version = "1.11.2";
+flutter.buildFlutterApplication rec {
+  version = "1.12.1";
   name = "fluffychat";
 
   src = fetchFromGitLab {
     owner = "famedly";
     repo = "fluffychat";
     rev = "v${version}";
-    hash = "sha256-vHzZDkSgxcZf3y/+A645hxBverm34J5xNnNwyxnSVUA=";
+    hash = "sha256-F4oVscw5L8iQZtz5K+yo4tlPYYv1wfs88oyq5Uds20I=";
   };
 
   depsListFile = ./deps.json;
-  vendorHash = "sha256-u8YI4UBnEfPpvjBfhbo4LGolb56w94EiUlnLlYITdXQ=";
+  vendorHash = "sha256-u0cQ5ejyxhw4du3jXRB8oWsAlMtbw5nX+SMUUCuwklE=";
 
   desktopItem = makeDesktopItem {
     name = "Fluffychat";
diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/deps.json b/pkgs/applications/networking/instant-messengers/fluffychat/deps.json
index 111fc2812faf..ab3c8684d557 100644
--- a/pkgs/applications/networking/instant-messengers/fluffychat/deps.json
+++ b/pkgs/applications/networking/instant-messengers/fluffychat/deps.json
@@ -1,7 +1,7 @@
 [
   {
     "name": "fluffychat",
-    "version": "1.11.2+3360",
+    "version": "1.12.0+3452",
     "kind": "root",
     "source": "root",
     "dependencies": [
@@ -29,10 +29,14 @@
       "flutter_blurhash",
       "flutter_cache_manager",
       "flutter_foreground_task",
+      "flutter_highlighter",
+      "flutter_html",
+      "flutter_html_table",
+      "flutter_linkify",
       "flutter_local_notifications",
       "flutter_localizations",
       "flutter_map",
-      "flutter_matrix_html",
+      "flutter_math_fork",
       "flutter_olm",
       "flutter_openssl_crypto",
       "flutter_ringtone_player",
@@ -52,9 +56,9 @@
       "just_audio_mpv",
       "keyboard_shortcuts",
       "latlong2",
+      "linkify",
       "matrix",
       "matrix_homeserver_recommendations",
-      "matrix_link_text",
       "native_imaging",
       "package_info_plus",
       "path_provider",
@@ -90,55 +94,54 @@
       "integration_test",
       "msix",
       "translations_cleaner",
-      "ffi",
       "flutter_secure_storage_windows",
-      "geolocator_android"
+      "geolocator_android",
+      "wakelock_windows"
     ]
   },
   {
-    "name": "geolocator_android",
-    "version": "1.0.1",
+    "name": "wakelock_windows",
+    "version": "0.2.2",
     "kind": "transitive",
-    "source": "hosted",
+    "source": "git",
     "dependencies": [
       "flutter",
-      "geolocator_platform_interface"
+      "wakelock_platform_interface",
+      "win32"
     ]
   },
   {
-    "name": "geolocator_platform_interface",
-    "version": "2.3.6",
+    "name": "win32",
+    "version": "4.1.4",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
-      "flutter",
-      "plugin_platform_interface",
-      "vector_math",
-      "meta"
+      "ffi"
     ]
   },
   {
-    "name": "meta",
-    "version": "1.8.0",
+    "name": "ffi",
+    "version": "2.0.1",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": []
   },
   {
-    "name": "vector_math",
-    "version": "2.1.4",
+    "name": "wakelock_platform_interface",
+    "version": "0.3.0",
     "kind": "transitive",
     "source": "hosted",
-    "dependencies": []
+    "dependencies": [
+      "flutter",
+      "meta"
+    ]
   },
   {
-    "name": "plugin_platform_interface",
-    "version": "2.1.4",
+    "name": "meta",
+    "version": "1.9.1",
     "kind": "transitive",
     "source": "hosted",
-    "dependencies": [
-      "meta"
-    ]
+    "dependencies": []
   },
   {
     "name": "flutter",
@@ -162,6 +165,13 @@
     "source": "sdk",
     "dependencies": []
   },
+  {
+    "name": "vector_math",
+    "version": "2.1.4",
+    "kind": "transitive",
+    "source": "hosted",
+    "dependencies": []
+  },
   {
     "name": "material_color_utilities",
     "version": "0.2.0",
@@ -171,7 +181,7 @@
   },
   {
     "name": "js",
-    "version": "0.6.5",
+    "version": "0.6.7",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -180,30 +190,54 @@
   },
   {
     "name": "collection",
-    "version": "1.17.0",
+    "version": "1.17.1",
     "kind": "direct",
     "source": "hosted",
     "dependencies": []
   },
   {
     "name": "characters",
-    "version": "1.2.1",
+    "version": "1.3.0",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": []
   },
   {
-    "name": "flutter_secure_storage_windows",
-    "version": "1.1.2",
+    "name": "geolocator_android",
+    "version": "1.0.1",
     "kind": "transitive",
-    "source": "git",
-    "dependencies": []
+    "source": "hosted",
+    "dependencies": [
+      "flutter",
+      "geolocator_platform_interface"
+    ]
   },
   {
-    "name": "ffi",
-    "version": "2.0.1",
+    "name": "geolocator_platform_interface",
+    "version": "2.3.6",
+    "kind": "transitive",
+    "source": "hosted",
+    "dependencies": [
+      "flutter",
+      "plugin_platform_interface",
+      "vector_math",
+      "meta"
+    ]
+  },
+  {
+    "name": "plugin_platform_interface",
+    "version": "2.1.4",
     "kind": "transitive",
     "source": "hosted",
+    "dependencies": [
+      "meta"
+    ]
+  },
+  {
+    "name": "flutter_secure_storage_windows",
+    "version": "1.1.2",
+    "kind": "transitive",
+    "source": "git",
     "dependencies": []
   },
   {
@@ -258,7 +292,7 @@
   },
   {
     "name": "path",
-    "version": "1.8.2",
+    "version": "1.8.3",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": []
@@ -275,7 +309,7 @@
   },
   {
     "name": "async",
-    "version": "2.10.0",
+    "version": "2.11.0",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -292,7 +326,7 @@
   },
   {
     "name": "msix",
-    "version": "3.7.0",
+    "version": "3.11.1",
     "kind": "dev",
     "source": "hosted",
     "dependencies": [
@@ -310,7 +344,7 @@
   },
   {
     "name": "cli_util",
-    "version": "0.3.5",
+    "version": "0.4.0",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -339,7 +373,7 @@
   },
   {
     "name": "image",
-    "version": "3.1.3",
+    "version": "4.0.17",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -350,7 +384,7 @@
   },
   {
     "name": "xml",
-    "version": "5.4.1",
+    "version": "6.2.2",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -437,13 +471,11 @@
       "flutter_test",
       "path",
       "vm_service",
-      "archive",
       "async",
       "boolean_selector",
       "characters",
       "clock",
       "collection",
-      "crypto",
       "fake_async",
       "file",
       "js",
@@ -457,18 +489,16 @@
       "sync_http",
       "term_glyph",
       "test_api",
-      "typed_data",
       "vector_math",
       "webdriver"
     ]
   },
   {
     "name": "webdriver",
-    "version": "3.0.1",
+    "version": "3.0.2",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
-      "archive",
       "matcher",
       "path",
       "stack_trace",
@@ -493,17 +523,20 @@
   },
   {
     "name": "matcher",
-    "version": "0.12.13",
+    "version": "0.12.15",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
+      "async",
       "meta",
-      "stack_trace"
+      "stack_trace",
+      "term_glyph",
+      "test_api"
     ]
   },
   {
     "name": "test_api",
-    "version": "0.4.16",
+    "version": "0.5.1",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -557,7 +590,7 @@
   },
   {
     "name": "vm_service",
-    "version": "9.4.0",
+    "version": "11.3.0",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": []
@@ -603,13 +636,11 @@
       "meta",
       "vm_service",
       "webdriver",
-      "archive",
       "async",
       "boolean_selector",
       "characters",
       "clock",
       "collection",
-      "crypto",
       "js",
       "matcher",
       "material_color_utilities",
@@ -622,7 +653,6 @@
       "sync_http",
       "term_glyph",
       "test_api",
-      "typed_data",
       "vector_math"
     ]
   },
@@ -678,16 +708,16 @@
   },
   {
     "name": "flutter_native_splash",
-    "version": "2.2.0+1",
+    "version": "2.2.19",
     "kind": "dev",
     "source": "hosted",
     "dependencies": [
       "args",
       "flutter",
       "flutter_web_plugins",
-      "image",
       "js",
-      "lint",
+      "html",
+      "image",
       "meta",
       "path",
       "universal_io",
@@ -707,11 +737,23 @@
     ]
   },
   {
-    "name": "lint",
-    "version": "1.10.0",
+    "name": "html",
+    "version": "0.15.3",
     "kind": "transitive",
     "source": "hosted",
-    "dependencies": []
+    "dependencies": [
+      "csslib",
+      "source_span"
+    ]
+  },
+  {
+    "name": "csslib",
+    "version": "0.17.2",
+    "kind": "transitive",
+    "source": "hosted",
+    "dependencies": [
+      "source_span"
+    ]
   },
   {
     "name": "flutter_web_plugins",
@@ -812,25 +854,6 @@
       "typed_data"
     ]
   },
-  {
-    "name": "html",
-    "version": "0.15.2",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": [
-      "csslib",
-      "source_span"
-    ]
-  },
-  {
-    "name": "csslib",
-    "version": "0.17.2",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": [
-      "source_span"
-    ]
-  },
   {
     "name": "ansicolor",
     "version": "2.0.1",
@@ -914,7 +937,7 @@
   },
   {
     "name": "webrtc_interface",
-    "version": "1.0.11",
+    "version": "1.0.13",
     "kind": "direct",
     "source": "hosted",
     "dependencies": []
@@ -933,36 +956,6 @@
       "wakelock_windows"
     ]
   },
-  {
-    "name": "wakelock_windows",
-    "version": "0.2.1",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": [
-      "flutter",
-      "wakelock_platform_interface",
-      "win32"
-    ]
-  },
-  {
-    "name": "win32",
-    "version": "3.1.3",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": [
-      "ffi"
-    ]
-  },
-  {
-    "name": "wakelock_platform_interface",
-    "version": "0.3.0",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": [
-      "flutter",
-      "meta"
-    ]
-  },
   {
     "name": "wakelock_web",
     "version": "0.4.0",
@@ -1025,7 +1018,7 @@
   },
   {
     "name": "url_launcher_windows",
-    "version": "3.0.5",
+    "version": "3.0.6",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1066,7 +1059,7 @@
   },
   {
     "name": "url_launcher_linux",
-    "version": "3.0.4",
+    "version": "3.0.5",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1275,7 +1268,7 @@
   },
   {
     "name": "path_provider_windows",
-    "version": "2.1.5",
+    "version": "2.1.6",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1436,7 +1429,7 @@
   },
   {
     "name": "share_plus",
-    "version": "6.3.1",
+    "version": "7.0.0",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
@@ -1457,7 +1450,7 @@
   },
   {
     "name": "share_plus_platform_interface",
-    "version": "3.2.0",
+    "version": "3.2.1",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1738,34 +1731,23 @@
   },
   {
     "name": "package_info_plus",
-    "version": "1.4.3+1",
+    "version": "4.0.0",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
-      "flutter",
-      "package_info_plus_platform_interface",
-      "package_info_plus_linux",
-      "package_info_plus_macos",
-      "package_info_plus_windows",
-      "package_info_plus_web"
-    ]
-  },
-  {
-    "name": "package_info_plus_web",
-    "version": "1.0.6",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": [
+      "ffi",
       "flutter",
       "flutter_web_plugins",
       "http",
       "meta",
-      "package_info_plus_platform_interface"
+      "path",
+      "package_info_plus_platform_interface",
+      "win32"
     ]
   },
   {
     "name": "package_info_plus_platform_interface",
-    "version": "1.0.2",
+    "version": "2.0.1",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1774,38 +1756,6 @@
       "plugin_platform_interface"
     ]
   },
-  {
-    "name": "package_info_plus_windows",
-    "version": "2.1.0",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": [
-      "package_info_plus_platform_interface",
-      "ffi",
-      "flutter",
-      "win32"
-    ]
-  },
-  {
-    "name": "package_info_plus_macos",
-    "version": "1.3.0",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": [
-      "flutter"
-    ]
-  },
-  {
-    "name": "package_info_plus_linux",
-    "version": "1.0.5",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": [
-      "package_info_plus_platform_interface",
-      "flutter",
-      "path"
-    ]
-  },
   {
     "name": "native_imaging",
     "version": "0.1.0",
@@ -1816,16 +1766,6 @@
       "ffi"
     ]
   },
-  {
-    "name": "matrix_link_text",
-    "version": "1.0.2",
-    "kind": "direct",
-    "source": "hosted",
-    "dependencies": [
-      "flutter",
-      "url_launcher"
-    ]
-  },
   {
     "name": "matrix_homeserver_recommendations",
     "version": "0.3.0",
@@ -1838,7 +1778,7 @@
   },
   {
     "name": "matrix_api_lite",
-    "version": "1.1.10",
+    "version": "1.6.1",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1856,7 +1796,7 @@
   },
   {
     "name": "matrix",
-    "version": "0.18.0",
+    "version": "0.20.5",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
@@ -1954,7 +1894,7 @@
   },
   {
     "name": "blurhash_dart",
-    "version": "1.1.0",
+    "version": "1.2.1",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
@@ -1971,6 +1911,13 @@
       "collection"
     ]
   },
+  {
+    "name": "linkify",
+    "version": "5.0.0",
+    "kind": "direct",
+    "source": "hosted",
+    "dependencies": []
+  },
   {
     "name": "latlong2",
     "version": "0.8.1",
@@ -1982,11 +1929,12 @@
   },
   {
     "name": "intl",
-    "version": "0.17.0",
+    "version": "0.18.0",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
       "clock",
+      "meta",
       "path"
     ]
   },
@@ -2237,19 +2185,21 @@
   },
   {
     "name": "flutter_webrtc",
-    "version": "0.9.24",
+    "version": "0.9.31",
     "kind": "direct",
     "source": "git",
     "dependencies": [
+      "collection",
       "dart_webrtc",
       "flutter",
+      "js",
       "path_provider",
       "webrtc_interface"
     ]
   },
   {
     "name": "dart_webrtc",
-    "version": "1.0.15",
+    "version": "1.0.16",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -2462,54 +2412,10 @@
       "flutter"
     ]
   },
-  {
-    "name": "flutter_matrix_html",
-    "version": "1.1.0",
-    "kind": "direct",
-    "source": "hosted",
-    "dependencies": [
-      "html",
-      "flutter",
-      "cached_network_image",
-      "matrix_link_text",
-      "flutter_math_fork",
-      "flutter_highlight",
-      "isolate",
-      "highlight",
-      "crypto",
-      "csslib"
-    ]
-  },
-  {
-    "name": "highlight",
-    "version": "0.7.0",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": [
-      "collection"
-    ]
-  },
-  {
-    "name": "isolate",
-    "version": "2.1.1",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": []
-  },
-  {
-    "name": "flutter_highlight",
-    "version": "0.7.0",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": [
-      "flutter",
-      "highlight"
-    ]
-  },
   {
     "name": "flutter_math_fork",
-    "version": "0.4.2+2",
-    "kind": "transitive",
+    "version": "0.7.1",
+    "kind": "direct",
     "source": "hosted",
     "dependencies": [
       "flutter",
@@ -2522,145 +2428,54 @@
   },
   {
     "name": "flutter_svg",
-    "version": "0.22.0",
+    "version": "2.0.5",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
       "flutter",
-      "meta",
-      "path_drawing",
-      "vector_math",
-      "xml"
+      "vector_graphics",
+      "vector_graphics_codec",
+      "vector_graphics_compiler"
     ]
   },
   {
-    "name": "path_drawing",
-    "version": "0.5.1+1",
+    "name": "vector_graphics_compiler",
+    "version": "1.1.5",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
-      "vector_math",
+      "args",
       "meta",
       "path_parsing",
-      "flutter"
-    ]
-  },
-  {
-    "name": "path_parsing",
-    "version": "0.2.1",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": [
-      "vector_math",
-      "meta"
-    ]
-  },
-  {
-    "name": "cached_network_image",
-    "version": "3.2.3",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": [
-      "flutter",
-      "flutter_cache_manager",
-      "octo_image",
-      "cached_network_image_platform_interface",
-      "cached_network_image_web"
-    ]
-  },
-  {
-    "name": "cached_network_image_web",
-    "version": "1.0.2",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": [
-      "flutter",
-      "flutter_cache_manager",
-      "cached_network_image_platform_interface"
-    ]
-  },
-  {
-    "name": "cached_network_image_platform_interface",
-    "version": "2.0.0",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": [
-      "flutter",
-      "flutter_cache_manager"
-    ]
-  },
-  {
-    "name": "flutter_cache_manager",
-    "version": "3.3.0",
-    "kind": "direct",
-    "source": "hosted",
-    "dependencies": [
-      "clock",
-      "collection",
-      "file",
-      "flutter",
-      "http",
-      "path",
-      "path_provider",
-      "pedantic",
-      "rxdart",
-      "sqflite",
-      "uuid"
+      "xml",
+      "vector_graphics_codec"
     ]
   },
   {
-    "name": "sqflite",
-    "version": "2.2.6",
+    "name": "vector_graphics_codec",
+    "version": "1.1.5",
     "kind": "transitive",
     "source": "hosted",
-    "dependencies": [
-      "flutter",
-      "sqflite_common",
-      "path"
-    ]
+    "dependencies": []
   },
   {
-    "name": "sqflite_common",
-    "version": "2.4.3",
+    "name": "path_parsing",
+    "version": "1.0.1",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
-      "synchronized",
-      "path",
+      "vector_math",
       "meta"
     ]
   },
   {
-    "name": "synchronized",
-    "version": "3.0.1",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": []
-  },
-  {
-    "name": "pedantic",
-    "version": "1.11.1",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": []
-  },
-  {
-    "name": "octo_image",
-    "version": "1.0.2",
+    "name": "vector_graphics",
+    "version": "1.1.5",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
       "flutter",
-      "flutter_blurhash"
-    ]
-  },
-  {
-    "name": "flutter_blurhash",
-    "version": "0.7.0",
-    "kind": "direct",
-    "source": "hosted",
-    "dependencies": [
-      "flutter"
+      "vector_graphics_codec"
     ]
   },
   {
@@ -2810,7 +2625,7 @@
   },
   {
     "name": "dbus",
-    "version": "0.7.3",
+    "version": "0.7.8",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -2820,6 +2635,88 @@
       "xml"
     ]
   },
+  {
+    "name": "flutter_linkify",
+    "version": "6.0.0",
+    "kind": "direct",
+    "source": "hosted",
+    "dependencies": [
+      "flutter",
+      "linkify"
+    ]
+  },
+  {
+    "name": "flutter_html_table",
+    "version": "3.0.0-beta.2",
+    "kind": "direct",
+    "source": "hosted",
+    "dependencies": [
+      "flutter",
+      "html",
+      "flutter_html",
+      "flutter_layout_grid"
+    ]
+  },
+  {
+    "name": "flutter_layout_grid",
+    "version": "2.0.3",
+    "kind": "transitive",
+    "source": "hosted",
+    "dependencies": [
+      "flutter",
+      "collection",
+      "meta",
+      "quiver"
+    ]
+  },
+  {
+    "name": "quiver",
+    "version": "3.2.1",
+    "kind": "transitive",
+    "source": "hosted",
+    "dependencies": [
+      "matcher"
+    ]
+  },
+  {
+    "name": "flutter_html",
+    "version": "3.0.0-beta.2",
+    "kind": "direct",
+    "source": "hosted",
+    "dependencies": [
+      "html",
+      "csslib",
+      "collection",
+      "list_counter",
+      "flutter"
+    ]
+  },
+  {
+    "name": "list_counter",
+    "version": "1.0.2",
+    "kind": "transitive",
+    "source": "hosted",
+    "dependencies": []
+  },
+  {
+    "name": "flutter_highlighter",
+    "version": "0.1.1",
+    "kind": "direct",
+    "source": "hosted",
+    "dependencies": [
+      "flutter",
+      "highlighter"
+    ]
+  },
+  {
+    "name": "highlighter",
+    "version": "0.1.1",
+    "kind": "transitive",
+    "source": "hosted",
+    "dependencies": [
+      "collection"
+    ]
+  },
   {
     "name": "flutter_foreground_task",
     "version": "3.10.0",
@@ -2834,6 +2731,70 @@
       "shared_preferences_ios"
     ]
   },
+  {
+    "name": "flutter_cache_manager",
+    "version": "3.3.0",
+    "kind": "direct",
+    "source": "hosted",
+    "dependencies": [
+      "clock",
+      "collection",
+      "file",
+      "flutter",
+      "http",
+      "path",
+      "path_provider",
+      "pedantic",
+      "rxdart",
+      "sqflite",
+      "uuid"
+    ]
+  },
+  {
+    "name": "sqflite",
+    "version": "2.2.6",
+    "kind": "transitive",
+    "source": "hosted",
+    "dependencies": [
+      "flutter",
+      "sqflite_common",
+      "path"
+    ]
+  },
+  {
+    "name": "sqflite_common",
+    "version": "2.4.3",
+    "kind": "transitive",
+    "source": "hosted",
+    "dependencies": [
+      "synchronized",
+      "path",
+      "meta"
+    ]
+  },
+  {
+    "name": "synchronized",
+    "version": "3.0.1",
+    "kind": "transitive",
+    "source": "hosted",
+    "dependencies": []
+  },
+  {
+    "name": "pedantic",
+    "version": "1.11.1",
+    "kind": "transitive",
+    "source": "hosted",
+    "dependencies": []
+  },
+  {
+    "name": "flutter_blurhash",
+    "version": "0.7.0",
+    "kind": "direct",
+    "source": "hosted",
+    "dependencies": [
+      "flutter"
+    ]
+  },
   {
     "name": "flutter_app_lock",
     "version": "3.0.0",
@@ -2854,7 +2815,7 @@
   },
   {
     "name": "file_picker",
-    "version": "5.2.6",
+    "version": "5.3.0",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
@@ -3063,7 +3024,7 @@
   },
   {
     "name": "adaptive_dialog",
-    "version": "1.8.2",
+    "version": "1.9.0-no-macos.2",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
@@ -3072,19 +3033,9 @@
       "dynamic_color",
       "flutter",
       "intersperse",
-      "macos_ui",
       "meta"
     ]
   },
-  {
-    "name": "macos_ui",
-    "version": "1.12.2",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": [
-      "flutter"
-    ]
-  },
   {
     "name": "intersperse",
     "version": "2.0.0",
