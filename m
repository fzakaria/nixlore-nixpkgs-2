From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] element-{web,desktop}: 1.8.4 -> 1.8.5
Date: Fri, 17 Sep 2021 21:46:49 +0000
Message-ID: <138331.patch.b194ad04ea1e@nixpkgs.nixlore.dev>
In-Reply-To: <138331@nixpkgs.nixlore.dev>
References: <138331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138331/commits/b194ad04ea1e840ad1f211c3d6ded6906634cb51
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 04732d7c56c72a5cbb12355df5701d06b971cece)

See https://github.com/NixOS/nixpkgs/pull/137869
---
 .../element/element-desktop-package.json      |   6 +-
 .../element/element-desktop-yarndeps.nix      | 432 +++++++++---------
 .../element/element-desktop.nix               |  28 +-
 .../element/element-web.nix                   |   4 +-
 4 files changed, 225 insertions(+), 245 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop-package.json b/pkgs/applications/networking/instant-messengers/element/element-desktop-package.json
index 340e8e22f642..65093878da2d 100644
--- a/pkgs/applications/networking/instant-messengers/element/element-desktop-package.json
+++ b/pkgs/applications/networking/instant-messengers/element/element-desktop-package.json
@@ -2,7 +2,7 @@
   "name": "element-desktop",
   "productName": "Element",
   "main": "lib/electron-main.js",
-  "version": "1.8.4",
+  "version": "1.8.5",
   "description": "A feature-rich client for Matrix.org",
   "author": "Element",
   "repository": {
@@ -54,7 +54,7 @@
     "@types/minimist": "^1.2.1",
     "@typescript-eslint/eslint-plugin": "^4.17.0",
     "@typescript-eslint/parser": "^4.17.0",
-    "allchange": "^1.0.0",
+    "allchange": "^1.0.2",
     "asar": "^2.0.1",
     "chokidar": "^3.5.2",
     "electron": "^13.1.9",
@@ -83,7 +83,7 @@
   },
   "build": {
     "appId": "im.riot.app",
-    "electronVersion": "13.1.9",
+    "electronVersion": "13.2.2",
     "files": [
       "package.json",
       {
diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop-yarndeps.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop-yarndeps.nix
index 698f582a4e21..9c46ef876250 100644
--- a/pkgs/applications/networking/instant-messengers/element/element-desktop-yarndeps.nix
+++ b/pkgs/applications/networking/instant-messengers/element/element-desktop-yarndeps.nix
@@ -10,11 +10,11 @@
       };
     }
     {
-      name = "_actions_core___core_1.4.0.tgz";
+      name = "_actions_core___core_1.5.0.tgz";
       path = fetchurl {
-        name = "_actions_core___core_1.4.0.tgz";
-        url  = "https://registry.yarnpkg.com/@actions/core/-/core-1.4.0.tgz";
-        sha1 = "cf2e6ee317e314b03886adfeb20e448d50d6e524";
+        name = "_actions_core___core_1.5.0.tgz";
+        url  = "https://registry.yarnpkg.com/@actions/core/-/core-1.5.0.tgz";
+        sha1 = "885b864700001a1b9a6fba247833a036e75ad9d3";
       };
     }
     {
@@ -42,11 +42,11 @@
       };
     }
     {
-      name = "_babel_generator___generator_7.14.8.tgz";
+      name = "_babel_generator___generator_7.15.0.tgz";
       path = fetchurl {
-        name = "_babel_generator___generator_7.14.8.tgz";
-        url  = "https://registry.yarnpkg.com/@babel/generator/-/generator-7.14.8.tgz";
-        sha1 = "bf86fd6af96cf3b74395a8ca409515f89423e070";
+        name = "_babel_generator___generator_7.15.0.tgz";
+        url  = "https://registry.yarnpkg.com/@babel/generator/-/generator-7.15.0.tgz";
+        sha1 = "a7d0c172e0d814974bad5aa77ace543b97917f15";
       };
     }
     {
@@ -82,11 +82,11 @@
       };
     }
     {
-      name = "_babel_helper_validator_identifier___helper_validator_identifier_7.14.8.tgz";
+      name = "_babel_helper_validator_identifier___helper_validator_identifier_7.14.9.tgz";
       path = fetchurl {
-        name = "_babel_helper_validator_identifier___helper_validator_identifier_7.14.8.tgz";
-        url  = "https://registry.yarnpkg.com/@babel/helper-validator-identifier/-/helper-validator-identifier-7.14.8.tgz";
-        sha1 = "32be33a756f29e278a0d644fa08a2c9e0f88a34c";
+        name = "_babel_helper_validator_identifier___helper_validator_identifier_7.14.9.tgz";
+        url  = "https://registry.yarnpkg.com/@babel/helper-validator-identifier/-/helper-validator-identifier-7.14.9.tgz";
+        sha1 = "6654d171b2024f6d8ee151bf2509699919131d48";
       };
     }
     {
@@ -98,19 +98,19 @@
       };
     }
     {
-      name = "_babel_parser___parser_7.14.8.tgz";
+      name = "_babel_parser___parser_7.15.3.tgz";
       path = fetchurl {
-        name = "_babel_parser___parser_7.14.8.tgz";
-        url  = "https://registry.yarnpkg.com/@babel/parser/-/parser-7.14.8.tgz";
-        sha1 = "66fd41666b2d7b840bd5ace7f7416d5ac60208d4";
+        name = "_babel_parser___parser_7.15.3.tgz";
+        url  = "https://registry.yarnpkg.com/@babel/parser/-/parser-7.15.3.tgz";
+        sha1 = "3416d9bea748052cfcb63dbcc27368105b1ed862";
       };
     }
     {
-      name = "_babel_runtime___runtime_7.14.8.tgz";
+      name = "_babel_runtime___runtime_7.15.3.tgz";
       path = fetchurl {
-        name = "_babel_runtime___runtime_7.14.8.tgz";
-        url  = "https://registry.yarnpkg.com/@babel/runtime/-/runtime-7.14.8.tgz";
-        sha1 = "7119a56f421018852694290b9f9148097391b446";
+        name = "_babel_runtime___runtime_7.15.3.tgz";
+        url  = "https://registry.yarnpkg.com/@babel/runtime/-/runtime-7.15.3.tgz";
+        sha1 = "2e1c2880ca118e5b2f9988322bd8a7656a32502b";
       };
     }
     {
@@ -122,19 +122,19 @@
       };
     }
     {
-      name = "_babel_traverse___traverse_7.14.8.tgz";
+      name = "_babel_traverse___traverse_7.15.0.tgz";
       path = fetchurl {
-        name = "_babel_traverse___traverse_7.14.8.tgz";
-        url  = "https://registry.yarnpkg.com/@babel/traverse/-/traverse-7.14.8.tgz";
-        sha1 = "c0253f02677c5de1a8ff9df6b0aacbec7da1a8ce";
+        name = "_babel_traverse___traverse_7.15.0.tgz";
+        url  = "https://registry.yarnpkg.com/@babel/traverse/-/traverse-7.15.0.tgz";
+        sha1 = "4cca838fd1b2a03283c1f38e141f639d60b3fc98";
       };
     }
     {
-      name = "_babel_types___types_7.14.8.tgz";
+      name = "_babel_types___types_7.15.0.tgz";
       path = fetchurl {
-        name = "_babel_types___types_7.14.8.tgz";
-        url  = "https://registry.yarnpkg.com/@babel/types/-/types-7.14.8.tgz";
-        sha1 = "38109de8fcadc06415fbd9b74df0065d4d41c728";
+        name = "_babel_types___types_7.15.0.tgz";
+        url  = "https://registry.yarnpkg.com/@babel/types/-/types-7.15.0.tgz";
+        sha1 = "61af11f2286c4e9c69ca8deb5f4375a73c72dcbd";
       };
     }
     {
@@ -146,11 +146,11 @@
       };
     }
     {
-      name = "_electron_get___get_1.12.4.tgz";
+      name = "_electron_get___get_1.13.0.tgz";
       path = fetchurl {
-        name = "_electron_get___get_1.12.4.tgz";
-        url  = "https://registry.yarnpkg.com/@electron/get/-/get-1.12.4.tgz";
-        sha1 = "a5971113fc1bf8fa12a8789dc20152a7359f06ab";
+        name = "_electron_get___get_1.13.0.tgz";
+        url  = "https://registry.yarnpkg.com/@electron/get/-/get-1.13.0.tgz";
+        sha1 = "95c6bcaff4f9a505ea46792424f451efea89228c";
       };
     }
     {
@@ -498,11 +498,11 @@
       };
     }
     {
-      name = "_npmcli_run_script___run_script_1.8.5.tgz";
+      name = "_npmcli_run_script___run_script_1.8.6.tgz";
       path = fetchurl {
-        name = "_npmcli_run_script___run_script_1.8.5.tgz";
-        url  = "https://registry.yarnpkg.com/@npmcli/run-script/-/run-script-1.8.5.tgz";
-        sha1 = "f250a0c5e1a08a792d775a315d0ff42fc3a51e1d";
+        name = "_npmcli_run_script___run_script_1.8.6.tgz";
+        url  = "https://registry.yarnpkg.com/@npmcli/run-script/-/run-script-1.8.6.tgz";
+        sha1 = "18314802a6660b0d4baa4c3afe7f1ad39d8c28b7";
       };
     }
     {
@@ -537,14 +537,6 @@
         sha1 = "0c3f5bed440822182e972317122acb65d311a5ed";
       };
     }
