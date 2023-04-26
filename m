From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fluffychat: 1.10.0 -> 1.11.0
Date: Wed, 26 Apr 2023 07:21:15 +0000
Message-ID: <228282.patch.0437c92f6e3c@nixpkgs.nixlore.dev>
In-Reply-To: <228282@nixpkgs.nixlore.dev>
References: <228282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228282/commits/0437c92f6e3c470a8ad06621c198e553a5ec70af
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/fluffychat/default.nix |   6 +-
 .../instant-messengers/fluffychat/deps.json   | 485 ++++++------------
 2 files changed, 172 insertions(+), 319 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
index 14cac0c95219..bf0dd678109d 100644
--- a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
+++ b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
@@ -6,18 +6,18 @@
 }:
 
 flutter.buildFlutterApplication rec {
-  version = "1.10.0";
+  version = "1.11.0";
   name = "fluffychat";
 
   src = fetchFromGitLab {
     owner = "famedly";
     repo = "fluffychat";
     rev = "v${version}";
-    hash = "sha256-tENYFrVRt0FBgbhR7D4sy6hJhWmYJDhKaAGsCBkAEt0=";
+    hash = "sha256-Z7BOGsirBVQxRJY4kmskCmPeZloc41/bf4/ExoO8VBk=";
   };
 
   depsListFile = ./deps.json;
-  vendorHash = "sha256-VSL3DDOYD2dEu0USFV4FvQweDsNG362TRBdrNGQrsH0=";
+  vendorHash = "sha256-axByNptbzGR7GQT4Gs2yaEyUCkCbI9RQNNOHN7CYd9A=";
 
   desktopItem = makeDesktopItem {
     name = "Fluffychat";
diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/deps.json b/pkgs/applications/networking/instant-messengers/fluffychat/deps.json
index 2a5ea5d9eb72..9d8e272ede6d 100644
--- a/pkgs/applications/networking/instant-messengers/fluffychat/deps.json
+++ b/pkgs/applications/networking/instant-messengers/fluffychat/deps.json
@@ -1,7 +1,7 @@
 [
   {
     "name": "fluffychat",
-    "version": "1.10.0+3253",
+    "version": "1.11.0+3254",
     "kind": "root",
     "source": "root",
     "dependencies": [
@@ -22,7 +22,7 @@
       "emoji_picker_flutter",
       "emoji_proposal",
       "emojis",
-      "file_picker_cross",
+      "file_picker",
       "flutter",
       "flutter_app_badger",
       "flutter_app_lock",
@@ -38,7 +38,7 @@
       "flutter_ringtone_player",
       "flutter_secure_storage",
       "flutter_typeahead",
-      "flutter_web_auth",
+      "flutter_web_auth_2",
       "flutter_webrtc",
       "future_loading_dialog",
       "geolocator",
@@ -91,8 +91,6 @@
       "msix",
       "translations_cleaner",
       "ffi",
-      "file_selector",
-      "file_selector_linux",
       "flutter_secure_storage_windows",
       "geolocator_android"
     ]
@@ -135,7 +133,7 @@
   },
   {
     "name": "plugin_platform_interface",
-    "version": "2.1.3",
+    "version": "2.1.4",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -202,66 +200,33 @@
     "dependencies": []
   },
   {
-    "name": "file_selector_linux",
-    "version": "0.9.1",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": [
-      "cross_file",
-      "file_selector_platform_interface",
-      "flutter"
-    ]
-  },
-  {
-    "name": "file_selector_platform_interface",
-    "version": "2.4.0",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": [
-      "cross_file",
-      "flutter",
-      "http",
-      "plugin_platform_interface"
-    ]
-  },
-  {
-    "name": "http",
-    "version": "0.13.5",
-    "kind": "direct",
-    "source": "hosted",
-    "dependencies": [
-      "async",
-      "http_parser",
-      "meta",
-      "path"
-    ]
-  },
-  {
-    "name": "path",
-    "version": "1.8.2",
+    "name": "ffi",
+    "version": "2.0.1",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": []
   },
   {
-    "name": "http_parser",
-    "version": "4.0.2",
-    "kind": "transitive",
+    "name": "translations_cleaner",
+    "version": "0.0.5",
+    "kind": "dev",
     "source": "hosted",
     "dependencies": [
-      "collection",
-      "source_span",
-      "string_scanner",
-      "typed_data"
+      "args",
+      "glob"
     ]
   },
   {
-    "name": "typed_data",
-    "version": "1.3.1",
+    "name": "glob",
+    "version": "2.1.1",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
-      "collection"
+      "async",
+      "collection",
+      "file",
+      "path",
+      "string_scanner"
     ]
   },
   {
@@ -292,141 +257,35 @@
     "dependencies": []
   },
   {
-    "name": "async",
-    "version": "2.10.0",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": [
-      "collection",
-      "meta"
-    ]
-  },
-  {
-    "name": "cross_file",
-    "version": "0.3.3+2",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": [
-      "js",
-      "meta"
-    ]
-  },
-  {
-    "name": "file_selector",
-    "version": "0.9.2+2",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": [
-      "file_selector_ios",
-      "file_selector_linux",
-      "file_selector_macos",
-      "file_selector_platform_interface",
-      "file_selector_web",
-      "file_selector_windows",
-      "flutter"
-    ]
-  },
-  {
-    "name": "file_selector_windows",
-    "version": "0.9.1+4",
+    "name": "path",
+    "version": "1.8.2",
     "kind": "transitive",
     "source": "hosted",
-    "dependencies": [
-      "cross_file",
-      "file_selector_platform_interface",
-      "flutter"
-    ]
+    "dependencies": []
   },
   {
-    "name": "file_selector_web",
-    "version": "0.9.0+2",
+    "name": "file",
+    "version": "6.1.4",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
-      "file_selector_platform_interface",
-      "flutter",
-      "flutter_web_plugins"
-    ]
-  },
-  {
-    "name": "flutter_web_plugins",
-    "version": "0.0.0",
-    "kind": "transitive",
-    "source": "sdk",
-    "dependencies": [
-      "flutter",
-      "js",
-      "characters",
-      "collection",
-      "material_color_utilities",
       "meta",
-      "vector_math"
-    ]
-  },
-  {
-    "name": "file_selector_macos",
-    "version": "0.9.0+4",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": [
-      "cross_file",
-      "file_selector_platform_interface",
-      "flutter"
-    ]
-  },
-  {
-    "name": "file_selector_ios",
-    "version": "0.5.0+2",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": [
-      "file_selector_platform_interface",
-      "flutter"
-    ]
-  },
-  {
-    "name": "ffi",
-    "version": "2.0.1",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": []
-  },
-  {
-    "name": "translations_cleaner",
-    "version": "0.0.5",
-    "kind": "dev",
-    "source": "hosted",
-    "dependencies": [
-      "args",
-      "glob"
+      "path"
     ]
   },
   {
-    "name": "glob",
-    "version": "2.1.1",
+    "name": "async",
+    "version": "2.10.0",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
-      "async",
       "collection",
-      "file",
-      "path",
-      "string_scanner"
-    ]
-  },
-  {
-    "name": "file",
-    "version": "6.1.4",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": [
-      "meta",
-      "path"
+      "meta"
     ]
   },
   {
     "name": "args",
-    "version": "2.3.2",
+    "version": "2.4.0",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": []
@@ -528,6 +387,15 @@
       "typed_data"
     ]
   },
+  {
+    "name": "typed_data",
+    "version": "1.3.1",
+    "kind": "transitive",
+    "source": "hosted",
+    "dependencies": [
+      "collection"
+    ]
+  },
   {
     "name": "get_it",
     "version": "7.2.0",
@@ -803,7 +671,7 @@
   },
   {
     "name": "tint",
-    "version": "2.0.0",
+    "version": "2.0.1",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": []
@@ -829,12 +697,11 @@
   },
   {
     "name": "universal_io",
-    "version": "2.0.4",
+    "version": "2.2.0",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
       "collection",
-      "crypto",
       "meta",
       "typed_data"
     ]
@@ -846,6 +713,21 @@
     "source": "hosted",
     "dependencies": []
   },
+  {
+    "name": "flutter_web_plugins",
+    "version": "0.0.0",
+    "kind": "transitive",
+    "source": "sdk",
+    "dependencies": [
+      "flutter",
+      "js",
+      "characters",
+      "collection",
+      "material_color_utilities",
+      "meta",
+      "vector_math"
+    ]
+  },
   {
     "name": "flutter_lints",
     "version": "2.0.1",
@@ -906,9 +788,33 @@
       "meta"
     ]
   },
+  {
+    "name": "http",
+    "version": "0.13.5",
+    "kind": "direct",
+    "source": "hosted",
+    "dependencies": [
+      "async",
+      "http_parser",
+      "meta",
+      "path"
+    ]
+  },
+  {
+    "name": "http_parser",
+    "version": "4.0.2",
+    "kind": "transitive",
+    "source": "hosted",
+    "dependencies": [
+      "collection",
+      "source_span",
+      "string_scanner",
+      "typed_data"
+    ]
+  },
   {
     "name": "html",
-    "version": "0.15.1",
+    "version": "0.15.2",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -947,7 +853,7 @@
   },
   {
     "name": "dart_style",
-    "version": "2.2.4",
+    "version": "2.2.5",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1029,7 +935,7 @@
   },
   {
     "name": "wakelock_windows",
-    "version": "0.2.0",
+    "version": "0.2.1",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1040,7 +946,7 @@
   },
   {
     "name": "win32",
-    "version": "2.7.0",
+    "version": "3.1.3",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1103,7 +1009,7 @@
   },
   {
     "name": "url_launcher",
-    "version": "6.1.8",
+    "version": "6.1.10",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
@@ -1119,7 +1025,7 @@
   },
   {
     "name": "url_launcher_windows",
-    "version": "3.0.3",
+    "version": "3.0.5",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1129,7 +1035,7 @@
   },
   {
     "name": "url_launcher_platform_interface",
-    "version": "2.1.1",
+    "version": "2.1.2",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1139,7 +1045,7 @@
   },
   {
     "name": "url_launcher_web",
-    "version": "2.0.14",
+    "version": "2.0.16",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1150,7 +1056,7 @@
   },
   {
     "name": "url_launcher_macos",
-    "version": "3.0.2",
+    "version": "3.0.4",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1160,7 +1066,7 @@
   },
   {
     "name": "url_launcher_linux",
-    "version": "3.0.2",
+    "version": "3.0.4",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1170,7 +1076,7 @@
   },
   {
     "name": "url_launcher_ios",
-    "version": "6.0.18",
+    "version": "6.1.3",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1180,7 +1086,7 @@
   },
   {
     "name": "url_launcher_android",
-    "version": "6.0.23",
+    "version": "6.0.25",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1199,7 +1105,7 @@
   },
   {
     "name": "video_player",
-    "version": "2.5.1",
+    "version": "2.6.0",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
@@ -1213,7 +1119,7 @@
   },
   {
     "name": "video_player_web",
-    "version": "2.0.13",
+    "version": "2.0.15",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1224,7 +1130,7 @@
   },
   {
     "name": "video_player_platform_interface",
-    "version": "6.0.1",
+    "version": "6.1.0",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1234,7 +1140,7 @@
   },
   {
     "name": "video_player_avfoundation",
-    "version": "2.3.8",
+    "version": "2.4.2",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1244,7 +1150,7 @@
   },
   {
     "name": "video_player_android",
-    "version": "2.3.10",
+    "version": "2.4.2",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1272,7 +1178,7 @@
   },
   {
     "name": "universal_html",
-    "version": "2.0.8",
+    "version": "2.2.1",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
@@ -1345,7 +1251,7 @@
   },
   {
     "name": "shared_preferences_windows",
-    "version": "2.1.3",
+    "version": "2.1.5",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1359,7 +1265,7 @@
   },
   {
     "name": "shared_preferences_platform_interface",
-    "version": "2.1.0",
+    "version": "2.1.1",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1369,7 +1275,7 @@
   },
   {
     "name": "path_provider_windows",
-    "version": "2.1.3",
+    "version": "2.1.5",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1382,7 +1288,7 @@
   },
   {
     "name": "path_provider_platform_interface",
-    "version": "2.0.5",
+    "version": "2.0.6",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1393,7 +1299,7 @@
   },
   {
     "name": "shared_preferences_web",
-    "version": "2.0.4",
+    "version": "2.0.6",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1414,7 +1320,7 @@
   },
   {
     "name": "shared_preferences_linux",
-    "version": "2.1.3",
+    "version": "2.1.5",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1428,7 +1334,7 @@
   },
   {
     "name": "path_provider_linux",
-    "version": "2.1.7",
+    "version": "2.1.10",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1462,7 +1368,7 @@
   },
   {
     "name": "shared_preferences_android",
-    "version": "2.0.15",
+    "version": "2.0.17",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1530,7 +1436,7 @@
   },
   {
     "name": "share_plus",
-    "version": "4.5.3",
+    "version": "6.3.1",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
@@ -1538,35 +1444,17 @@
       "meta",
       "mime",
       "flutter",
-      "share_plus_platform_interface",
-      "share_plus_linux",
-      "share_plus_macos",
-      "share_plus_windows",
-      "share_plus_web"
-    ]
-  },
-  {
-    "name": "share_plus_web",
-    "version": "3.1.0",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": [
-      "cross_file",
-      "share_plus_platform_interface",
-      "url_launcher",
-      "flutter",
       "flutter_web_plugins",
-      "meta",
-      "mime"
+      "share_plus_platform_interface",
+      "file",
+      "url_launcher_web",
+      "url_launcher_windows",
+      "url_launcher_linux",
+      "url_launcher_platform_interface",
+      "ffi",
+      "win32"
     ]
   },