-    {
-      name = "_octokit_openapi_types___openapi_types_9.3.0.tgz";
-      path = fetchurl {
-        name = "_octokit_openapi_types___openapi_types_9.3.0.tgz";
-        url  = "https://registry.yarnpkg.com/@octokit/openapi-types/-/openapi-types-9.3.0.tgz";
-        sha1 = "160347858d727527901c6aae7f7d5c2414cc1f2e";
-      };
-    }
     {
       name = "_octokit_openapi_types___openapi_types_9.7.0.tgz";
       path = fetchurl {
@@ -561,14 +553,6 @@
         sha1 = "264189dd3ce881c6c33758824aac05a4002e056a";
       };
     }
-    {
-      name = "_octokit_plugin_paginate_rest___plugin_paginate_rest_2.15.0.tgz";
-      path = fetchurl {
-        name = "_octokit_plugin_paginate_rest___plugin_paginate_rest_2.15.0.tgz";
-        url  = "https://registry.yarnpkg.com/@octokit/plugin-paginate-rest/-/plugin-paginate-rest-2.15.0.tgz";
-        sha1 = "9c956c3710b2bd786eb3814eaf5a2b17392c150d";
-      };
-    }
     {
       name = "_octokit_plugin_request_log___plugin_request_log_1.0.4.tgz";
       path = fetchurl {
@@ -577,14 +561,6 @@
         sha1 = "5e50ed7083a613816b1e4a28aeec5fb7f1462e85";
       };
     }
-    {
-      name = "_octokit_plugin_rest_endpoint_methods___plugin_rest_endpoint_methods_5.6.0.tgz";
-      path = fetchurl {
-        name = "_octokit_plugin_rest_endpoint_methods___plugin_rest_endpoint_methods_5.6.0.tgz";
-        url  = "https://registry.yarnpkg.com/@octokit/plugin-rest-endpoint-methods/-/plugin-rest-endpoint-methods-5.6.0.tgz";
-        sha1 = "c28833b88d0f07bf94093405d02d43d73c7de99b";
-      };
-    }
     {
       name = "_octokit_plugin_rest_endpoint_methods___plugin_rest_endpoint_methods_5.8.0.tgz";
       path = fetchurl {
@@ -602,27 +578,19 @@
       };
     }
     {
-      name = "_octokit_request___request_5.6.0.tgz";
-      path = fetchurl {
-        name = "_octokit_request___request_5.6.0.tgz";
-        url  = "https://registry.yarnpkg.com/@octokit/request/-/request-5.6.0.tgz";
-        sha1 = "6084861b6e4fa21dc40c8e2a739ec5eff597e672";
-      };
-    }
-    {
-      name = "_octokit_rest___rest_18.8.0.tgz";
+      name = "_octokit_request___request_5.6.1.tgz";
       path = fetchurl {
-        name = "_octokit_rest___rest_18.8.0.tgz";
-        url  = "https://registry.yarnpkg.com/@octokit/rest/-/rest-18.8.0.tgz";
-        sha1 = "ba24f7ba554f015a7ae2b7cc2aecef5386ddfea5";
+        name = "_octokit_request___request_5.6.1.tgz";
+        url  = "https://registry.yarnpkg.com/@octokit/request/-/request-5.6.1.tgz";
+        sha1 = "f97aff075c37ab1d427c49082fefeef0dba2d8ce";
       };
     }
     {
-      name = "_octokit_types___types_6.23.0.tgz";
+      name = "_octokit_rest___rest_18.9.1.tgz";
       path = fetchurl {
-        name = "_octokit_types___types_6.23.0.tgz";
-        url  = "https://registry.yarnpkg.com/@octokit/types/-/types-6.23.0.tgz";
-        sha1 = "b39f242b20036e89fa8f34f7962b4e9b7ff8f65b";
+        name = "_octokit_rest___rest_18.9.1.tgz";
+        url  = "https://registry.yarnpkg.com/@octokit/rest/-/rest-18.9.1.tgz";
+        sha1 = "db1d7ac1d7b10e908f7d4b78fe35a392554ccb26";
       };
     }
     {
@@ -674,11 +642,11 @@
       };
     }
     {
-      name = "_types_debug___debug_4.1.6.tgz";
+      name = "_types_debug___debug_4.1.7.tgz";
       path = fetchurl {
-        name = "_types_debug___debug_4.1.6.tgz";
-        url  = "https://registry.yarnpkg.com/@types/debug/-/debug-4.1.6.tgz";
-        sha1 = "0b7018723084918a865eff99249c490505df2163";
+        name = "_types_debug___debug_4.1.7.tgz";
+        url  = "https://registry.yarnpkg.com/@types/debug/-/debug-4.1.7.tgz";
+        sha1 = "7cc0ea761509124709b8b2d1090d8f6c17aadb82";
       };
     }
     {
@@ -698,11 +666,11 @@
       };
     }
     {
-      name = "_types_json_schema___json_schema_7.0.8.tgz";
+      name = "_types_json_schema___json_schema_7.0.9.tgz";
       path = fetchurl {
-        name = "_types_json_schema___json_schema_7.0.8.tgz";
-        url  = "https://registry.yarnpkg.com/@types/json-schema/-/json-schema-7.0.8.tgz";
-        sha1 = "edf1bf1dbf4e04413ca8e5b17b3b7d7d54b59818";
+        name = "_types_json_schema___json_schema_7.0.9.tgz";
+        url  = "https://registry.yarnpkg.com/@types/json-schema/-/json-schema-7.0.9.tgz";
+        sha1 = "97edc9037ea0c38585320b28964dde3b39e4660d";
       };
     }
     {
@@ -722,19 +690,27 @@
       };
     }
     {
-      name = "_types_node___node_16.4.0.tgz";
+      name = "_types_ms___ms_0.7.31.tgz";
+      path = fetchurl {
+        name = "_types_ms___ms_0.7.31.tgz";
+        url  = "https://registry.yarnpkg.com/@types/ms/-/ms-0.7.31.tgz";
+        sha1 = "31b7ca6407128a3d2bbc27fe2d21b345397f6197";
+      };
+    }
+    {
+      name = "_types_node___node_16.7.1.tgz";
       path = fetchurl {
-        name = "_types_node___node_16.4.0.tgz";
-        url  = "https://registry.yarnpkg.com/@types/node/-/node-16.4.0.tgz";
-        sha1 = "2c219eaa3b8d1e4d04f4dd6e40bc68c7467d5272";
+        name = "_types_node___node_16.7.1.tgz";
+        url  = "https://registry.yarnpkg.com/@types/node/-/node-16.7.1.tgz";
+        sha1 = "c6b9198178da504dfca1fd0be9b2e1002f1586f0";
       };
     }
     {
-      name = "_types_node___node_14.17.5.tgz";
+      name = "_types_node___node_14.17.11.tgz";
       path = fetchurl {
-        name = "_types_node___node_14.17.5.tgz";
-        url  = "https://registry.yarnpkg.com/@types/node/-/node-14.17.5.tgz";
-        sha1 = "b59daf6a7ffa461b5648456ca59050ba8e40ed54";
+        name = "_types_node___node_14.17.11.tgz";
+        url  = "https://registry.yarnpkg.com/@types/node/-/node-14.17.11.tgz";
+        sha1 = "82d266d657aec5ff01ca59f2ffaff1bb43f7bf0f";
       };
     }
     {
@@ -770,59 +746,59 @@
       };
     }
     {
-      name = "_typescript_eslint_eslint_plugin___eslint_plugin_4.28.4.tgz";
+      name = "_typescript_eslint_eslint_plugin___eslint_plugin_4.29.3.tgz";
       path = fetchurl {
-        name = "_typescript_eslint_eslint_plugin___eslint_plugin_4.28.4.tgz";
-        url  = "https://registry.yarnpkg.com/@typescript-eslint/eslint-plugin/-/eslint-plugin-4.28.4.tgz";
-        sha1 = "e73c8cabbf3f08dee0e1bda65ed4e622ae8f8921";
+        name = "_typescript_eslint_eslint_plugin___eslint_plugin_4.29.3.tgz";
+        url  = "https://registry.yarnpkg.com/@typescript-eslint/eslint-plugin/-/eslint-plugin-4.29.3.tgz";
+        sha1 = "95cb8029a8bd8bd9c7f4ab95074a7cb2115adefa";
       };
     }
     {
-      name = "_typescript_eslint_experimental_utils___experimental_utils_4.28.4.tgz";
+      name = "_typescript_eslint_experimental_utils___experimental_utils_4.29.3.tgz";
       path = fetchurl {
-        name = "_typescript_eslint_experimental_utils___experimental_utils_4.28.4.tgz";
-        url  = "https://registry.yarnpkg.com/@typescript-eslint/experimental-utils/-/experimental-utils-4.28.4.tgz";
-        sha1 = "9c70c35ebed087a5c70fb0ecd90979547b7fec96";
+        name = "_typescript_eslint_experimental_utils___experimental_utils_4.29.3.tgz";
+        url  = "https://registry.yarnpkg.com/@typescript-eslint/experimental-utils/-/experimental-utils-4.29.3.tgz";
+        sha1 = "52e437a689ccdef73e83c5106b34240a706f15e1";
       };
     }
     {
-      name = "_typescript_eslint_parser___parser_4.28.4.tgz";
+      name = "_typescript_eslint_parser___parser_4.29.3.tgz";
       path = fetchurl {
-        name = "_typescript_eslint_parser___parser_4.28.4.tgz";
-        url  = "https://registry.yarnpkg.com/@typescript-eslint/parser/-/parser-4.28.4.tgz";
-        sha1 = "bc462dc2779afeefdcf49082516afdc3e7b96fab";
+        name = "_typescript_eslint_parser___parser_4.29.3.tgz";
+        url  = "https://registry.yarnpkg.com/@typescript-eslint/parser/-/parser-4.29.3.tgz";
+        sha1 = "2ac25535f34c0e98f50c0e6b28c679c2357d45f2";
       };
     }
     {
-      name = "_typescript_eslint_scope_manager___scope_manager_4.28.4.tgz";
+      name = "_typescript_eslint_scope_manager___scope_manager_4.29.3.tgz";
       path = fetchurl {
-        name = "_typescript_eslint_scope_manager___scope_manager_4.28.4.tgz";
-        url  = "https://registry.yarnpkg.com/@typescript-eslint/scope-manager/-/scope-manager-4.28.4.tgz";
-        sha1 = "bdbce9b6a644e34f767bd68bc17bb14353b9fe7f";
+        name = "_typescript_eslint_scope_manager___scope_manager_4.29.3.tgz";
+        url  = "https://registry.yarnpkg.com/@typescript-eslint/scope-manager/-/scope-manager-4.29.3.tgz";
+        sha1 = "497dec66f3a22e459f6e306cf14021e40ec86e19";
       };
     }
     {
-      name = "_typescript_eslint_types___types_4.28.4.tgz";
+      name = "_typescript_eslint_types___types_4.29.3.tgz";
       path = fetchurl {
-        name = "_typescript_eslint_types___types_4.28.4.tgz";
-        url  = "https://registry.yarnpkg.com/@typescript-eslint/types/-/types-4.28.4.tgz";
-        sha1 = "41acbd79b5816b7c0dd7530a43d97d020d3aeb42";
+        name = "_typescript_eslint_types___types_4.29.3.tgz";
+        url  = "https://registry.yarnpkg.com/@typescript-eslint/types/-/types-4.29.3.tgz";
+        sha1 = "d7980c49aef643d0af8954c9f14f656b7fd16017";
       };
     }
     {
-      name = "_typescript_eslint_typescript_estree___typescript_estree_4.28.4.tgz";
+      name = "_typescript_eslint_typescript_estree___typescript_estree_4.29.3.tgz";
       path = fetchurl {
-        name = "_typescript_eslint_typescript_estree___typescript_estree_4.28.4.tgz";
-        url  = "https://registry.yarnpkg.com/@typescript-eslint/typescript-estree/-/typescript-estree-4.28.4.tgz";
-        sha1 = "252e6863278dc0727244be9e371eb35241c46d00";
+        name = "_typescript_eslint_typescript_estree___typescript_estree_4.29.3.tgz";
+        url  = "https://registry.yarnpkg.com/@typescript-eslint/typescript-estree/-/typescript-estree-4.29.3.tgz";
+        sha1 = "1bafad610015c4ded35c85a70b6222faad598b40";
       };
     }
     {
-      name = "_typescript_eslint_visitor_keys___visitor_keys_4.28.4.tgz";
+      name = "_typescript_eslint_visitor_keys___visitor_keys_4.29.3.tgz";
       path = fetchurl {
-        name = "_typescript_eslint_visitor_keys___visitor_keys_4.28.4.tgz";
-        url  = "https://registry.yarnpkg.com/@typescript-eslint/visitor-keys/-/visitor-keys-4.28.4.tgz";
-        sha1 = "92dacfefccd6751cbb0a964f06683bfd72d0c4d3";
+        name = "_typescript_eslint_visitor_keys___visitor_keys_4.29.3.tgz";
+        url  = "https://registry.yarnpkg.com/@typescript-eslint/visitor-keys/-/visitor-keys-4.29.3.tgz";
+        sha1 = "c691760a00bd86bf8320d2a90a93d86d322f1abf";
       };
     }
     {
@@ -898,11 +874,11 @@
       };
     }
     {
-      name = "allchange___allchange_1.0.0.tgz";
+      name = "allchange___allchange_1.0.2.tgz";
       path = fetchurl {
-        name = "allchange___allchange_1.0.0.tgz";
-        url  = "https://registry.yarnpkg.com/allchange/-/allchange-1.0.0.tgz";
-        sha1 = "f5177b7d97f8e97a2d059a1524db9a72d94dc6d2";
+        name = "allchange___allchange_1.0.2.tgz";
+        url  = "https://registry.yarnpkg.com/allchange/-/allchange-1.0.2.tgz";
+        sha1 = "86b9190e12b7ede4f230ae763cbd504c48fd907b";
       };
     }
     {
@@ -1122,11 +1098,11 @@
       };
     }
     {
-      name = "async___async_3.2.0.tgz";
+      name = "async___async_3.2.1.tgz";
       path = fetchurl {
-        name = "async___async_3.2.0.tgz";
-        url  = "https://registry.yarnpkg.com/async/-/async-3.2.0.tgz";
-        sha1 = "b3a2685c5ebb641d3de02d161002c60fc9f85720";
+        name = "async___async_3.2.1.tgz";
+        url  = "https://registry.yarnpkg.com/async/-/async-3.2.1.tgz";
+        sha1 = "d3274ec66d107a47476a4c49136aacdb00665fc8";
       };
     }
     {
@@ -1250,11 +1226,11 @@
       };
     }
     {
-      name = "boolean___boolean_3.1.2.tgz";
+      name = "boolean___boolean_3.1.4.tgz";
       path = fetchurl {
-        name = "boolean___boolean_3.1.2.tgz";
-        url  = "https://registry.yarnpkg.com/boolean/-/boolean-3.1.2.tgz";
-        sha1 = "e30f210a26b02458482a8cc353ab06f262a780c2";
+        name = "boolean___boolean_3.1.4.tgz";
+        url  = "https://registry.yarnpkg.com/boolean/-/boolean-3.1.4.tgz";
+        sha1 = "f51a2fb5838a99e06f9b6ec1edb674de67026435";
       };
     }
     {
@@ -1306,11 +1282,11 @@
       };
     }
     {
-      name = "buffer_from___buffer_from_1.1.1.tgz";
+      name = "buffer_from___buffer_from_1.1.2.tgz";
       path = fetchurl {
-        name = "buffer_from___buffer_from_1.1.1.tgz";
-        url  = "https://registry.yarnpkg.com/buffer-from/-/buffer-from-1.1.1.tgz";
-        sha1 = "32713bc028f75c02fdb710d7c7bcec1f2c6070ef";
+        name = "buffer_from___buffer_from_1.1.2.tgz";
+        url  = "https://registry.yarnpkg.com/buffer-from/-/buffer-from-1.1.2.tgz";
+        sha1 = "2b146a6fd72e80b4f55d255f35ed59a3a9a41bd5";
       };
     }
     {
@@ -1394,11 +1370,11 @@
       };
     }
     {
-      name = "chalk___chalk_4.1.1.tgz";
+      name = "chalk___chalk_4.1.2.tgz";
       path = fetchurl {
-        name = "chalk___chalk_4.1.1.tgz";
-        url  = "https://registry.yarnpkg.com/chalk/-/chalk-4.1.1.tgz";
-        sha1 = "c80b3fab28bf6371e6863325eee67e618b77e6ad";
+        name = "chalk___chalk_4.1.2.tgz";
+        url  = "https://registry.yarnpkg.com/chalk/-/chalk-4.1.2.tgz";
+        sha1 = "aac4e2b7734a740867aeb16bf02aad556a1e7a01";
       };
     }
     {
@@ -1634,11 +1610,11 @@
       };
     }
     {
-      name = "core_js___core_js_3.15.2.tgz";
+      name = "core_js___core_js_3.16.3.tgz";
       path = fetchurl {
-        name = "core_js___core_js_3.15.2.tgz";
-        url  = "https://registry.yarnpkg.com/core-js/-/core-js-3.15.2.tgz";
-        sha1 = "740660d2ff55ef34ce664d7e2455119c5bdd3d61";
+        name = "core_js___core_js_3.16.3.tgz";
+        url  = "https://registry.yarnpkg.com/core-js/-/core-js-3.16.3.tgz";
+        sha1 = "1f2d43c51a9ed014cc6c83440af14697ae4b75f2";
       };
     }
     {
@@ -1970,11 +1946,11 @@
       };
     }
     {
-      name = "electron_notarize___electron_notarize_1.0.0.tgz";
+      name = "electron_notarize___electron_notarize_1.1.0.tgz";
       path = fetchurl {
-        name = "electron_notarize___electron_notarize_1.0.0.tgz";
-        url  = "https://registry.yarnpkg.com/electron-notarize/-/electron-notarize-1.0.0.tgz";
-        sha1 = "bc925b1ccc3f79e58e029e8c4706572b01a9fd8f";
+        name = "electron_notarize___electron_notarize_1.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/electron-notarize/-/electron-notarize-1.1.0.tgz";
+        sha1 = "00ed0182366b97f5593cb5ccdcf1120f1de37179";
       };
     }
     {
@@ -2002,11 +1978,11 @@
       };
     }
     {
-      name = "electron___electron_13.1.9.tgz";
+      name = "electron___electron_13.2.2.tgz";
       path = fetchurl {
-        name = "electron___electron_13.1.9.tgz";
-        url  = "https://registry.yarnpkg.com/electron/-/electron-13.1.9.tgz";
-        sha1 = "668e2632b81e9fa21edfd32876282d3e2ff7fd76";
+        name = "electron___electron_13.2.2.tgz";
+        url  = "https://registry.yarnpkg.com/electron/-/electron-13.2.2.tgz";
+        sha1 = "332d91891d0db4f9a1d22d4d0bc3b500e59dc051";
       };
     }
     {
@@ -2298,11 +2274,11 @@
       };
     }
     {
-      name = "ext___ext_1.4.0.tgz";
+      name = "ext___ext_1.5.0.tgz";
       path = fetchurl {
-        name = "ext___ext_1.4.0.tgz";
-        url  = "https://registry.yarnpkg.com/ext/-/ext-1.4.0.tgz";
-        sha1 = "89ae7a07158f79d35517882904324077e4379244";
+        name = "ext___ext_1.5.0.tgz";
+        url  = "https://registry.yarnpkg.com/ext/-/ext-1.5.0.tgz";
+        sha1 = "e93b97ae0cb23f8370380f6107d2d2b7887687ad";
       };
     }
     {
@@ -2370,11 +2346,11 @@
       };
     }
     {
-      name = "fastq___fastq_1.11.1.tgz";
+      name = "fastq___fastq_1.12.0.tgz";
       path = fetchurl {
-        name = "fastq___fastq_1.11.1.tgz";
-        url  = "https://registry.yarnpkg.com/fastq/-/fastq-1.11.1.tgz";
-        sha1 = "5d8175aae17db61947f8b162cfc7f63264d22807";
+        name = "fastq___fastq_1.12.0.tgz";
+        url  = "https://registry.yarnpkg.com/fastq/-/fastq-1.12.0.tgz";
+        sha1 = "ed7b6ab5d62393fb2cc591c853652a5c318bf794";
       };
     }
     {
@@ -2442,11 +2418,11 @@
       };
     }
     {
-      name = "flatted___flatted_3.2.1.tgz";
+      name = "flatted___flatted_3.2.2.tgz";
       path = fetchurl {
-        name = "flatted___flatted_3.2.1.tgz";
-        url  = "https://registry.yarnpkg.com/flatted/-/flatted-3.2.1.tgz";
-        sha1 = "bbef080d95fca6709362c73044a1634f7c6e7d05";
+        name = "flatted___flatted_3.2.2.tgz";
+        url  = "https://registry.yarnpkg.com/flatted/-/flatted-3.2.2.tgz";
+        sha1 = "64bfed5cb68fe3ca78b3eb214ad97b63bedce561";
       };
     }
     {
@@ -2682,11 +2658,11 @@
       };
     }
     {
-      name = "graceful_fs___graceful_fs_4.2.6.tgz";
+      name = "graceful_fs___graceful_fs_4.2.8.tgz";
       path = fetchurl {
-        name = "graceful_fs___graceful_fs_4.2.6.tgz";
-        url  = "https://registry.yarnpkg.com/graceful-fs/-/graceful-fs-4.2.6.tgz";
-        sha1 = "ff040b2b0853b23c3d31027523706f1885d76bee";
+        name = "graceful_fs___graceful_fs_4.2.8.tgz";
+        url  = "https://registry.yarnpkg.com/graceful-fs/-/graceful-fs-4.2.8.tgz";
+        sha1 = "e412b8d33f5e006593cbd3cee6df9f2cebbe802a";
       };
     }
     {
@@ -3490,11 +3466,11 @@
       };
     }
     {
-      name = "make_fetch_happen___make_fetch_happen_9.0.4.tgz";
+      name = "make_fetch_happen___make_fetch_happen_9.1.0.tgz";
       path = fetchurl {
-        name = "make_fetch_happen___make_fetch_happen_9.0.4.tgz";
-        url  = "https://registry.yarnpkg.com/make-fetch-happen/-/make-fetch-happen-9.0.4.tgz";
-        sha1 = "ceaa100e60e0ef9e8d1ede94614bb2ba83c8bb24";
+        name = "make_fetch_happen___make_fetch_happen_9.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/make-fetch-happen/-/make-fetch-happen-9.1.0.tgz";
+        sha1 = "53085a09e7971433e6765f7971bf63f4e05cb968";
       };
     }
     {
@@ -3538,19 +3514,19 @@
       };
     }
     {
-      name = "mime_db___mime_db_1.48.0.tgz";
+      name = "mime_db___mime_db_1.49.0.tgz";
       path = fetchurl {
-        name = "mime_db___mime_db_1.48.0.tgz";
-        url  = "https://registry.yarnpkg.com/mime-db/-/mime-db-1.48.0.tgz";
-        sha1 = "e35b31045dd7eada3aaad537ed88a33afbef2d1d";
+        name = "mime_db___mime_db_1.49.0.tgz";
+        url  = "https://registry.yarnpkg.com/mime-db/-/mime-db-1.49.0.tgz";
+        sha1 = "f3dfde60c99e9cf3bc9701d687778f537001cbed";
       };
     }
     {
-      name = "mime_types___mime_types_2.1.31.tgz";
+      name = "mime_types___mime_types_2.1.32.tgz";
       path = fetchurl {
-        name = "mime_types___mime_types_2.1.31.tgz";
-        url  = "https://registry.yarnpkg.com/mime-types/-/mime-types-2.1.31.tgz";
-        sha1 = "a00d76b74317c61f9c2db2218b8e9f8e9c5c9e6b";
+        name = "mime_types___mime_types_2.1.32.tgz";
+        url  = "https://registry.yarnpkg.com/mime-types/-/mime-types-2.1.32.tgz";
+        sha1 = "1d00e89e7de7fe02008db61001d9e02852670fd5";
       };
     }
     {
@@ -3746,11 +3722,11 @@
       };
     }
     {
-      name = "needle___needle_2.8.0.tgz";
+      name = "needle___needle_2.9.0.tgz";
       path = fetchurl {
-        name = "needle___needle_2.8.0.tgz";
-        url  = "https://registry.yarnpkg.com/needle/-/needle-2.8.0.tgz";
-        sha1 = "1c8ef9c1a2c29dcc1e83d73809d7bc681c80a048";
+        name = "needle___needle_2.9.0.tgz";
+        url  = "https://registry.yarnpkg.com/needle/-/needle-2.9.0.tgz";
+        sha1 = "c680e401f99b6c3d8d1f315756052edf3dc3bdff";
       };
     }
     {
@@ -4106,11 +4082,11 @@
       };
     }
     {
-      name = "parse_headers___parse_headers_2.0.3.tgz";
+      name = "parse_headers___parse_headers_2.0.4.tgz";
       path = fetchurl {
-        name = "parse_headers___parse_headers_2.0.3.tgz";
-        url  = "https://registry.yarnpkg.com/parse-headers/-/parse-headers-2.0.3.tgz";
-        sha1 = "5e8e7512383d140ba02f0c7aa9f49b4399c92515";
+        name = "parse_headers___parse_headers_2.0.4.tgz";
+        url  = "https://registry.yarnpkg.com/parse-headers/-/parse-headers-2.0.4.tgz";
+        sha1 = "9eaf2d02bed2d1eff494331ce3df36d7924760bf";
       };
     }
     {
@@ -4202,11 +4178,11 @@
       };
     }
     {
-      name = "plist___plist_3.0.2.tgz";
+      name = "plist___plist_3.0.3.tgz";
       path = fetchurl {
-        name = "plist___plist_3.0.2.tgz";
-        url  = "https://registry.yarnpkg.com/plist/-/plist-3.0.2.tgz";
-        sha1 = "74bbf011124b90421c22d15779cee60060ba95bc";
+        name = "plist___plist_3.0.3.tgz";
+        url  = "https://registry.yarnpkg.com/plist/-/plist-3.0.3.tgz";
+        sha1 = "007df34c7be0e2c3dcfcf460d623e6485457857d";
       };
     }
     {
@@ -4370,11 +4346,11 @@
       };
     }
     {
-      name = "read_package_json_fast___read_package_json_fast_2.0.2.tgz";
+      name = "read_package_json_fast___read_package_json_fast_2.0.3.tgz";
       path = fetchurl {
-        name = "read_package_json_fast___read_package_json_fast_2.0.2.tgz";
-        url  = "https://registry.yarnpkg.com/read-package-json-fast/-/read-package-json-fast-2.0.2.tgz";
-        sha1 = "2dcb24d9e8dd50fb322042c8c35a954e6cc7ac9e";
+        name = "read_package_json_fast___read_package_json_fast_2.0.3.tgz";
+        url  = "https://registry.yarnpkg.com/read-package-json-fast/-/read-package-json-fast-2.0.3.tgz";
+        sha1 = "323ca529630da82cb34b36cc0b996693c98c2b83";
       };
     }
     {
@@ -4410,11 +4386,11 @@
       };
     }
     {
-      name = "regenerator_runtime___regenerator_runtime_0.13.7.tgz";
+      name = "regenerator_runtime___regenerator_runtime_0.13.9.tgz";
       path = fetchurl {
-        name = "regenerator_runtime___regenerator_runtime_0.13.7.tgz";
-        url  = "https://registry.yarnpkg.com/regenerator-runtime/-/regenerator-runtime-0.13.7.tgz";
-        sha1 = "cac2dacc8a1ea675feaabaeb8ae833898ae46f55";
+        name = "regenerator_runtime___regenerator_runtime_0.13.9.tgz";
+        url  = "https://registry.yarnpkg.com/regenerator-runtime/-/regenerator-runtime-0.13.9.tgz";
+        sha1 = "8925742a98ffd90814988d7566ad30ca3b263b52";
       };
     }
     {
@@ -4682,19 +4658,19 @@
       };
     }
     {
-      name = "smart_buffer___smart_buffer_4.1.0.tgz";
+      name = "smart_buffer___smart_buffer_4.2.0.tgz";
       path = fetchurl {
-        name = "smart_buffer___smart_buffer_4.1.0.tgz";
-        url  = "https://registry.yarnpkg.com/smart-buffer/-/smart-buffer-4.1.0.tgz";
-        sha1 = "91605c25d91652f4661ea69ccf45f1b331ca21ba";
+        name = "smart_buffer___smart_buffer_4.2.0.tgz";
+        url  = "https://registry.yarnpkg.com/smart-buffer/-/smart-buffer-4.2.0.tgz";
+        sha1 = "6e1d71fa4f18c05f7d0ff216dd16a481d0e8d9ae";
       };
     }
     {
-      name = "socks_proxy_agent___socks_proxy_agent_5.0.1.tgz";
+      name = "socks_proxy_agent___socks_proxy_agent_6.0.0.tgz";
       path = fetchurl {
-        name = "socks_proxy_agent___socks_proxy_agent_5.0.1.tgz";
-        url  = "https://registry.yarnpkg.com/socks-proxy-agent/-/socks-proxy-agent-5.0.1.tgz";
-        sha1 = "032fb583048a29ebffec2e6a73fca0761f48177e";
+        name = "socks_proxy_agent___socks_proxy_agent_6.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/socks-proxy-agent/-/socks-proxy-agent-6.0.0.tgz";
+        sha1 = "9f8749cdc05976505fa9f9a958b1818d0e60573b";
       };
     }
     {
@@ -4906,19 +4882,19 @@
       };
     }
     {
-      name = "tar___tar_4.4.13.tgz";
+      name = "tar___tar_4.4.19.tgz";
       path = fetchurl {
-        name = "tar___tar_4.4.13.tgz";
-        url  = "https://registry.yarnpkg.com/tar/-/tar-4.4.13.tgz";
-        sha1 = "43b364bc52888d555298637b10d60790254ab525";
+        name = "tar___tar_4.4.19.tgz";
+        url  = "https://registry.yarnpkg.com/tar/-/tar-4.4.19.tgz";
+        sha1 = "2e4d7263df26f2b914dee10c825ab132123742f3";
       };
     }
     {
-      name = "tar___tar_6.1.2.tgz";
+      name = "tar___tar_6.1.10.tgz";
       path = fetchurl {
-        name = "tar___tar_6.1.2.tgz";
-        url  = "https://registry.yarnpkg.com/tar/-/tar-6.1.2.tgz";
-        sha1 = "1f045a90a6eb23557a603595f41a16c57d47adc6";
+        name = "tar___tar_6.1.10.tgz";
+        url  = "https://registry.yarnpkg.com/tar/-/tar-6.1.10.tgz";
+        sha1 = "8a320a74475fba54398fa136cd9883aa8ad11175";
       };
     }
     {
@@ -5042,11 +5018,11 @@
       };
     }
     {
-      name = "tslib___tslib_2.3.0.tgz";
+      name = "tslib___tslib_2.3.1.tgz";
       path = fetchurl {
-        name = "tslib___tslib_2.3.0.tgz";
-        url  = "https://registry.yarnpkg.com/tslib/-/tslib-2.3.0.tgz";
-        sha1 = "803b8cdab3e12ba581a4ca41c8839bbb0dacb09e";
+        name = "tslib___tslib_2.3.1.tgz";
+        url  = "https://registry.yarnpkg.com/tslib/-/tslib-2.3.1.tgz";
+        sha1 = "e8a335add5ceae51aa261d32a490158ef042ef01";
       };
     }
     {
@@ -5434,11 +5410,11 @@
       };
     }
     {
-      name = "xmldom___xmldom_0.5.0.tgz";
+      name = "xmldom___xmldom_0.6.0.tgz";
       path = fetchurl {
-        name = "xmldom___xmldom_0.5.0.tgz";
-        url  = "https://registry.yarnpkg.com/xmldom/-/xmldom-0.5.0.tgz";
-        sha1 = "193cb96b84aa3486127ea6272c4596354cb4962e";
+        name = "xmldom___xmldom_0.6.0.tgz";
+        url  = "https://registry.yarnpkg.com/xmldom/-/xmldom-0.6.0.tgz";
+        sha1 = "43a96ecb8beece991cef382c08397d82d4d0c46f";
       };
     }
     {
@@ -5490,11 +5466,11 @@
       };
     }
     {
-      name = "yargs___yargs_17.0.1.tgz";
+      name = "yargs___yargs_17.1.1.tgz";
       path = fetchurl {
-        name = "yargs___yargs_17.0.1.tgz";
-        url  = "https://registry.yarnpkg.com/yargs/-/yargs-17.0.1.tgz";
-        sha1 = "6a1ced4ed5ee0b388010ba9fd67af83b9362e0bb";
+        name = "yargs___yargs_17.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/yargs/-/yargs-17.1.1.tgz";
+        sha1 = "c2a8091564bdb196f7c0a67c1d12e5b85b8067ba";
       };
     }
     {
diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
index d24972f1af3f..2c96c2f073fa 100644
--- a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
+++ b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
@@ -1,6 +1,17 @@
-{ lib, fetchFromGitHub
-, makeWrapper, makeDesktopItem, mkYarnPackage
-, electron, element-web, fetchpatch
+{ lib
+, stdenv
+, fetchFromGitHub
+, makeWrapper
+, makeDesktopItem
+, mkYarnPackage
+, electron
+, element-web
+, callPackage
+, Security
+, AppKit
+, CoreServices
+
+, useWayland ? false
 }:
 # Notes for maintainers:
 # * versions of `element-web` and `element-desktop` should be kept in sync.
@@ -8,24 +19,17 @@
 
 let
   executableName = "element-desktop";
-  version = "1.8.4";
+  version = "1.8.5";
   src = fetchFromGitHub {
     owner = "vector-im";
     repo = "element-desktop";
     rev = "v${version}";
-    sha256 = "sha256-MmrO9Ref/qpW7ssjw8IAb7dYZHMRBfdfH2whsZJq/14=";
+    sha256 = "sha256-i9PWGEcf+EOn6j++GuYt6xmwYycmW5hE5xhpRMOFBGM=";
   };
 in mkYarnPackage rec {
   name = "element-desktop-${version}";
   inherit version src;
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/vector-im/element-desktop/commit/96e5389779f60c91b8fe80d7bd9af413d72ec61f.patch";
-      sha256 = "sha256-82I5BDNDWIfp+m2HpzTA5+39hMv2bTbmJlXfM4YUjDY=";
-    })
-  ];
-
   packageJSON = ./element-desktop-package.json;
   yarnNix = ./element-desktop-yarndeps.nix;
 
diff --git a/pkgs/applications/networking/instant-messengers/element/element-web.nix b/pkgs/applications/networking/instant-messengers/element/element-web.nix
index a46bc6ea5c59..05c5e732ced5 100644
--- a/pkgs/applications/networking/instant-messengers/element/element-web.nix
+++ b/pkgs/applications/networking/instant-messengers/element/element-web.nix
@@ -12,11 +12,11 @@ let
 
 in stdenv.mkDerivation rec {
   pname = "element-web";
-  version = "1.8.4";
+  version = "1.8.5";
 
   src = fetchurl {
     url = "https://github.com/vector-im/element-web/releases/download/v${version}/element-v${version}.tar.gz";
-    sha256 = "sha256-V4ekSs6FmSCpUFlAipTyrde4z+ErQCb9zzktbX8YtC8=";
+    sha256 = "sha256-E3H6iXBRi4mnhu0mu96ly9f8AYOiMFf9zTcpjDmfHy4=";
   };
 
   installPhase = ''