-  {
-    "name": "mime",
-    "version": "1.0.4",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": []
-  },
   {
     "name": "share_plus_platform_interface",
     "version": "3.2.0",
@@ -1593,7 +1481,7 @@
   },
   {
     "name": "path_provider",
-    "version": "2.0.12",
+    "version": "2.0.13",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
@@ -1607,7 +1495,7 @@
   },
   {
     "name": "path_provider_foundation",
-    "version": "2.1.1",
+    "version": "2.2.0",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1617,7 +1505,7 @@
   },
   {
     "name": "path_provider_android",
-    "version": "2.0.22",
+    "version": "2.0.24",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -1626,39 +1514,20 @@
     ]
   },
   {
-    "name": "share_plus_windows",
-    "version": "3.0.1",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": [
-      "share_plus_platform_interface",
-      "flutter",
-      "meta",
-      "url_launcher"
-    ]
-  },
-  {
-    "name": "share_plus_macos",
-    "version": "3.0.1",
+    "name": "mime",
+    "version": "1.0.4",
     "kind": "transitive",
     "source": "hosted",
-    "dependencies": [
-      "share_plus_platform_interface",
-      "flutter"
-    ]
+    "dependencies": []
   },
   {
-    "name": "share_plus_linux",
-    "version": "3.0.1",
+    "name": "cross_file",
+    "version": "0.3.3+4",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
-      "cross_file",
-      "share_plus_platform_interface",
-      "file",
-      "flutter",
-      "meta",
-      "url_launcher"
+      "js",
+      "meta"
     ]
   },
   {
@@ -1987,7 +1856,7 @@
   },
   {
     "name": "matrix",
-    "version": "0.17.1",
+    "version": "0.18.0",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
@@ -2030,13 +1899,12 @@
   },
   {
     "name": "olm",
-    "version": "2.0.2",
+    "version": "2.0.3",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
       "js",
-      "ffi",
-      "dart_code_metrics"
+      "ffi"
     ]
   },
   {
@@ -2239,7 +2107,7 @@
   },
   {
     "name": "image_picker",
-    "version": "0.8.6+1",
+    "version": "0.8.7",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
@@ -2252,7 +2120,7 @@
   },
   {
     "name": "image_picker_platform_interface",
-    "version": "2.6.2",
+    "version": "2.6.3",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -2264,7 +2132,7 @@
   },
   {
     "name": "image_picker_ios",
-    "version": "0.8.6+6",
+    "version": "0.8.7+1",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -2274,7 +2142,7 @@
   },
   {
     "name": "image_picker_for_web",
-    "version": "2.1.10",
+    "version": "2.1.12",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -2285,7 +2153,7 @@
   },
   {
     "name": "image_picker_android",
-    "version": "0.8.5+5",
+    "version": "0.8.6+5",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -2296,7 +2164,7 @@
   },
   {
     "name": "flutter_plugin_android_lifecycle",
-    "version": "2.0.7",
+    "version": "2.0.9",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -2401,18 +2269,40 @@
     ]
   },
   {
-    "name": "flutter_web_auth",
-    "version": "0.5.0",
+    "name": "flutter_web_auth_2",
+    "version": "2.1.1",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
       "flutter",
-      "flutter_web_plugins"
+      "flutter_web_auth_2_platform_interface",
+      "flutter_web_plugins",
+      "url_launcher",
+      "window_to_front"
+    ]
+  },
+  {
+    "name": "window_to_front",
+    "version": "0.0.3",
+    "kind": "transitive",
+    "source": "hosted",
+    "dependencies": [
+      "flutter"
+    ]
+  },
+  {
+    "name": "flutter_web_auth_2_platform_interface",
+    "version": "2.1.0",
+    "kind": "transitive",
+    "source": "hosted",
+    "dependencies": [
+      "flutter",
+      "plugin_platform_interface"
     ]
   },
   {
     "name": "flutter_typeahead",
-    "version": "4.3.2",
+    "version": "4.3.7",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
@@ -2536,7 +2426,7 @@
   },
   {
     "name": "flutter_secure_storage_linux",
-    "version": "1.1.2",
+    "version": "1.1.3",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -2720,7 +2610,7 @@
   },
   {
     "name": "sqflite",
-    "version": "2.2.4+1",
+    "version": "2.2.6",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -2731,7 +2621,7 @@
   },
   {
     "name": "sqflite_common",
-    "version": "2.4.2+2",
+    "version": "2.4.3",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -2962,47 +2852,10 @@
       "flutter"
     ]
   },
-  {
-    "name": "file_picker_cross",
-    "version": "4.6.0",
-    "kind": "direct",
-    "source": "hosted",
-    "dependencies": [
-      "flutter",
-      "file_picker",
-      "http",
-      "http_parser",
-      "file_selector",
-      "file_selector_linux",
-      "flutter_file_dialog",
-      "path_provider",
-      "package_info_plus",
-      "share_plus",
-      "disk_space"
-    ]
-  },
-  {
-    "name": "disk_space",
-    "version": "0.2.1",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": [
-      "flutter"
-    ]
-  },
-  {
-    "name": "flutter_file_dialog",
-    "version": "2.3.2",
-    "kind": "transitive",
-    "source": "hosted",
-    "dependencies": [
-      "flutter"
-    ]
-  },
   {
     "name": "file_picker",
-    "version": "4.6.1",
-    "kind": "transitive",
+    "version": "5.2.6",
+    "kind": "direct",
     "source": "hosted",
     "dependencies": [
       "flutter",
@@ -3063,7 +2916,7 @@
   },
   {
     "name": "dynamic_color",
-    "version": "1.6.0",
+    "version": "1.6.2",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
@@ -3074,7 +2927,7 @@
   },
   {
     "name": "device_info_plus",
-    "version": "8.0.0",
+    "version": "8.1.0",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
@@ -3118,7 +2971,7 @@
   },
   {
     "name": "desktop_drop",
-    "version": "0.4.0",
+    "version": "0.4.1",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
@@ -3136,7 +2989,7 @@
   },
   {
     "name": "connectivity_plus",
-    "version": "3.0.2",
+    "version": "3.0.3",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
@@ -3159,7 +3012,7 @@
   },
   {
     "name": "connectivity_plus_platform_interface",
-    "version": "1.2.3",
+    "version": "1.2.4",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
@@ -3225,7 +3078,7 @@
   },
   {
     "name": "macos_ui",
-    "version": "1.7.6",
+    "version": "1.12.2",
     "kind": "transitive",
     "source": "hosted",
     "dependencies": [
