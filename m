From: "thomasjm" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodehun: init at 3.0.2
Date: Wed, 03 May 2023 02:59:00 +0000
Message-ID: <229578.patch.045137b68d18@nixpkgs.nixlore.dev>
In-Reply-To: <229578@nixpkgs.nixlore.dev>
References: <229578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229578/commits/045137b68d18fbd265fc814df5b158e5097ea0e0
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.json          |   1 +
 .../node-packages/node-packages.nix           | 620 +++++++++---------
 pkgs/development/node-packages/overrides.nix  |  17 +
 3 files changed, 342 insertions(+), 296 deletions(-)

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 9e32ac90f17c..27929eb85647 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -238,6 +238,7 @@
 , "node-pre-gyp"
 , "node-red"
 , "node2nix"
+, "nodehun"
 , "nodemon"
 , "np"
 , "npm"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index 39d31e505fc4..759bf1d06980 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -1660,15 +1660,6 @@ let
         sha512 = "YNGD/W/tw/5wDWlXOfmrVILaxVsorVLxYU2ovmL1PDvxkdudbQRyGk/76l4emqgDAl/kPQeqyivxjOU6w1YfvQ==";
       };
     };
-    "@azure/msal-common-12.1.0" = {
-      name = "_at_azure_slash_msal-common";
-      packageName = "@azure/msal-common";
-      version = "12.1.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@azure/msal-common/-/msal-common-12.1.0.tgz";
-        sha512 = "9RUiv0evSHvYtvF7r9ksShw9FgCeT6Rf6JB/SOMbMzI0VySZDUBSE+0b9e7DgL2Ph8wSARIh3m8c5pCK9TRY3w==";
-      };
-    };
     "@azure/msal-common-13.0.0" = {
       name = "_at_azure_slash_msal-common";
       packageName = "@azure/msal-common";
@@ -1687,13 +1678,13 @@ let
         sha512 = "XqfbglUTVLdkHQ8F9UQJtKseRr3sSnr9ysboxtoswvaMVaEfvyLtMoHv9XdKUfOc0qKGzNgRFd9yRjIWVepl6Q==";
       };
     };
-    "@azure/msal-node-1.17.1" = {
+    "@azure/msal-node-1.17.2" = {
       name = "_at_azure_slash_msal-node";
       packageName = "@azure/msal-node";
-      version = "1.17.1";
+      version = "1.17.2";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@azure/msal-node/-/msal-node-1.17.1.tgz";
-        sha512 = "1lC80yV+Y/gHqkYJ21Qy1Ej/cI/Kt1JcdY0xiM7/+mcEuBAkArR9B1YMY538PMZ5GfyVlYkCHYh/N0CBD5FJlQ==";
+        url = "https://registry.npmjs.org/@azure/msal-node/-/msal-node-1.17.2.tgz";
+        sha512 = "l8edYnA2LQj4ue3pjxVz1Qy4HuU5xbcoebfe2bGTRvBL9Q6n2Df47aGftkLIyimD1HxHuA4ZZOe23a/HshoYXw==";
       };
     };
     "@azure/storage-blob-12.11.0" = {
@@ -1768,13 +1759,13 @@ let
         sha512 = "nrvxS5u6QUN5gLl1GEakIcmOeoUHT1/gQtdMRq18WFURJ5osn4ppJLVSseMQo4zVWKJfBTF4muIYijXUnKlRLQ==";
       };
     };
-    "@babel/core-7.21.5" = {
+    "@babel/core-7.21.8" = {
       name = "_at_babel_slash_core";
       packageName = "@babel/core";
-      version = "7.21.5";
+      version = "7.21.8";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@babel/core/-/core-7.21.5.tgz";
-        sha512 = "9M398B/QH5DlfCOTKDZT1ozXr0x8uBEeFd+dJraGUZGiaNpGCDVGCc14hZexsMblw3XxltJ+6kSvogp9J+5a9g==";
+        url = "https://registry.npmjs.org/@babel/core/-/core-7.21.8.tgz";
+        sha512 = "YeM22Sondbo523Sz0+CirSPnbj9bG3P0CdHcBZdqUuaeOaYEFbOLoGU7lebvGP6P5J/WE9wOn7u7C4J9HvS1xQ==";
       };
     };
     "@babel/generator-7.18.2" = {
@@ -1822,22 +1813,22 @@ let
         sha512 = "1RkbFGUKex4lvsB9yhIfWltJM5cZKUftB2eNajaDv3dCMEp49iBG0K14uH8NnX9IPux2+mK7JGEOB0jn48/J6w==";
       };
     };
-    "@babel/helper-create-class-features-plugin-7.21.5" = {
+    "@babel/helper-create-class-features-plugin-7.21.8" = {
       name = "_at_babel_slash_helper-create-class-features-plugin";
       packageName = "@babel/helper-create-class-features-plugin";
-      version = "7.21.5";
+      version = "7.21.8";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@babel/helper-create-class-features-plugin/-/helper-create-class-features-plugin-7.21.5.tgz";
-        sha512 = "yNSEck9SuDvPTEUYm4BSXl6ZVC7yO5ZLEMAhG3v3zi7RDxyL/nQDemWWZmw4L0stPWwhpnznRRyJHPRcbXR2jw==";
+        url = "https://registry.npmjs.org/@babel/helper-create-class-features-plugin/-/helper-create-class-features-plugin-7.21.8.tgz";
+        sha512 = "+THiN8MqiH2AczyuZrnrKL6cAxFRRQDKW9h1YkBvbgKmAm6mwiacig1qT73DHIWMGo40GRnsEfN3LA+E6NtmSw==";
       };
     };
-    "@babel/helper-create-regexp-features-plugin-7.21.5" = {
+    "@babel/helper-create-regexp-features-plugin-7.21.8" = {
       name = "_at_babel_slash_helper-create-regexp-features-plugin";
       packageName = "@babel/helper-create-regexp-features-plugin";
-      version = "7.21.5";
+      version = "7.21.8";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@babel/helper-create-regexp-features-plugin/-/helper-create-regexp-features-plugin-7.21.5.tgz";
-        sha512 = "1+DPMcln46eNAta/rPIqQYXYRGvQ/LRy6bRKnSt9Dzt/yLjNUbbsh+6yzD6fUHmtzc9kWvVnAhtcMSMyziHmUA==";
+        url = "https://registry.npmjs.org/@babel/helper-create-regexp-features-plugin/-/helper-create-regexp-features-plugin-7.21.8.tgz";
+        sha512 = "zGuSdedkFtsFHGbexAvNuipg1hbtitDLo2XE8/uf6Y9sOQV1xsYX/2pNbtedp/X0eU1pIt+kGvaqHCowkRbS5g==";
       };
     };
     "@babel/helper-define-polyfill-provider-0.3.3" = {
@@ -2047,13 +2038,13 @@ let
         sha512 = "FDge0dFazETFcxGw/EXzOkN8uJp0PC7Qbm+Pe9T+av2zlBpOgunFHkQPPn+eRuClU73JF+98D531UgayY89tow==";
       };
     };
-    "@babel/parser-7.21.5" = {
+    "@babel/parser-7.21.8" = {
       name = "_at_babel_slash_parser";
       packageName = "@babel/parser";
-      version = "7.21.5";
+      version = "7.21.8";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@babel/parser/-/parser-7.21.5.tgz";
-        sha512 = "J+IxH2IsxV4HbnTrSWgMAQj0UEo61hDA4Ny8h8PCX0MLXiibqHbqIOVneqdocemSBc22VpBKxt4J6FQzy9HarQ==";
+        url = "https://registry.npmjs.org/@babel/parser/-/parser-7.21.8.tgz";
+        sha512 = "6zavDGdzG3gUqAdWvlLFfk+36RilI+Pwyuuh7HItyeScCWP3k6i8vKclAQ0bM/0y/Kz/xiwvxhMv9MgTJP5gmA==";
       };
     };
     "@babel/plugin-bugfix-safari-id-destructuring-collision-in-function-expression-7.18.6" = {
@@ -5953,22 +5944,22 @@ let
         sha512 = "nZesHyw/Y96IIEwaxl0GH3bLonOVwTXfMRvs1XuSlP5Ap7W1RnPvXn15iMHoU/ktCSiV9U/Fgihq+o/5vh8ngA==";
       };
     };
-    "@fluentui/font-icons-mdl2-8.5.15" = {
+    "@fluentui/font-icons-mdl2-8.5.16" = {
       name = "_at_fluentui_slash_font-icons-mdl2";
       packageName = "@fluentui/font-icons-mdl2";
-      version = "8.5.15";
+      version = "8.5.16";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@fluentui/font-icons-mdl2/-/font-icons-mdl2-8.5.15.tgz";
-        sha512 = "uCKzQCe7LQsJ9CvHTPIJA08eaAn9KyJRDw/738MNb6gCDaIqL3/XUGAvE2MCaH2XX6WEorRbkE2Oj0oxVnuFRg==";
+        url = "https://registry.npmjs.org/@fluentui/font-icons-mdl2/-/font-icons-mdl2-8.5.16.tgz";
+        sha512 = "+QZq101tPyfB46L3YETeFER1xAkeRF770nO3uQJJOxdFn5b7pePCXIt+E6EoGovLZdICLeSZvORJG/VAvSXFsw==";
       };
     };
-    "@fluentui/foundation-legacy-8.2.35" = {
+    "@fluentui/foundation-legacy-8.2.36" = {
       name = "_at_fluentui_slash_foundation-legacy";
       packageName = "@fluentui/foundation-legacy";
-      version = "8.2.35";
+      version = "8.2.36";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@fluentui/foundation-legacy/-/foundation-legacy-8.2.35.tgz";
-        sha512 = "ZvPfmSi2rEqXBWpEpekUskdgdEz7dbu9Mdd0rPx4VXzrZZDK+Fq+8mGGIgyULm2bwGGoLG6I8gJu4M28wf5DtQ==";
+        url = "https://registry.npmjs.org/@fluentui/foundation-legacy/-/foundation-legacy-8.2.36.tgz";
+        sha512 = "k55i37OugfBK2uZ7AUYgpfwXi9K40nKTYbxpV/JUHgSadPNKj8FASIHt2Gf3tvtwmBwzs5Foce0yxfP+dxwmqQ==";
       };
     };
     "@fluentui/keyboard-key-0.4.8" = {
@@ -5989,31 +5980,31 @@ let
         sha512 = "xZf4AeOPIIsz1j+BcZKDv955H4HgIf9HTOgmGFEHrF/NP4/beKM6+hvqYeKpqNaOdcr/0qc5UCf6Lz2exiuoOQ==";
       };
     };
-    "@fluentui/react-8.109.0" = {
+    "@fluentui/react-8.109.1" = {
       name = "_at_fluentui_slash_react";
       packageName = "@fluentui/react";
-      version = "8.109.0";
+      version = "8.109.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@fluentui/react/-/react-8.109.0.tgz";
-        sha512 = "V7RTMWbcxjj7i+KUCrDaLoHme3sluP7tU46rktBhEQbJNv/TahTQwwup13jbExc0oGFXJaBePrY/TxZm7He5vA==";
+        url = "https://registry.npmjs.org/@fluentui/react/-/react-8.109.1.tgz";
+        sha512 = "OdCmXwbNiSZHxEZkhtyzto7gkgFQupEbdCf1e5jbrtVsVuB1BUSTUEjZuD/6dpYVKfypfbkphPzqnTbwYki/Lw==";
       };
     };
-    "@fluentui/react-focus-8.8.21" = {
+    "@fluentui/react-focus-8.8.22" = {
       name = "_at_fluentui_slash_react-focus";
       packageName = "@fluentui/react-focus";
-      version = "8.8.21";
+      version = "8.8.22";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@fluentui/react-focus/-/react-focus-8.8.21.tgz";
-        sha512 = "VNRcusmhRGfI20oMXCyJkOvV4pmLImBL6WIKl9AbGa9r93Y0w/31SnmKJ9cc9lbT69wsZvb1T1FSDoWBu4D2PA==";
+        url = "https://registry.npmjs.org/@fluentui/react-focus/-/react-focus-8.8.22.tgz";
+        sha512 = "LFTVqEZD24B0PSpZiyabcF6JCwwz9li+c9tK4PefwP6T4Lac5IFaTJK6d392FTKI8rmCkriqpQIktDgXx4mClQ==";
       };
     };
-    "@fluentui/react-hooks-8.6.22" = {
+    "@fluentui/react-hooks-8.6.23" = {
       name = "_at_fluentui_slash_react-hooks";
       packageName = "@fluentui/react-hooks";
-      version = "8.6.22";
+      version = "8.6.23";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@fluentui/react-hooks/-/react-hooks-8.6.22.tgz";
-        sha512 = "HOKSpXMYSrsDIzhW73ByJfSJeJMhIIRrzzSFp9E5LFq4V9MibiRwhd9lF3a8mX70UEjeODTyj9/T2a6K0bFE/A==";
+        url = "https://registry.npmjs.org/@fluentui/react-hooks/-/react-hooks-8.6.23.tgz";
+        sha512 = "sgox6O660v+xTVVOX7hUS5t5RH/Jrhtovu+01z+pQUbY3NUjfiRhqlAbdzKmiuku6TxRnygFlcZzxe1iXg5egA==";
       };
     };
     "@fluentui/react-portal-compat-context-9.0.5" = {
@@ -6025,13 +6016,13 @@ let
         sha512 = "vgGvv74jPi/salcxv37TCm06lOFn44CfNLX5wZw5HQIe9LYGUw/J7vkaniwNIzmQZsn62Y+fVxDS6Sq5S823tA==";
       };
     };
-    "@fluentui/react-window-provider-2.2.11" = {
+    "@fluentui/react-window-provider-2.2.12" = {
       name = "_at_fluentui_slash_react-window-provider";
       packageName = "@fluentui/react-window-provider";
-      version = "2.2.11";
+      version = "2.2.12";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@fluentui/react-window-provider/-/react-window-provider-2.2.11.tgz";
-        sha512 = "oLpx5JwdMAeXKsKwFMQukAl2pkFo9M7HzPvBYm9EF+X6HwWpoxMWH98gK6gWrR/v7/jpxmmyGaFfxyB7gY+P8A==";
+        url = "https://registry.npmjs.org/@fluentui/react-window-provider/-/react-window-provider-2.2.12.tgz";
+        sha512 = "6JFrx0hOpbnKxX0Dbx3DD2Rse/q0hjX5j0NbAtaqtWJU1I5kEy8rTE7Ccox7UPFUeZNRvucRqLfRHuaQnQNuSA==";
       };
     };
     "@fluentui/set-version-8.2.8" = {
@@ -6043,31 +6034,31 @@ let
         sha512 = "9CUot4S2n7aCNp0Xmzt3759nqOtVOOQaay6CQwkFbJuaL8LvzleePcJ2lww47U++ersxUAbJXjsrHRDLB41/0A==";
       };
     };
-    "@fluentui/style-utilities-8.9.8" = {
+    "@fluentui/style-utilities-8.9.9" = {
       name = "_at_fluentui_slash_style-utilities";
       packageName = "@fluentui/style-utilities";
-      version = "8.9.8";
+      version = "8.9.9";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@fluentui/style-utilities/-/style-utilities-8.9.8.tgz";
-        sha512 = "1lKY/yW3T4VFEFtNaey37fwqiwPCs0wqTjSV4QZtReFuLS0Frq5qEJ+wY60hru5HYXq+o9u6GXdbRLQ18Nq4WA==";
+        url = "https://registry.npmjs.org/@fluentui/style-utilities/-/style-utilities-8.9.9.tgz";
+        sha512 = "CaSR9ffCK0OMmOKCFn8F8MokhL93O2v2sT9aIXp6DvozuYVXSaygRzZL9U7YtGFkbB+wRG5hhmdI+qcmYtobbw==";
       };
     };
-    "@fluentui/theme-2.6.27" = {
+    "@fluentui/theme-2.6.28" = {
       name = "_at_fluentui_slash_theme";
       packageName = "@fluentui/theme";
-      version = "2.6.27";
+      version = "2.6.28";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@fluentui/theme/-/theme-2.6.27.tgz";
-        sha512 = "L6J+vWrZSTObniT67MzFY6O5s680zb3DiWfxwS8dfxQAapsZRtRgkusC9miPYBEUmhqVLtwAMkWE7Y7MlojqbQ==";
+        url = "https://registry.npmjs.org/@fluentui/theme/-/theme-2.6.28.tgz";
+        sha512 = "otolq+aoLiKzl9LvOc3Kv1lUaKRf35Pu79eDxRf0lyBg7XA+Z5cJGqQyr+2rEIitENeq0HPdErJTz1BszQpy1w==";
       };
     };
-    "@fluentui/utilities-8.13.11" = {
+    "@fluentui/utilities-8.13.12" = {
       name = "_at_fluentui_slash_utilities";
       packageName = "@fluentui/utilities";
-      version = "8.13.11";
+      version = "8.13.12";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@fluentui/utilities/-/utilities-8.13.11.tgz";
-        sha512 = "EQGRGCgbuSm44gM0wYuJvGsZLZXnp3lCTsrBNs0pCJu0cI6GsH5B5hR31twoRqGyKZGeIPQr5dH0maxGwxscog==";
+        url = "https://registry.npmjs.org/@fluentui/utilities/-/utilities-8.13.12.tgz";
+        sha512 = "ll8l9p1SO9MIvlxsKyCViKMCIGJlxis7pMUmVEIYJImC1A8AHitO9Dfx8iL6zktFeU8Fp/pplcAPmrwtPblNOw==";
       };
     };
     "@forge/api-2.15.2" = {
@@ -11668,22 +11659,22 @@ let
         sha512 = "HIPGwxUOtmJWTsXamJ9P3IYmvpI548c6moY+n4672a6HHo6xK2sShrQVtlJUkosMqvki30LDceydsTtHruVX3w==";
       };
     };
-    "@shopify/cli-kit-3.45.1" = {
+    "@shopify/cli-kit-3.45.2" = {
       name = "_at_shopify_slash_cli-kit";
       packageName = "@shopify/cli-kit";
-      version = "3.45.1";
+      version = "3.45.2";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@shopify/cli-kit/-/cli-kit-3.45.1.tgz";
-        sha512 = "ggnO6VAMSMy5aGeZVIaoH9qbOlC1gwwBlAlFB6twGaKsccGlyk9SII89VHhK5/jbDEtAOmj6A2QwPR+DLBRttA==";
+        url = "https://registry.npmjs.org/@shopify/cli-kit/-/cli-kit-3.45.2.tgz";
+        sha512 = "iTMK96RRBtnTljWF32Z4LmZBLWe1IzS/VvF9nsqLbDtOJh/JeNhwRN+vDpaOKyDmz2SZj6rGn0STBPF/LSVu4g==";
       };
     };
-    "@shopify/plugin-did-you-mean-3.45.1" = {
+    "@shopify/plugin-did-you-mean-3.45.2" = {
       name = "_at_shopify_slash_plugin-did-you-mean";
       packageName = "@shopify/plugin-did-you-mean";
-      version = "3.45.1";
+      version = "3.45.2";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@shopify/plugin-did-you-mean/-/plugin-did-you-mean-3.45.1.tgz";
-        sha512 = "GXq4QmfZSx4H7Yn/6A81sPFR+GX4HZi5+H5au0sGgnWGDeMVFbvoDprjEGUB2AwI8I25sfyfAvs5aTp4apNGLQ==";
+        url = "https://registry.npmjs.org/@shopify/plugin-did-you-mean/-/plugin-did-you-mean-3.45.2.tgz";
+        sha512 = "sVN0S551/Ecf5SE3/27oR4iOq4zhBSUP47K0vPY99rIa0WeUYua4zEXdNaXKj29pvf+n651r1vIq5u+eKIIE+Q==";
       };
     };
     "@sideway/address-4.1.4" = {
@@ -19651,13 +19642,13 @@ let
         sha512 = "qRrXLgK4FpkdxeagjrHuhtEEvYrvRbddTBg1I7KBuMCIhXHzSS3nEUmdZjdyMuQJEvt0BCJjwVkNh8e/5TauDQ==";
       };
     };
-    "aws-sdk-2.1369.0" = {
+    "aws-sdk-2.1370.0" = {
       name = "aws-sdk";
       packageName = "aws-sdk";
-      version = "2.1369.0";
+      version = "2.1370.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/aws-sdk/-/aws-sdk-2.1369.0.tgz";
-        sha512 = "DdCQjlhQDi9w8J4moqECrrp9ARWCay0UI38adPSS0GG43gh3bl3OoMlgKJ8aZxi4jUvzE48K9yhFHz4y/mazZw==";
+        url = "https://registry.npmjs.org/aws-sdk/-/aws-sdk-2.1370.0.tgz";
+        sha512 = "sfQ1qzYOARCC2NtiY05v/18uM7O9FFQO5j4giWITjO45QgbIKjr4aIFxBxJTPoElYpYHARbjvRp5QzqwcsUGcA==";
       };
     };
     "aws-sign2-0.6.0" = {
@@ -22865,13 +22856,13 @@ let
         sha512 = "/+Emcj9DAXxX4cwlLmRI9c166RuL3w30zp4R7Joiv2cQTtTtA+jeuCAjH3ZlGnYS3tKENSrKhAzVVP9GVyzeYQ==";
       };
     };
-    "cacache-17.0.7" = {
+    "cacache-17.1.0" = {
       name = "cacache";
       packageName = "cacache";
-      version = "17.0.7";
+      version = "17.1.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/cacache/-/cacache-17.0.7.tgz";
-        sha512 = "2GdqQs7hl20V50cB+JEuGeR6YtcNsf1Y9+SP8YXjmGlZz4hM5Ds9s6mKo7e27r6sfF/6MhN4DKRrGldidJJWow==";
+        url = "https://registry.npmjs.org/cacache/-/cacache-17.1.0.tgz";
+        sha512 = "hXpFU+Z3AfVmNuiLve1qxWHMq0RSIt5gjCKAHi/M6DktwFwDdAXAtunl1i4WSKaaVcU9IsRvXFg42jTHigcC6Q==";
       };
     };
     "cache-base-1.0.1" = {
@@ -26330,13 +26321,13 @@ let
         sha512 = "xFxOwqIzR/e1k1gLiWEophSCMqXcwVHIH7akf7b/vxcUeGunlj3hvZaaqxwHsTgn+IndtkQJgSztIDWeumWJDQ==";
       };
     };
-    "constructs-10.2.13" = {
+    "constructs-10.2.14" = {
       name = "constructs";
       packageName = "constructs";
-      version = "10.2.13";
+      version = "10.2.14";
       src = fetchurl {
-        url = "https://registry.npmjs.org/constructs/-/constructs-10.2.13.tgz";
-        sha512 = "bohdPGeid/loR/1HNtn+bTQMvTgBRbFNRkykNB2nfxivo7nYYUIu/4BocAPe58In9kYOeJh4X6XrIvMAjwVSzg==";
+        url = "https://registry.npmjs.org/constructs/-/constructs-10.2.14.tgz";
+        sha512 = "DSaLWW4RlTiCVfwg15PENlxAsRCMnOywkxFJ7tS40H2ttJUc/0/K40xzMvQ+mU79mkp4gdeMP1lppcHhLRgHLQ==";
       };
     };
     "consume-http-header-1.0.0" = {
@@ -31785,13 +31776,13 @@ let
         sha512 = "r1NDtlajsq7gf2EXgjRfblCVPquvD2yeg+6XGErOKblvxOpDi0iulZLVhgYDP4AEF1P5/HgbX/vwjlkEv7PEIQ==";
       };
     };
-    "electron-to-chromium-1.4.379" = {
+    "electron-to-chromium-1.4.380" = {
       name = "electron-to-chromium";
       packageName = "electron-to-chromium";
-      version = "1.4.379";
+      version = "1.4.380";
       src = fetchurl {
-        url = "https://registry.npmjs.org/electron-to-chromium/-/electron-to-chromium-1.4.379.tgz";
-        sha512 = "eRMq6Cf4PhjB14R9U6QcXM/VRQ54Gc3OL9LKnFugUIh2AXm3KJlOizlSfVIgjH76bII4zHGK4t0PVTE5qq8dZg==";
+        url = "https://registry.npmjs.org/electron-to-chromium/-/electron-to-chromium-1.4.380.tgz";
+        sha512 = "XKGdI4pWM78eLH2cbXJHiBnWUwFSzZM7XujsB6stDiGu9AeSqziedP6amNLpJzE3i0rLTcfAwdCTs5ecP5yeSg==";
       };
     };
     "electrum-client-git+https://github.com/janoside/electrum-client" = {
@@ -45199,13 +45190,13 @@ let
         sha512 = "R2SE/AQrE4IhlyRbBp7ASIjFO+Wlpfra2Q7GMZkOjQb890MLtKyINPawJ7fr+Z7CPgHoXj2J3BNyebBIbVn8PQ==";
       };
     };
-    "jackspeak-2.1.5" = {
+    "jackspeak-2.2.0" = {
       name = "jackspeak";
       packageName = "jackspeak";
-      version = "2.1.5";
+      version = "2.2.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/jackspeak/-/jackspeak-2.1.5.tgz";
-        sha512 = "NeK3mbF9vwNS3SjhzlEfO6WREJqoKtCwLoUPoUVtGJrpecxN3ZxlDuF22MzNSbOk/AA/VFWi+nFMV89xkXh2og==";
+        url = "https://registry.npmjs.org/jackspeak/-/jackspeak-2.2.0.tgz";
+        sha512 = "r5XBrqIJfwRIjRt/Xr5fv9Wh09qyhHfKnYddDlpM+ibRR20qrYActpCAgU6U+d53EOEjzkvxPMVHSlgR7leXrQ==";
       };
     };
     "jade-0.26.3" = {
@@ -46199,13 +46190,13 @@ let
         sha512 = "cJGoILr4jNnOIDtNY3LLldsZujmtEILOzwX7yHFu+sVcqlpyeT8VYd34hQwIh3D9HA9DqJh30thTqoQbRMdN+A==";
       };
     };
-    "jsii-srcmak-0.1.901" = {
+    "jsii-srcmak-0.1.902" = {
       name = "jsii-srcmak";
       packageName = "jsii-srcmak";
-      version = "0.1.901";
+      version = "0.1.902";
       src = fetchurl {
-        url = "https://registry.npmjs.org/jsii-srcmak/-/jsii-srcmak-0.1.901.tgz";
-        sha512 = "zj/w56AFo2E7PwivpcG+xaccgZXDAO+C48xQu/Wc9/3K6GU4VAeSc5X0LHXBhR2GTQXuyuu3a0k9WZzyklbNLQ==";
+        url = "https://registry.npmjs.org/jsii-srcmak/-/jsii-srcmak-0.1.902.tgz";
+        sha512 = "rNAgk5X2hQgy8FyVQylDf5De/AfRGjWWOSTd80auFkx/gXPp6Bw83Giy3NSIscU4mg/c1SDLbDWN8NLvhV6d1A==";
       };
     };
     "json-bigint-1.0.0" = {
@@ -54363,13 +54354,13 @@ let
         sha512 = "VoY2AaoowHZLLKyEb5FRzuhdSzXn5quGjcMKJOJHJPxp9baYZx5t6jiHUhp5aNRlqqlt+5GXQGovMLNKsrm1hg==";
       };
     };
-    "msgpackr-1.9.0" = {
+    "msgpackr-1.9.1" = {
       name = "msgpackr";
       packageName = "msgpackr";
-      version = "1.9.0";
+      version = "1.9.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/msgpackr/-/msgpackr-1.9.0.tgz";
-        sha512 = "iiFP5UVxvdYFnxuFD3GrQ4eXr8LYRs6TsNQcps39+yLwMqg1ObJ+WUhgYkyfkts/uH1qSjrRNIttJ3lS56HrZQ==";
+        url = "https://registry.npmjs.org/msgpackr/-/msgpackr-1.9.1.tgz";
+        sha512 = "jJdrNH8tzfCtT0rjPFryBXjRDQE7rqfLkah4/8B4gYa7NNZYFBcGxqWBtfQpGC+oYyBwlkj3fARk4aooKNPHxg==";
       };
     };
     "msgpackr-extract-3.0.2" = {
@@ -55723,6 +55714,15 @@ let
         sha512 = "eh0GgfEkpnoWDq+VY8OyvYhFEzBk6jIYbRKdIlyTiAXIVJ8PyBaKb0rp7oDtoddbdoHWhq8wwr+XZ81F1rpNdA==";
       };
     };
+    "node-addon-api-6.1.0" = {
+      name = "node-addon-api";
+      packageName = "node-addon-api";
+      version = "6.1.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/node-addon-api/-/node-addon-api-6.1.0.tgz";
+        sha512 = "+eawOlIgy680F0kBzPUNFhMZGtJ1YmqM6l4+Crf4IkImjYrO/mqPwRMh352g23uIaQKFItcQ64I7KMaJxHgAVA==";
+      };
+    };
     "node-api-version-0.1.4" = {
       name = "node-api-version";
       packageName = "node-api-version";
@@ -56758,13 +56758,13 @@ let
         sha512 = "awzfKUO7v0FscrSpRoogyNm0sajikhBWpU0QMrW09AMi9n1PoKU6WaIqUzuJSQnpciZZmJ/jMZ2Egfmb/9LiWQ==";
       };
     };
-    "npm-normalize-package-bin-3.0.0" = {
+    "npm-normalize-package-bin-3.0.1" = {
       name = "npm-normalize-package-bin";
       packageName = "npm-normalize-package-bin";
-      version = "3.0.0";
+      version = "3.0.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/npm-normalize-package-bin/-/npm-normalize-package-bin-3.0.0.tgz";
-        sha512 = "g+DPQSkusnk7HYXr75NtzkIP4+N81i3RPsGFidF3DzHd9MT9wWngmqoeg/fnHFz5MNdtG4w03s+QnhewSLTT2Q==";
+        url = "https://registry.npmjs.org/npm-normalize-package-bin/-/npm-normalize-package-bin-3.0.1.tgz";
+        sha512 = "dMxCf+zZ+3zeQZXKxmyuCKlIDPGuv8EF940xbkC4kQVDTtqoh6rJFO+JTKSA6/Rwi0getWmtuy4Itup0AMcaDQ==";
       };
     };
     "npm-package-arg-10.1.0" = {
@@ -75697,6 +75697,15 @@ let
         sha512 = "jdIBIN6LTIe2jqzay/2vtYLlBHa3JF42ot3h1dW8Q0PaAG4v8rm0cvpVePtau5C6OKXGGcgO9q2AMNSWxiLqKw==";
       };
     };
+    "tar-6.1.14" = {
+      name = "tar";
+      packageName = "tar";
+      version = "6.1.14";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/tar/-/tar-6.1.14.tgz";
+        sha512 = "piERznXu0U7/pW7cdSn7hjqySIVTYT6F76icmFk7ptU7dDYlXTm5r9A6K04R2vU3olYgoKeo1Cg3eeu5nhftAw==";
+      };
+    };
     "tar-fs-1.16.3" = {
       name = "tar-fs";
       packageName = "tar-fs";
@@ -82231,13 +82240,13 @@ let
         sha512 = "qh3VhDLeh773wjgNTl7ss0VejY9bMMa0GoDG2fQVyDzRFdiU3L7fw74tWZDHNQXdZqxO3EveQroa9ct39D2nqg==";
       };
     };
-    "vue-eslint-parser-9.1.1" = {
+    "vue-eslint-parser-9.2.0" = {
       name = "vue-eslint-parser";
       packageName = "vue-eslint-parser";
-      version = "9.1.1";
+      version = "9.2.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/vue-eslint-parser/-/vue-eslint-parser-9.1.1.tgz";
-        sha512 = "C2aI/r85Q6tYcz4dpgvrs4wH/MqVrRAVIdpYedrxnATDHHkb+TroeRcDpKWGZCx/OcECMWfz7tVwQ8e+Opy6rA==";
+        url = "https://registry.npmjs.org/vue-eslint-parser/-/vue-eslint-parser-9.2.0.tgz";
+        sha512 = "aFXipsUbKU4TzgP9OU6cXIm2Nnp9ryKJc2mzY0s2xzwfjHg6WDT33LUAQRGR9K0NFncBgUEZ2njdrS3Lj/sOLw==";
       };
     };
     "vue-hot-reload-api-2.3.4" = {
@@ -85512,7 +85521,7 @@ in
       sources."braces-3.0.2"
       sources."buffer-5.7.1"
       sources."builtins-5.0.1"
-      (sources."cacache-17.0.7" // {
+      (sources."cacache-17.1.0" // {
         dependencies = [
           sources."@npmcli/fs-3.1.0"
           sources."brace-expansion-2.0.1"
@@ -85622,7 +85631,7 @@ in
       sources."is-unicode-supported-0.1.0"
       sources."is-wsl-2.2.0"
       sources."isexe-2.0.0"
-      sources."jackspeak-2.1.5"
+      sources."jackspeak-2.2.0"
       sources."json-parse-even-better-errors-3.0.0"
       sources."json-schema-traverse-1.0.0"
       sources."jsonc-parser-3.2.0"
@@ -85694,7 +85703,7 @@ in
       sources."normalize-path-3.0.0"
       sources."npm-bundled-3.0.0"
       sources."npm-install-checks-6.1.1"
-      sources."npm-normalize-package-bin-3.0.0"
+      sources."npm-normalize-package-bin-3.0.1"
       sources."npm-package-arg-10.1.0"
       sources."npm-packlist-7.0.4"
       sources."npm-pick-manifest-8.0.1"
@@ -85785,13 +85794,14 @@ in
       sources."supports-color-7.2.0"
       sources."supports-preserve-symlinks-flag-1.0.0"
       sources."symbol-observable-4.0.0"
-      (sources."tar-6.1.13" // {
+      (sources."tar-6.1.14" // {
         dependencies = [
           (sources."fs-minipass-2.1.0" // {
             dependencies = [
               sources."minipass-3.3.6"
             ];
           })
+          sources."minipass-5.0.0"
         ];
       })
       sources."through-2.3.8"
@@ -86305,7 +86315,7 @@ in
       sources."@ampproject/remapping-2.2.1"
       sources."@babel/code-frame-7.21.4"
       sources."@babel/compat-data-7.21.7"
-      sources."@babel/core-7.21.5"
+      sources."@babel/core-7.21.8"
       sources."@babel/generator-7.21.5"
       sources."@babel/helper-compilation-targets-7.21.5"
       sources."@babel/helper-environment-visitor-7.21.5"
@@ -86325,7 +86335,7 @@ in
           sources."chalk-2.4.2"
         ];
       })
-      sources."@babel/parser-7.21.5"
+      sources."@babel/parser-7.21.8"
       sources."@babel/plugin-proposal-export-namespace-from-7.18.9"
       sources."@babel/plugin-syntax-export-namespace-from-7.8.3"
       sources."@babel/plugin-transform-modules-commonjs-7.21.5"
@@ -86463,7 +86473,7 @@ in
         ];
       })
       sources."ee-first-1.1.1"
-      sources."electron-to-chromium-1.4.379"
+      sources."electron-to-chromium-1.4.380"
       sources."emoji-regex-8.0.0"
       sources."encodeurl-1.0.2"
       (sources."encoding-0.1.13" // {
@@ -86567,7 +86577,7 @@ in
       sources."mimic-response-2.1.0"
       sources."minimatch-3.1.2"
       sources."minimist-1.2.8"
-      sources."minipass-4.2.8"
+      sources."minipass-5.0.0"
       (sources."minizlib-2.1.2" // {
         dependencies = [
           sources."minipass-3.3.6"
@@ -86668,7 +86678,7 @@ in
       sources."strip-ansi-6.0.1"
       sources."supports-color-5.5.0"
       sources."symbol-tree-3.2.4"
-      (sources."tar-6.1.13" // {
+      (sources."tar-6.1.14" // {
         dependencies = [
           sources."mkdirp-1.0.4"
           sources."yallist-4.0.0"
@@ -87055,11 +87065,11 @@ in
       })
       sources."@babel/code-frame-7.21.4"
       sources."@babel/compat-data-7.21.7"
-      sources."@babel/core-7.21.5"
+      sources."@babel/core-7.21.8"
       sources."@babel/generator-7.21.5"
       sources."@babel/helper-annotate-as-pure-7.18.6"
       sources."@babel/helper-compilation-targets-7.21.5"
-      sources."@babel/helper-create-class-features-plugin-7.21.5"
+      sources."@babel/helper-create-class-features-plugin-7.21.8"
       sources."@babel/helper-environment-visitor-7.21.5"
       sources."@babel/helper-function-name-7.21.0"
       sources."@babel/helper-hoist-variables-7.18.6"
@@ -87077,7 +87087,7 @@ in
       sources."@babel/helper-validator-option-7.21.0"
       sources."@babel/helpers-7.21.5"
       sources."@babel/highlight-7.18.6"
-      sources."@babel/parser-7.21.5"
+      sources."@babel/parser-7.21.8"
       sources."@babel/plugin-proposal-class-properties-7.18.6"
       sources."@babel/plugin-proposal-numeric-separator-7.18.6"
       sources."@babel/plugin-proposal-optional-chaining-7.21.0"
@@ -87458,7 +87468,7 @@ in
       })
       sources."duplexer3-0.1.5"
       sources."ee-first-1.1.1"
-      sources."electron-to-chromium-1.4.379"
+      sources."electron-to-chromium-1.4.380"
       (sources."elliptic-6.5.4" // {
         dependencies = [
           sources."bn.js-4.12.0"
@@ -88578,7 +88588,7 @@ in
       sha512 = "tJNiTfZ5Q/rrTSp8GQdq2VU76bbRq9DTyk1OhfuGlIep6bvjRbKZ+hwMmWkQ5AtCi5PqZ1zVNPyOnigdJObgOg==";
     };
     dependencies = [
-      sources."@babel/parser-7.21.5"
+      sources."@babel/parser-7.21.8"
       sources."@medable/mdctl-api-1.0.69"
       sources."@medable/mdctl-api-driver-1.0.69"
       sources."@medable/mdctl-axon-tools-1.0.69"
@@ -89573,9 +89583,9 @@ in
         ];
       })
       sources."@azure/msal-common-7.6.0"
-      (sources."@azure/msal-node-1.17.1" // {
+      (sources."@azure/msal-node-1.17.2" // {
         dependencies = [
-          sources."@azure/msal-common-12.1.0"
+          sources."@azure/msal-common-13.0.0"
         ];
       })
       (sources."@azure/storage-blob-12.11.0" // {
@@ -89596,12 +89606,12 @@ in
       sources."@babel/parser-7.16.4"
       (sources."@babel/template-7.20.7" // {
         dependencies = [
-          sources."@babel/parser-7.21.5"
+          sources."@babel/parser-7.21.8"
         ];
       })
       (sources."@babel/traverse-7.21.5" // {
         dependencies = [
-          sources."@babel/parser-7.21.5"
+          sources."@babel/parser-7.21.8"
         ];
       })
       sources."@babel/types-7.21.5"
@@ -90214,9 +90224,9 @@ in
       sources."supports-color-5.5.0"
       sources."supports-preserve-symlinks-flag-1.0.0"
       sources."tapable-2.2.1"
-      (sources."tar-6.1.13" // {
+      (sources."tar-6.1.14" // {
         dependencies = [
-          sources."minipass-4.2.8"
+          sources."minipass-5.0.0"
         ];
       })
       sources."text-table-0.2.0"
@@ -90524,7 +90534,7 @@ in
       sources."cross-spawn-7.0.3"
       sources."deepmerge-4.3.1"
       sources."defaults-1.0.4"
-      sources."electron-to-chromium-1.4.379"
+      sources."electron-to-chromium-1.4.380"
       sources."emoji-regex-8.0.0"
       sources."end-of-stream-1.4.4"
       sources."enhanced-resolve-5.13.0"
@@ -90732,10 +90742,10 @@ in
   "@shopify/cli" = nodeEnv.buildNodePackage {
     name = "_at_shopify_slash_cli";
     packageName = "@shopify/cli";
-    version = "3.45.1";
+    version = "3.45.2";
     src = fetchurl {
-      url = "https://registry.npmjs.org/@shopify/cli/-/cli-3.45.1.tgz";
-      sha512 = "9x98kQp/LRkACKz5ttYpcqE95rDMLMxoDuvyj8Gf+wwRiiSyiAkBBiXXN8QT4TlXXaNDJ11C1NhaNqV9sg13cA==";
+      url = "https://registry.npmjs.org/@shopify/cli/-/cli-3.45.2.tgz";
+      sha512 = "qs3sMpHWixz27a9e6MSt6ZESGEaIj1Y7GfvvjmZPNu7NL+gFPrAihdWcV4Axm7Yhgy/aeLvb41u5aSICnRHdUA==";
     };
     dependencies = [
       sources."@bugsnag/browser-7.20.2"
@@ -90775,7 +90785,7 @@ in
         ];
       })
       sources."@pnpm/npm-conf-2.2.0"
-      (sources."@shopify/cli-kit-3.45.1" // {
+      (sources."@shopify/cli-kit-3.45.2" // {
         dependencies = [
           sources."ansi-escapes-6.0.0"
           sources."ansi-regex-6.0.1"
@@ -90791,7 +90801,7 @@ in
           sources."type-fest-3.9.0"
         ];
       })
-      sources."@shopify/plugin-did-you-mean-3.45.1"
+      sources."@shopify/plugin-did-you-mean-3.45.2"
       sources."@sindresorhus/is-5.3.0"
       sources."@swc/core-1.3.56"
       sources."@swc/core-darwin-arm64-1.3.56"
@@ -92006,7 +92016,7 @@ in
       sources."asynckit-0.4.0"
       sources."atob-2.1.2"
       sources."available-typed-arrays-1.0.5"
-      sources."aws-sdk-2.1369.0"
+      sources."aws-sdk-2.1370.0"
       sources."base64-js-1.5.1"
       (sources."basic-auth-2.0.1" // {
         dependencies = [
@@ -92271,7 +92281,7 @@ in
       sha512 = "YPP36VXy6WD0BWHTLPX79C75D6ymgbL3ovZPs7kl3BJ7tGFf67B7SFVaYJUuqsxJMjhyyadWhRlS1CC+WJO5zA==";
     };
     dependencies = [
-      sources."@babel/parser-7.21.5"
+      sources."@babel/parser-7.21.8"
       sources."@emmetio/abbreviation-2.3.2"
       sources."@emmetio/css-abbreviation-2.1.7"
       sources."@emmetio/scanner-1.0.3"
@@ -92406,7 +92416,7 @@ in
       sources."@apollographql/graphql-playground-html-1.6.29"
       sources."@babel/code-frame-7.21.4"
       sources."@babel/compat-data-7.21.7"
-      (sources."@babel/core-7.21.5" // {
+      (sources."@babel/core-7.21.8" // {
         dependencies = [
           sources."semver-6.3.0"
         ];
@@ -92421,12 +92431,12 @@ in
           sources."yallist-3.1.1"
         ];
       })
-      (sources."@babel/helper-create-class-features-plugin-7.21.5" // {
+      (sources."@babel/helper-create-class-features-plugin-7.21.8" // {
         dependencies = [
           sources."semver-6.3.0"
         ];
       })
-      (sources."@babel/helper-create-regexp-features-plugin-7.21.5" // {
+      (sources."@babel/helper-create-regexp-features-plugin-7.21.8" // {
         dependencies = [
           sources."semver-6.3.0"
         ];
@@ -92464,7 +92474,7 @@ in
           sources."supports-color-5.5.0"
         ];
       })
-      sources."@babel/parser-7.21.5"
+      sources."@babel/parser-7.21.8"
       sources."@babel/plugin-bugfix-safari-id-destructuring-collision-in-function-expression-7.18.6"
       sources."@babel/plugin-bugfix-v8-spread-parameters-in-optional-chaining-7.20.7"
       sources."@babel/plugin-proposal-async-generator-functions-7.20.7"
@@ -92832,7 +92842,7 @@ in
       sources."easy-stack-1.0.1"
       sources."ee-first-1.1.1"
       sources."ejs-3.1.9"
-      sources."electron-to-chromium-1.4.379"
+      sources."electron-to-chromium-1.4.380"
       sources."emoji-regex-8.0.0"
       sources."encodeurl-1.0.2"
       sources."encoding-0.1.13"
@@ -93649,7 +93659,7 @@ in
       sources."@babel/helper-string-parser-7.21.5"
       sources."@babel/helper-validator-identifier-7.19.1"
       sources."@babel/highlight-7.18.6"
-      sources."@babel/parser-7.21.5"
+      sources."@babel/parser-7.21.8"
       sources."@babel/template-7.20.7"
       sources."@babel/types-7.21.5"
       sources."@jridgewell/gen-mapping-0.3.3"
@@ -93933,7 +93943,7 @@ in
       sources."is-yarn-global-0.4.1"
       sources."isarray-0.0.1"
       sources."isexe-2.0.0"
-      sources."jackspeak-2.1.5"
+      sources."jackspeak-2.2.0"
       sources."js-tokens-4.0.0"
       sources."json-buffer-3.0.1"
       sources."json-parse-even-better-errors-2.3.1"
@@ -94025,7 +94035,7 @@ in
       sources."nopt-7.1.0"
       sources."normalize-package-data-4.0.1"
       sources."normalize-url-8.0.0"
-      sources."npm-normalize-package-bin-3.0.0"
+      sources."npm-normalize-package-bin-3.0.1"
       sources."object-keys-0.4.0"
       sources."once-1.4.0"
       sources."p-cancelable-3.0.0"
@@ -94275,7 +94285,7 @@ in
       sources."@ampproject/remapping-2.2.1"
       sources."@babel/code-frame-7.21.4"
       sources."@babel/compat-data-7.21.7"
-      sources."@babel/core-7.21.5"
+      sources."@babel/core-7.21.8"
       sources."@babel/generator-7.21.5"
       sources."@babel/helper-compilation-targets-7.21.5"
       sources."@babel/helper-environment-visitor-7.21.5"
@@ -94290,7 +94300,7 @@ in
       sources."@babel/helper-validator-option-7.21.0"
       sources."@babel/helpers-7.21.5"
       sources."@babel/highlight-7.18.6"
-      sources."@babel/parser-7.21.5"
+      sources."@babel/parser-7.21.8"
       sources."@babel/template-7.20.7"
       sources."@babel/traverse-7.21.5"
       sources."@babel/types-7.21.5"
@@ -94321,7 +94331,7 @@ in
       sources."convert-source-map-1.9.0"
       sources."debug-4.3.4"
       sources."ejs-3.1.6"
-      sources."electron-to-chromium-1.4.379"
+      sources."electron-to-chromium-1.4.380"
       sources."ensure-posix-path-1.1.1"
       sources."escalade-3.1.1"
       sources."escape-string-regexp-1.0.5"
@@ -94710,7 +94720,7 @@ in
     dependencies = [
       sources."browserslist-4.21.5"
       sources."caniuse-lite-1.0.30001482"
-      sources."electron-to-chromium-1.4.379"
+      sources."electron-to-chromium-1.4.380"
       sources."escalade-3.1.1"
       sources."fraction.js-4.2.0"
       sources."nanoid-3.3.6"
@@ -94790,7 +94800,7 @@ in
       sources."ansi-styles-4.3.0"
       sources."ast-types-0.13.4"
       sources."available-typed-arrays-1.0.5"
-      (sources."aws-sdk-2.1369.0" // {
+      (sources."aws-sdk-2.1370.0" // {
         dependencies = [
           sources."uuid-8.0.0"
         ];
@@ -96676,7 +96686,7 @@ in
       sources."@babel/helper-string-parser-7.21.5"
       sources."@babel/helper-validator-identifier-7.19.1"
       sources."@babel/highlight-7.18.6"
-      sources."@babel/parser-7.21.5"
+      sources."@babel/parser-7.21.8"
       sources."@babel/types-7.21.5"
       sources."@kwsites/file-exists-1.1.1"
       sources."@kwsites/promise-deferred-1.1.1"
@@ -98241,10 +98251,10 @@ in
   cdk8s-cli = nodeEnv.buildNodePackage {
     name = "cdk8s-cli";
     packageName = "cdk8s-cli";
-    version = "2.2.25";
+    version = "2.2.26";
     src = fetchurl {
-      url = "https://registry.npmjs.org/cdk8s-cli/-/cdk8s-cli-2.2.25.tgz";
-      sha512 = "1CQo6E10hZnPSWGUAZVZKvg7I8lpuGhYINH4PEqtbSrE3yVNDwy89bIEhoFrz5OwjEDTcKxjL9/tCiUh6Wc09Q==";
+      url = "https://registry.npmjs.org/cdk8s-cli/-/cdk8s-cli-2.2.26.tgz";
+      sha512 = "NVfKYV5yVxxJJYCdCWN+OUm0Zg+8Ek+K92enCGRk29nlpZIsSVF51FMhdKQ+RN/EcS0vwqHmbs0jblAcd12dWw==";
     };
     dependencies = [
       sources."@colors/colors-1.5.0"
@@ -98329,7 +98339,7 @@ in
       sources."combined-stream-1.0.8"
       sources."commonmark-0.30.0"
       sources."concat-map-0.0.1"
-      sources."constructs-10.2.13"
+      sources."constructs-10.2.14"
       sources."date-format-4.0.14"
       sources."debug-4.3.4"
       sources."decamelize-5.0.1"
@@ -98429,7 +98439,7 @@ in
           sources."yargs-16.2.0"
         ];
       })
-      (sources."jsii-srcmak-0.1.901" // {
+      (sources."jsii-srcmak-0.1.902" // {
         dependencies = [
           sources."fs-extra-9.1.0"
         ];
@@ -98586,7 +98596,7 @@ in
       sources."@ampproject/remapping-2.2.1"
       sources."@babel/code-frame-7.21.4"
       sources."@babel/compat-data-7.21.7"
-      (sources."@babel/core-7.21.5" // {
+      (sources."@babel/core-7.21.8" // {
         dependencies = [
           sources."semver-6.3.0"
         ];
@@ -98616,7 +98626,7 @@ in
           sources."chalk-2.4.2"
         ];
       })
-      sources."@babel/parser-7.21.5"
+      sources."@babel/parser-7.21.8"
       sources."@babel/plugin-syntax-async-generators-7.8.4"
       sources."@babel/plugin-syntax-bigint-7.8.3"
       sources."@babel/plugin-syntax-class-properties-7.12.13"
@@ -98831,7 +98841,7 @@ in
       sources."color-name-1.1.3"
       sources."commonmark-0.30.0"
       sources."concat-map-0.0.1"
-      sources."constructs-10.2.13"
+      sources."constructs-10.2.14"
       sources."convert-source-map-1.9.0"
       sources."convert-to-spaces-1.0.2"
       sources."cookie-0.4.2"
@@ -98857,7 +98867,7 @@ in
           sources."typescript-5.1.0-dev.20230502"
         ];
       })
-      sources."electron-to-chromium-1.4.379"
+      sources."electron-to-chromium-1.4.380"
       sources."emittery-0.13.1"
       sources."emoji-regex-8.0.0"
       sources."encoding-0.1.13"
@@ -99064,7 +99074,7 @@ in
         ];
       })
       sources."jsii-rosetta-5.0.7"
-      (sources."jsii-srcmak-0.1.901" // {
+      (sources."jsii-srcmak-0.1.902" // {
         dependencies = [
           sources."ansi-styles-4.3.0"
           sources."color-convert-2.0.1"
@@ -100165,7 +100175,7 @@ in
       sources."metals-languageclient-0.4.2"
       sources."minimatch-3.1.2"
       sources."minimist-1.2.8"
-      sources."minipass-4.2.8"
+      sources."minipass-5.0.0"
       (sources."minizlib-2.1.2" // {
         dependencies = [
           sources."minipass-3.3.6"
@@ -100227,7 +100237,7 @@ in
       })
       sources."strip-eof-1.0.0"
       sources."strip-json-comments-2.0.1"
-      sources."tar-6.1.13"
+      sources."tar-6.1.14"
       sources."tr46-0.0.3"
       sources."traverse-0.3.9"
       sources."tslib-2.5.0"
@@ -100656,7 +100666,7 @@ in
       sources."@ampproject/remapping-2.2.1"
       sources."@babel/code-frame-7.21.4"
       sources."@babel/compat-data-7.21.7"
-      sources."@babel/core-7.21.5"
+      sources."@babel/core-7.21.8"
       sources."@babel/generator-7.21.5"
       sources."@babel/helper-compilation-targets-7.21.5"
       sources."@babel/helper-environment-visitor-7.21.5"
@@ -100675,7 +100685,7 @@ in
           sources."chalk-2.4.2"
         ];
       })
-      sources."@babel/parser-7.21.5"
+      sources."@babel/parser-7.21.8"
       sources."@babel/template-7.20.7"
       sources."@babel/traverse-7.21.5"
       sources."@babel/types-7.21.5"
@@ -100758,7 +100768,7 @@ in
       sources."domelementtype-1.3.1"
       sources."domhandler-2.4.2"
       sources."domutils-1.7.0"
-      sources."electron-to-chromium-1.4.379"
+      sources."electron-to-chromium-1.4.380"
       sources."emoji-regex-8.0.0"
       sources."entities-1.1.2"
       sources."error-ex-1.3.2"
@@ -102634,9 +102644,9 @@ in
       sources."supports-color-7.2.0"
       sources."supports-preserve-symlinks-flag-1.0.0"
       sources."systeminformation-5.17.12"
-      (sources."tar-6.1.13" // {
+      (sources."tar-6.1.14" // {
         dependencies = [
-          sources."minipass-4.2.8"
+          sources."minipass-5.0.0"
         ];
       })
       sources."through-2.3.8"
@@ -104774,9 +104784,9 @@ in
       sources."sumchecker-3.0.1"
       sources."supports-color-7.2.0"
       sources."supports-preserve-symlinks-flag-1.0.0"
-      (sources."tar-6.1.13" // {
+      (sources."tar-6.1.14" // {
         dependencies = [
-          sources."minipass-4.2.8"
+          sources."minipass-5.0.0"
         ];
       })
       sources."through-2.3.8"
@@ -105423,7 +105433,7 @@ in
       sources."@ampproject/remapping-2.2.1"
       sources."@babel/code-frame-7.21.4"
       sources."@babel/compat-data-7.21.7"
-      (sources."@babel/core-7.21.5" // {
+      (sources."@babel/core-7.21.8" // {
         dependencies = [
           sources."semver-6.3.0"
         ];
@@ -105450,7 +105460,7 @@ in
       sources."@babel/helper-validator-option-7.21.0"
       sources."@babel/helpers-7.21.5"
       sources."@babel/highlight-7.18.6"
-      sources."@babel/parser-7.21.5"
+      sources."@babel/parser-7.21.8"
       sources."@babel/plugin-proposal-object-rest-spread-7.20.7"
       sources."@babel/plugin-syntax-jsx-7.21.4"
       sources."@babel/plugin-syntax-object-rest-spread-7.8.3"
@@ -105527,7 +105537,7 @@ in
         ];
       })
       sources."dot-prop-5.3.0"
-      sources."electron-to-chromium-1.4.379"
+      sources."electron-to-chromium-1.4.380"
       sources."emoji-regex-8.0.0"
       sources."emojilib-2.4.0"
       sources."end-of-stream-1.4.4"
@@ -105793,9 +105803,9 @@ in
         ];
       })
       sources."@azure/msal-common-7.6.0"
-      (sources."@azure/msal-node-1.17.1" // {
+      (sources."@azure/msal-node-1.17.2" // {
         dependencies = [
-          sources."@azure/msal-common-12.1.0"
+          sources."@azure/msal-common-13.0.0"
           sources."uuid-8.3.2"
         ];
       })
@@ -105833,19 +105843,19 @@ in
       })
       sources."@fluentui/date-time-utilities-8.5.9"
       sources."@fluentui/dom-utilities-2.2.8"
-      sources."@fluentui/font-icons-mdl2-8.5.15"
-      sources."@fluentui/foundation-legacy-8.2.35"
+      sources."@fluentui/font-icons-mdl2-8.5.16"
+      sources."@fluentui/foundation-legacy-8.2.36"
       sources."@fluentui/keyboard-key-0.4.8"
       sources."@fluentui/merge-styles-8.5.9"
-      sources."@fluentui/react-8.109.0"
-      sources."@fluentui/react-focus-8.8.21"
-      sources."@fluentui/react-hooks-8.6.22"
+      sources."@fluentui/react-8.109.1"
+      sources."@fluentui/react-focus-8.8.22"
+      sources."@fluentui/react-hooks-8.6.23"
       sources."@fluentui/react-portal-compat-context-9.0.5"
-      sources."@fluentui/react-window-provider-2.2.11"
+      sources."@fluentui/react-window-provider-2.2.12"
       sources."@fluentui/set-version-8.2.8"
-      sources."@fluentui/style-utilities-8.9.8"
-      sources."@fluentui/theme-2.6.27"
-      sources."@fluentui/utilities-8.13.11"
+      sources."@fluentui/style-utilities-8.9.9"
+      sources."@fluentui/theme-2.6.28"
+      sources."@fluentui/utilities-8.13.12"
       sources."@gar/promisify-1.1.3"
       (sources."@gulp-sourcemaps/identity-map-2.0.1" // {
         dependencies = [
@@ -106357,7 +106367,7 @@ in
       sources."eastasianwidth-0.2.0"
       sources."ecdsa-sig-formatter-1.0.11"
       sources."ee-first-1.1.1"
-      sources."electron-to-chromium-1.4.379"
+      sources."electron-to-chromium-1.4.380"
       sources."emoji-regex-9.2.2"
       sources."encodeurl-1.0.2"
       (sources."encoding-0.1.13" // {
@@ -106807,7 +106817,7 @@ in
       sources."isexe-2.0.0"
       sources."isobject-3.0.1"
       sources."isomorphic-ws-4.0.1"
-      sources."jackspeak-2.1.5"
+      sources."jackspeak-2.2.0"
       (sources."jest-worker-27.5.1" // {
         dependencies = [
           sources."supports-color-8.1.1"
@@ -107548,11 +107558,7 @@ in
       })
       sources."tail-2.2.6"
       sources."tapable-2.2.1"
-      (sources."tar-6.1.13" // {
-        dependencies = [
-          sources."minipass-4.2.8"
-        ];
-      })
+      sources."tar-6.1.14"
       (sources."tar-fs-2.1.1" // {
         dependencies = [
           sources."chownr-1.1.4"
@@ -107783,7 +107789,7 @@ in
       sources."@babel/code-frame-7.21.4"
       sources."@babel/helper-validator-identifier-7.19.1"
       sources."@babel/highlight-7.18.6"
-      sources."@babel/parser-7.21.5"
+      sources."@babel/parser-7.21.8"
       sources."@babel/runtime-7.21.5"
       (sources."@eslint/eslintrc-0.4.3" // {
         dependencies = [
@@ -108474,7 +108480,7 @@ in
       sources."ecc-jsbn-0.1.2"
       sources."ee-first-1.1.1"
       sources."ejs-2.7.4"
-      sources."electron-to-chromium-1.4.379"
+      sources."electron-to-chromium-1.4.380"
       (sources."elliptic-6.5.4" // {
         dependencies = [
           sources."bn.js-4.12.0"
@@ -109780,10 +109786,10 @@ in
       sources."svgo-1.3.2"
       sources."table-5.4.6"
       sources."tapable-1.1.3"
-      (sources."tar-6.1.13" // {
+      (sources."tar-6.1.14" // {
         dependencies = [
           sources."chownr-2.0.0"
-          sources."minipass-4.2.8"
+          sources."minipass-5.0.0"
           sources."mkdirp-1.0.4"
         ];
       })
@@ -110398,7 +110404,7 @@ in
       sources."@ampproject/remapping-2.2.1"
       sources."@babel/code-frame-7.10.4"
       sources."@babel/compat-data-7.21.7"
-      (sources."@babel/core-7.21.5" // {
+      (sources."@babel/core-7.21.8" // {
         dependencies = [
           sources."@babel/code-frame-7.21.4"
           sources."json5-2.2.3"
@@ -110415,12 +110421,12 @@ in
           sources."yallist-3.1.1"
         ];
       })
-      (sources."@babel/helper-create-class-features-plugin-7.21.5" // {
+      (sources."@babel/helper-create-class-features-plugin-7.21.8" // {
         dependencies = [
           sources."semver-6.3.0"
         ];
       })
-      (sources."@babel/helper-create-regexp-features-plugin-7.21.5" // {
+      (sources."@babel/helper-create-regexp-features-plugin-7.21.8" // {
         dependencies = [
           sources."semver-6.3.0"
         ];
@@ -110453,7 +110459,7 @@ in
           sources."chalk-2.4.2"
         ];
       })
-      sources."@babel/parser-7.21.5"
+      sources."@babel/parser-7.21.8"
       sources."@babel/plugin-bugfix-safari-id-destructuring-collision-in-function-expression-7.18.6"
       sources."@babel/plugin-bugfix-v8-spread-parameters-in-optional-chaining-7.20.7"
       sources."@babel/plugin-proposal-async-generator-functions-7.20.7"
@@ -111038,7 +111044,7 @@ in
       sources."dot-case-3.0.4"
       sources."duplexer3-0.1.5"
       sources."ee-first-1.1.1"
-      sources."electron-to-chromium-1.4.379"
+      sources."electron-to-chromium-1.4.380"
       sources."emoji-regex-8.0.0"
       sources."emojis-list-3.0.0"
       sources."encodeurl-1.0.2"
@@ -111770,9 +111776,9 @@ in
         ];
       })
       sources."tapable-2.2.1"
-      (sources."tar-6.1.13" // {
+      (sources."tar-6.1.14" // {
         dependencies = [
-          sources."minipass-4.2.8"
+          sources."minipass-5.0.0"
           sources."mkdirp-1.0.4"
         ];
       })
@@ -111958,7 +111964,7 @@ in
       sources."@ampproject/remapping-2.2.1"
       sources."@babel/code-frame-7.21.4"
       sources."@babel/compat-data-7.21.7"
-      sources."@babel/core-7.21.5"
+      sources."@babel/core-7.21.8"
       sources."@babel/generator-7.21.5"
       sources."@babel/helper-annotate-as-pure-7.18.6"
       sources."@babel/helper-compilation-targets-7.21.5"
@@ -111975,7 +111981,7 @@ in
       sources."@babel/helper-validator-option-7.21.0"
       sources."@babel/helpers-7.21.5"
       sources."@babel/highlight-7.18.6"
-      sources."@babel/parser-7.21.5"
+      sources."@babel/parser-7.21.8"
       sources."@babel/plugin-proposal-object-rest-spread-7.20.7"
       sources."@babel/plugin-syntax-jsx-7.21.4"
       sources."@babel/plugin-syntax-object-rest-spread-7.8.3"
@@ -112052,7 +112058,7 @@ in
       })
       sources."delay-5.0.0"
       sources."devtools-protocol-0.0.981744"
-      sources."electron-to-chromium-1.4.379"
+      sources."electron-to-chromium-1.4.380"
       sources."emoji-regex-8.0.0"
       sources."encoding-0.1.13"
       sources."end-of-stream-1.4.4"
@@ -112658,7 +112664,7 @@ in
           sources."js-yaml-4.1.0"
         ];
       })
-      sources."@babel/parser-7.21.5"
+      sources."@babel/parser-7.21.8"
       sources."@colors/colors-1.5.0"
       sources."@dabh/diagnostics-2.0.3"
       sources."@gar/promisify-1.1.3"
@@ -113393,9 +113399,9 @@ in
       })
       sources."supports-color-7.2.0"
       sources."supports-hyperlinks-2.3.0"
-      (sources."tar-6.1.13" // {
+      (sources."tar-6.1.14" // {
         dependencies = [
-          sources."minipass-4.2.8"
+          sources."minipass-5.0.0"
         ];
       })
       sources."tar-stream-2.2.0"
@@ -114535,7 +114541,7 @@ in
       sources."@ampproject/remapping-2.2.1"
       sources."@babel/code-frame-7.21.4"
       sources."@babel/compat-data-7.21.7"
-      (sources."@babel/core-7.21.5" // {
+      (sources."@babel/core-7.21.8" // {
         dependencies = [
           sources."semver-6.3.0"
         ];
@@ -114547,7 +114553,7 @@ in
           sources."semver-6.3.0"
         ];
       })
-      (sources."@babel/helper-create-class-features-plugin-7.21.5" // {
+      (sources."@babel/helper-create-class-features-plugin-7.21.8" // {
         dependencies = [
           sources."semver-6.3.0"
         ];
@@ -114573,7 +114579,7 @@ in
           sources."chalk-2.4.2"
         ];
       })
-      sources."@babel/parser-7.21.5"
+      sources."@babel/parser-7.21.8"
       sources."@babel/plugin-syntax-jsx-7.21.4"
       sources."@babel/plugin-syntax-typescript-7.21.4"
       sources."@babel/plugin-transform-modules-commonjs-7.21.5"
@@ -114706,7 +114712,7 @@ in
       sources."domhandler-4.3.1"
       sources."domutils-2.8.0"
       sources."dot-prop-5.3.0"
-      sources."electron-to-chromium-1.4.379"
+      sources."electron-to-chromium-1.4.380"
       sources."emoji-regex-8.0.0"
       sources."encoding-0.1.13"
       sources."end-of-stream-1.4.4"
@@ -114808,7 +114814,7 @@ in
       sources."mimic-response-1.0.1"
       sources."minimatch-3.1.2"
       sources."ms-2.1.2"
-      sources."msgpackr-1.9.0"
+      sources."msgpackr-1.9.1"
       (sources."msgpackr-extract-3.0.2" // {
         dependencies = [
           sources."node-gyp-build-optional-packages-5.0.7"
@@ -115399,9 +115405,9 @@ in
       sources."supports-color-7.2.0"
       sources."supports-preserve-symlinks-flag-1.0.0"
       sources."taketalk-1.0.0"
-      (sources."tar-6.1.13" // {
+      (sources."tar-6.1.14" // {
         dependencies = [
-          sources."minipass-4.2.8"
+          sources."minipass-5.0.0"
         ];
       })
       sources."text-table-0.2.0"
@@ -116192,7 +116198,7 @@ in
       sources."foreground-child-3.1.1"
       sources."is-fullwidth-code-point-3.0.0"
       sources."isexe-2.0.0"
-      sources."jackspeak-2.1.5"
+      sources."jackspeak-2.2.0"
       sources."lru-cache-9.1.1"
       sources."minimatch-9.0.0"
       sources."minipass-5.0.0"
@@ -117063,7 +117069,7 @@ in
       sources."@babel/helper-string-parser-7.21.5"
       sources."@babel/helper-validator-identifier-7.19.1"
       sources."@babel/highlight-7.18.6"
-      sources."@babel/parser-7.21.5"
+      sources."@babel/parser-7.21.8"
       sources."@babel/polyfill-7.12.1"
       sources."@babel/types-7.21.5"
       sources."@endemolshinegroup/cosmiconfig-typescript-loader-3.0.2"
@@ -119186,7 +119192,7 @@ in
       sources."async-2.6.4"
       sources."asynckit-0.4.0"
       sources."available-typed-arrays-1.0.5"
-      sources."aws-sdk-2.1369.0"
+      sources."aws-sdk-2.1370.0"
       sources."aws-sign2-0.7.0"
       sources."aws4-1.12.0"
       sources."base64-js-1.5.1"
@@ -120027,7 +120033,7 @@ in
       sources."mime-db-1.52.0"
       sources."mime-types-2.1.35"
       sources."minimatch-5.1.6"
-      sources."minipass-4.2.8"
+      sources."minipass-5.0.0"
       (sources."minizlib-2.1.2" // {
         dependencies = [
           sources."minipass-3.3.6"
@@ -120094,7 +120100,7 @@ in
       sources."string-width-4.2.3"
       sources."string_decoder-1.3.0"
       sources."strip-ansi-6.0.1"
-      (sources."tar-6.1.13" // {
+      (sources."tar-6.1.14" // {
         dependencies = [
           sources."yallist-4.0.0"
         ];
@@ -121805,7 +121811,7 @@ in
       sha512 = "e8cIg2z62InH7azBBi3EsSEqrKx+nUtAS5bBcYTSpZFA+vhNPyhv8PTFZ0WsjOPDj04/dOLlm08EDcQJDqaGQg==";
     };
     dependencies = [
-      sources."@babel/parser-7.21.5"
+      sources."@babel/parser-7.21.8"
       sources."@jsdoc/salty-0.2.5"
       sources."@types/linkify-it-3.0.2"
       sources."@types/markdown-it-12.2.3"
@@ -123456,7 +123462,7 @@ in
       sources."@babel/cli-7.21.5"
       sources."@babel/code-frame-7.21.4"
       sources."@babel/compat-data-7.21.7"
-      (sources."@babel/core-7.21.5" // {
+      (sources."@babel/core-7.21.8" // {
         dependencies = [
           sources."semver-6.3.0"
         ];
@@ -123482,7 +123488,7 @@ in
       sources."@babel/helpers-7.21.5"
       sources."@babel/highlight-7.18.6"
       sources."@babel/node-7.20.7"
-      sources."@babel/parser-7.21.5"
+      sources."@babel/parser-7.21.8"
       sources."@babel/plugin-syntax-jsx-7.21.4"
       sources."@babel/plugin-transform-react-jsx-7.21.5"
       sources."@babel/register-7.21.0"
@@ -123653,7 +123659,7 @@ in
       })
       sources."dotenv-8.6.0"
       sources."ee-first-1.1.1"
-      sources."electron-to-chromium-1.4.379"
+      sources."electron-to-chromium-1.4.380"
       sources."emoji-regex-8.0.0"
       sources."encodeurl-1.0.2"
       sources."encoding-0.1.13"
@@ -123831,7 +123837,7 @@ in
       sources."minimalistic-assert-1.0.1"
       sources."minimatch-3.1.2"
       sources."minimist-1.2.8"
-      sources."minipass-4.2.8"
+      sources."minipass-5.0.0"
       (sources."minizlib-2.1.2" // {
         dependencies = [
           sources."minipass-3.3.6"
@@ -124014,7 +124020,7 @@ in
       sources."supports-color-5.5.0"
       sources."supports-preserve-symlinks-flag-1.0.0"
       sources."symbol-tree-3.2.4"
-      (sources."tar-6.1.13" // {
+      (sources."tar-6.1.14" // {
         dependencies = [
           sources."yallist-4.0.0"
         ];
@@ -124901,7 +124907,7 @@ in
       sources."buffer-from-1.1.2"
       sources."builtins-5.0.1"
       sources."byte-size-7.0.0"
-      (sources."cacache-17.0.7" // {
+      (sources."cacache-17.1.0" // {
         dependencies = [
           sources."minipass-5.0.0"
           sources."ssri-10.0.4"
@@ -125159,7 +125165,7 @@ in
       sources."isarray-1.0.0"
       sources."isexe-2.0.0"
       sources."isobject-3.0.1"
-      sources."jackspeak-2.1.5"
+      sources."jackspeak-2.2.0"
       sources."jake-10.8.5"
       sources."js-tokens-4.0.0"
       sources."js-yaml-4.1.0"
@@ -125370,7 +125376,7 @@ in
       sources."normalize-package-data-5.0.0"
       sources."npm-bundled-3.0.0"
       sources."npm-install-checks-6.1.1"
-      sources."npm-normalize-package-bin-3.0.0"
+      sources."npm-normalize-package-bin-3.0.1"
       (sources."npm-package-arg-8.1.1" // {
         dependencies = [
           sources."builtins-1.0.3"
@@ -126990,7 +126996,7 @@ in
       sources."ini-3.0.1"
       sources."is-fullwidth-code-point-3.0.0"
       sources."isexe-2.0.0"
-      sources."jackspeak-2.1.5"
+      sources."jackspeak-2.2.0"
       sources."js-yaml-4.1.0"
       sources."jsonc-parser-3.2.0"
       sources."linkify-it-4.0.1"
@@ -127173,7 +127179,7 @@ in
           sources."semver-6.3.0"
         ];
       })
-      (sources."@babel/helper-create-regexp-features-plugin-7.21.5" // {
+      (sources."@babel/helper-create-regexp-features-plugin-7.21.8" // {
         dependencies = [
           sources."semver-6.3.0"
         ];
@@ -127217,7 +127223,7 @@ in
         ];
       })
       sources."@babel/highlight-7.18.6"
-      sources."@babel/parser-7.21.5"
+      sources."@babel/parser-7.21.8"
       sources."@babel/plugin-proposal-async-generator-functions-7.20.7"
       sources."@babel/plugin-proposal-class-properties-7.0.0"
       sources."@babel/plugin-proposal-json-strings-7.18.6"
@@ -127521,7 +127527,7 @@ in
       sources."domain-browser-1.2.0"
       sources."duplexify-3.7.1"
       sources."ee-first-1.1.1"
-      sources."electron-to-chromium-1.4.379"
+      sources."electron-to-chromium-1.4.380"
       (sources."elliptic-6.5.4" // {
         dependencies = [
           sources."bn.js-4.12.0"
@@ -129549,9 +129555,9 @@ in
       sources."string-width-4.2.3"
       sources."string_decoder-1.3.0"
       sources."strip-ansi-6.0.1"
-      (sources."tar-6.1.13" // {
+      (sources."tar-6.1.14" // {
         dependencies = [
-          sources."minipass-4.2.8"
+          sources."minipass-5.0.0"
         ];
       })
       sources."unique-filename-2.0.1"
@@ -130478,7 +130484,7 @@ in
       sources."mime-types-2.1.35"
       sources."minimatch-3.1.2"
       sources."minimist-1.2.8"
-      sources."minipass-4.2.8"
+      sources."minipass-5.0.0"
       (sources."minizlib-2.1.2" // {
         dependencies = [
           sources."minipass-3.3.6"
@@ -130557,7 +130563,7 @@ in
       })
       sources."strip-ansi-3.0.1"
       sources."supports-preserve-symlinks-flag-1.0.0"
-      (sources."tar-6.1.13" // {
+      (sources."tar-6.1.14" // {
         dependencies = [
           sources."mkdirp-1.0.4"
         ];
@@ -130598,6 +130604,27 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
+  nodehun = nodeEnv.buildNodePackage {
+    name = "nodehun";
+    packageName = "nodehun";
+    version = "3.0.2";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/nodehun/-/nodehun-3.0.2.tgz";
+      sha512 = "Zo0JrFhNqI4l/sq/3d0Ugxb+NKDIgYrGB5SWtYbpJm5N/lyoN9hP3tFmLNDsOJ6v7dXKn6tpzF+vgVar6C8JiQ==";
+    };
+    dependencies = [
+      sources."node-addon-api-6.1.0"
+    ];
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "The Hunspell binding for nodejs that exposes as much of hunspell as possible and also adds new features. Hunspell is a first class spellcheck library used by Google, Apple, and Mozilla.";
+      homepage = "https://github.com/Wulf/nodehun#readme";
+      license = "MIT";
+    };
+    production = true;
+    bypassCache = true;
+    reconstructLock = true;
+  };
   nodemon = nodeEnv.buildNodePackage {
     name = "nodemon";
     packageName = "nodemon";
@@ -131274,7 +131301,7 @@ in
       sources."braces-3.0.2"
       sources."buffer-from-1.1.2"
       sources."builtins-5.0.1"
-      (sources."cacache-17.0.7" // {
+      (sources."cacache-17.1.0" // {
         dependencies = [
           sources."@npmcli/fs-3.1.0"
           sources."glob-10.2.2"
@@ -131408,7 +131435,7 @@ in
       sources."is-typedarray-1.0.0"
       sources."is-yarn-global-0.4.1"
       sources."isexe-2.0.0"
-      sources."jackspeak-2.1.5"
+      sources."jackspeak-2.2.0"
       sources."jju-1.4.0"
       sources."js-yaml-4.1.0"
       sources."json-buffer-3.0.1"
@@ -131500,7 +131527,7 @@ in
       sources."normalize-url-8.0.0"
       sources."npm-bundled-3.0.0"
       sources."npm-install-checks-6.1.1"
-      sources."npm-normalize-package-bin-3.0.0"
+      sources."npm-normalize-package-bin-3.0.1"
       (sources."npm-package-arg-10.1.0" // {
         dependencies = [
           sources."hosted-git-info-6.1.1"
@@ -131617,13 +131644,14 @@ in
       sources."strip-ansi-6.0.1"
       sources."strip-ansi-cjs-6.0.1"
       sources."strip-json-comments-5.0.0"
-      (sources."tar-6.1.13" // {
+      (sources."tar-6.1.14" // {
         dependencies = [
           (sources."fs-minipass-2.1.0" // {
             dependencies = [
               sources."minipass-3.3.6"
             ];
           })
+          sources."minipass-5.0.0"
         ];
       })
       sources."to-regex-range-5.0.1"
@@ -132338,7 +132366,7 @@ in
       sources."@ampproject/remapping-2.2.1"
       sources."@babel/code-frame-7.21.4"
       sources."@babel/compat-data-7.21.7"
-      (sources."@babel/core-7.21.5" // {
+      (sources."@babel/core-7.21.8" // {
         dependencies = [
           sources."json5-2.2.3"
           sources."semver-6.3.0"
@@ -132352,12 +132380,12 @@ in
           sources."semver-6.3.0"
         ];
       })
-      (sources."@babel/helper-create-class-features-plugin-7.21.5" // {
+      (sources."@babel/helper-create-class-features-plugin-7.21.8" // {
         dependencies = [
           sources."semver-6.3.0"
         ];
       })
-      (sources."@babel/helper-create-regexp-features-plugin-7.21.5" // {
+      (sources."@babel/helper-create-regexp-features-plugin-7.21.8" // {
         dependencies = [
           sources."semver-6.3.0"
         ];
@@ -132386,7 +132414,7 @@ in
       sources."@babel/helper-wrap-function-7.20.5"
       sources."@babel/helpers-7.21.5"
       sources."@babel/highlight-7.18.6"
-      sources."@babel/parser-7.21.5"
+      sources."@babel/parser-7.21.8"
       sources."@babel/plugin-bugfix-safari-id-destructuring-collision-in-function-expression-7.18.6"
       sources."@babel/plugin-bugfix-v8-spread-parameters-in-optional-chaining-7.20.7"
       sources."@babel/plugin-proposal-async-generator-functions-7.20.7"
@@ -132733,7 +132761,7 @@ in
       sources."duplexer2-0.1.4"
       sources."ecc-jsbn-0.1.2"
       sources."ee-first-1.1.1"
-      sources."electron-to-chromium-1.4.379"
+      sources."electron-to-chromium-1.4.380"
       (sources."elliptic-6.5.4" // {
         dependencies = [
           sources."bn.js-4.12.0"
@@ -133578,7 +133606,7 @@ in
       sources."dotenv-7.0.0"
       sources."dotenv-expand-5.1.0"
       sources."ecc-jsbn-0.1.2"
-      sources."electron-to-chromium-1.4.379"
+      sources."electron-to-chromium-1.4.380"
       sources."entities-4.5.0"
       sources."error-ex-1.3.2"
       sources."escalade-3.1.1"
@@ -133673,7 +133701,7 @@ in
       sources."mime-db-1.52.0"
       sources."mime-types-2.1.35"
       sources."minimatch-5.1.6"
-      sources."msgpackr-1.9.0"
+      sources."msgpackr-1.9.1"
       (sources."msgpackr-extract-3.0.2" // {
         dependencies = [
           sources."node-gyp-build-optional-packages-5.0.7"
@@ -135688,7 +135716,7 @@ in
       sources."@ampproject/remapping-2.2.1"
       sources."@babel/code-frame-7.21.4"
       sources."@babel/compat-data-7.21.7"
-      sources."@babel/core-7.21.5"
+      sources."@babel/core-7.21.8"
       sources."@babel/generator-7.21.5"
       sources."@babel/helper-compilation-targets-7.21.5"
       sources."@babel/helper-environment-visitor-7.21.5"
@@ -135703,7 +135731,7 @@ in
       sources."@babel/helper-validator-option-7.21.0"
       sources."@babel/helpers-7.21.5"
       sources."@babel/highlight-7.18.6"
-      sources."@babel/parser-7.21.5"
+      sources."@babel/parser-7.21.8"
       sources."@babel/template-7.20.7"
       sources."@babel/traverse-7.21.5"
       sources."@babel/types-7.21.5"
@@ -135744,7 +135772,7 @@ in
       sources."debug-4.3.4"
       sources."decamelize-1.2.0"
       sources."default-require-extensions-3.0.1"
-      sources."electron-to-chromium-1.4.379"
+      sources."electron-to-chromium-1.4.380"
       sources."emoji-regex-8.0.0"
       sources."es6-error-4.1.1"
       sources."escalade-3.1.1"
@@ -136678,7 +136706,7 @@ in
       sources."@babel/cli-7.21.5"
       sources."@babel/code-frame-7.21.4"
       sources."@babel/compat-data-7.21.7"
-      (sources."@babel/core-7.21.5" // {
+      (sources."@babel/core-7.21.8" // {
         dependencies = [
           sources."semver-6.3.0"
         ];
@@ -136691,12 +136719,12 @@ in
           sources."semver-6.3.0"
         ];
       })
-      (sources."@babel/helper-create-class-features-plugin-7.21.5" // {
+      (sources."@babel/helper-create-class-features-plugin-7.21.8" // {
         dependencies = [
           sources."semver-6.3.0"
         ];
       })
-      (sources."@babel/helper-create-regexp-features-plugin-7.21.5" // {
+      (sources."@babel/helper-create-regexp-features-plugin-7.21.8" // {
         dependencies = [
           sources."semver-6.3.0"
         ];
@@ -136725,7 +136753,7 @@ in
       sources."@babel/helper-wrap-function-7.20.5"
       sources."@babel/helpers-7.21.5"
       sources."@babel/highlight-7.18.6"
-      sources."@babel/parser-7.21.5"
+      sources."@babel/parser-7.21.8"
       sources."@babel/plugin-bugfix-safari-id-destructuring-collision-in-function-expression-7.18.6"
       sources."@babel/plugin-bugfix-v8-spread-parameters-in-optional-chaining-7.20.7"
       sources."@babel/plugin-proposal-async-generator-functions-7.20.7"
@@ -137240,7 +137268,7 @@ in
       sources."duplexify-3.7.1"
       sources."ee-first-1.1.1"
       sources."ejs-2.7.4"
-      sources."electron-to-chromium-1.4.379"
+      sources."electron-to-chromium-1.4.380"
       (sources."elliptic-6.5.4" // {
         dependencies = [
           sources."bn.js-4.12.0"
@@ -138637,7 +138665,7 @@ in
       sources."mime-types-2.1.35"
       sources."mimic-response-2.1.0"
       sources."minimatch-3.1.2"
-      sources."minipass-4.2.8"
+      sources."minipass-5.0.0"
       (sources."minizlib-2.1.2" // {
         dependencies = [
           sources."minipass-3.3.6"
@@ -138683,7 +138711,7 @@ in
       sources."string_decoder-1.3.0"
       sources."strip-ansi-6.0.1"
       sources."symbol-tree-3.2.4"
-      sources."tar-6.1.13"
+      sources."tar-6.1.14"
       sources."tough-cookie-4.1.2"
       sources."tr46-3.0.0"
       sources."type-check-0.3.2"
@@ -138748,7 +138776,7 @@ in
           sources."supports-color-5.5.0"
         ];
       })
-      sources."@babel/parser-7.21.5"
+      sources."@babel/parser-7.21.8"
       sources."@babel/runtime-7.21.5"
       sources."@babel/template-7.20.7"
       sources."@babel/traverse-7.21.5"
@@ -138877,7 +138905,7 @@ in
       })
       sources."domain-browser-1.2.0"
       sources."dompurify-2.4.5"
-      sources."electron-to-chromium-1.4.379"
+      sources."electron-to-chromium-1.4.380"
       (sources."elliptic-6.5.4" // {
         dependencies = [
           sources."bn.js-4.12.0"
@@ -139618,7 +139646,7 @@ in
       sources."glob-10.2.2"
       sources."is-fullwidth-code-point-3.0.0"
       sources."isexe-2.0.0"
-      sources."jackspeak-2.1.5"
+      sources."jackspeak-2.2.0"
       sources."lru-cache-9.1.1"
       sources."minimatch-9.0.0"
       sources."minipass-5.0.0"
@@ -140432,7 +140460,7 @@ in
       sources."asynckit-0.4.0"
       sources."at-least-node-1.0.0"
       sources."available-typed-arrays-1.0.5"
-      (sources."aws-sdk-2.1369.0" // {
+      (sources."aws-sdk-2.1370.0" // {
         dependencies = [
           sources."buffer-4.9.2"
           sources."ieee754-1.1.13"
@@ -140729,7 +140757,7 @@ in
       sources."mimic-fn-2.1.0"
       sources."mimic-response-1.0.1"
       sources."minimatch-3.1.2"
-      sources."minipass-4.2.8"
+      sources."minipass-5.0.0"
       (sources."minizlib-2.1.2" // {
         dependencies = [
           sources."minipass-3.3.6"
@@ -140842,7 +140870,7 @@ in
           sources."has-flag-4.0.0"
         ];
       })
-      sources."tar-6.1.13"
+      sources."tar-6.1.14"
       (sources."tar-stream-2.2.0" // {
         dependencies = [
           sources."readable-stream-3.6.2"
@@ -142914,7 +142942,7 @@ in
       sources."async-limiter-1.0.1"
       sources."asynckit-0.4.0"
       sources."available-typed-arrays-1.0.5"
-      (sources."aws-sdk-2.1369.0" // {
+      (sources."aws-sdk-2.1370.0" // {
         dependencies = [
           sources."uuid-8.0.0"
         ];
@@ -143720,10 +143748,10 @@ in
   stylelint = nodeEnv.buildNodePackage {
     name = "stylelint";
     packageName = "stylelint";
-    version = "15.6.0";
+    version = "15.6.1";
     src = fetchurl {
-      url = "https://registry.npmjs.org/stylelint/-/stylelint-15.6.0.tgz";
-      sha512 = "Cqzpc8tvJm77KaM8qUbhpJ/UYK55Ia0whQXj4b9IId9dlPICO7J8Lyo15SZWiHxKjlvy3p5FQor/3n6i8ignXg==";
+      url = "https://registry.npmjs.org/stylelint/-/stylelint-15.6.1.tgz";
+      sha512 = "d8icFBlVl93Elf3Z5ABQNOCe4nx69is3D/NZhDLAie1eyYnpxfeKe7pCfqzT5W4F8vxHCLSDfV8nKNJzogvV2Q==";
     };
     dependencies = [
       sources."@babel/code-frame-7.21.4"
@@ -144083,7 +144111,7 @@ in
       sources."@ampproject/remapping-2.2.1"
       sources."@babel/code-frame-7.21.4"
       sources."@babel/compat-data-7.21.7"
-      sources."@babel/core-7.21.5"
+      sources."@babel/core-7.21.8"
       sources."@babel/generator-7.21.5"
       sources."@babel/helper-compilation-targets-7.21.5"
       sources."@babel/helper-environment-visitor-7.21.5"
@@ -144098,7 +144126,7 @@ in
       sources."@babel/helper-validator-option-7.21.0"
       sources."@babel/helpers-7.21.5"
       sources."@babel/highlight-7.18.6"
-      sources."@babel/parser-7.21.5"
+      sources."@babel/parser-7.21.8"
       sources."@babel/template-7.20.7"
       sources."@babel/traverse-7.21.5"
       sources."@babel/types-7.21.5"
@@ -144169,7 +144197,7 @@ in
       sources."detect-indent-6.1.0"
       sources."diff-4.0.2"
       sources."doctypes-1.1.0"
-      sources."electron-to-chromium-1.4.379"
+      sources."electron-to-chromium-1.4.380"
       sources."errno-0.1.8"
       sources."es6-promise-3.3.1"
       sources."escalade-3.1.1"
@@ -144334,7 +144362,7 @@ in
       sources."@ampproject/remapping-2.2.1"
       sources."@babel/code-frame-7.21.4"
       sources."@babel/compat-data-7.21.7"
-      sources."@babel/core-7.21.5"
+      sources."@babel/core-7.21.8"
       sources."@babel/generator-7.21.5"
       sources."@babel/helper-compilation-targets-7.21.5"
       sources."@babel/helper-environment-visitor-7.21.5"
@@ -144349,7 +144377,7 @@ in
       sources."@babel/helper-validator-option-7.21.0"
       sources."@babel/helpers-7.21.5"
       sources."@babel/highlight-7.18.6"
-      sources."@babel/parser-7.21.5"
+      sources."@babel/parser-7.21.8"
       sources."@babel/template-7.20.7"
       sources."@babel/traverse-7.21.5"
       sources."@babel/types-7.21.5"
@@ -144429,7 +144457,7 @@ in
       sources."detect-indent-6.1.0"
       sources."diff-4.0.2"
       sources."doctypes-1.1.0"
-      sources."electron-to-chromium-1.4.379"
+      sources."electron-to-chromium-1.4.380"
       sources."emmet-2.4.3"
       sources."errno-0.1.8"
       sources."es6-promise-3.3.1"
@@ -147294,7 +147322,7 @@ in
       sources."minimalistic-assert-1.0.1"
       sources."minimatch-3.1.2"
       sources."minimist-1.2.8"
-      sources."minipass-4.2.8"
+      sources."minipass-5.0.0"
       (sources."minizlib-2.1.2" // {
         dependencies = [
           sources."minipass-3.3.6"
@@ -147409,7 +147437,7 @@ in
       sources."strip-outer-1.0.1"
       sources."strtok3-6.3.0"
       sources."supports-color-7.2.0"
-      sources."tar-6.1.13"
+      sources."tar-6.1.14"
       sources."text-decoding-1.0.0"
       sources."tlds-1.228.0"
       sources."toidentifier-1.0.1"
@@ -147696,7 +147724,7 @@ in
       sources."minimalistic-assert-1.0.1"
       sources."minimatch-3.1.2"
       sources."minimist-1.2.8"
-      sources."minipass-4.2.8"
+      sources."minipass-5.0.0"
       (sources."minizlib-2.1.2" // {
         dependencies = [
           sources."minipass-3.3.6"
@@ -147811,7 +147839,7 @@ in
       sources."strip-outer-1.0.1"
       sources."strtok3-6.3.0"
       sources."supports-color-7.2.0"
-      sources."tar-6.1.13"
+      sources."tar-6.1.14"
       sources."text-decoding-1.0.0"
       sources."thelounge-4.3.1"
       sources."tlds-1.228.0"
@@ -151012,7 +151040,7 @@ in
       sources."is-fullwidth-code-point-3.0.0"
       sources."is-plain-obj-4.1.0"
       sources."isexe-2.0.0"
-      sources."jackspeak-2.1.5"
+      sources."jackspeak-2.2.0"
       sources."js-tokens-4.0.0"
       sources."json-parse-even-better-errors-3.0.0"
       sources."lines-and-columns-2.0.3"
@@ -151023,7 +151051,7 @@ in
       sources."minipass-5.0.0"
       sources."ms-2.1.2"
       sources."nopt-7.1.0"
-      sources."npm-normalize-package-bin-3.0.0"
+      sources."npm-normalize-package-bin-3.0.1"
       sources."once-1.4.0"
       sources."p-limit-4.0.0"
       sources."p-locate-6.0.0"
@@ -151193,7 +151221,7 @@ in
       })
       sources."mimic-response-2.1.0"
       sources."minimatch-3.1.2"
-      sources."minipass-4.2.8"
+      sources."minipass-5.0.0"
       (sources."minizlib-2.1.2" // {
         dependencies = [
           sources."minipass-3.3.6"
@@ -151223,7 +151251,7 @@ in
       sources."string-width-4.2.3"
       sources."string_decoder-1.3.0"
       sources."strip-ansi-6.0.1"
-      sources."tar-6.1.13"
+      sources."tar-6.1.14"
       (sources."topojson-client-3.1.0" // {
         dependencies = [
           sources."commander-2.20.3"
@@ -151411,7 +151439,7 @@ in
       sources."@ampproject/remapping-2.2.1"
       sources."@babel/code-frame-7.21.4"
       sources."@babel/compat-data-7.21.7"
-      (sources."@babel/core-7.21.5" // {
+      (sources."@babel/core-7.21.8" // {
         dependencies = [
           sources."semver-6.3.0"
         ];
@@ -151433,12 +151461,12 @@ in
           sources."yallist-3.1.1"
         ];
       })
-      (sources."@babel/helper-create-class-features-plugin-7.21.5" // {
+      (sources."@babel/helper-create-class-features-plugin-7.21.8" // {
         dependencies = [
           sources."semver-6.3.0"
         ];
       })
-      (sources."@babel/helper-create-regexp-features-plugin-7.21.5" // {
+      (sources."@babel/helper-create-regexp-features-plugin-7.21.8" // {
         dependencies = [
           sources."semver-6.3.0"
         ];
@@ -151471,7 +151499,7 @@ in
           sources."chalk-2.4.2"
         ];
       })
-      sources."@babel/parser-7.21.5"
+      sources."@babel/parser-7.21.8"
       sources."@babel/plugin-bugfix-safari-id-destructuring-collision-in-function-expression-7.18.6"
       sources."@babel/plugin-bugfix-v8-spread-parameters-in-optional-chaining-7.20.7"
       sources."@babel/plugin-proposal-async-generator-functions-7.20.7"
@@ -151915,7 +151943,7 @@ in
         ];
       })
       sources."ee-first-1.1.1"
-      sources."electron-to-chromium-1.4.379"
+      sources."electron-to-chromium-1.4.380"
       sources."emoji-regex-8.0.0"
       sources."emojis-list-3.0.0"
       sources."encodeurl-1.0.2"
@@ -152215,7 +152243,7 @@ in
       sources."mimic-response-1.0.1"
       sources."minimatch-3.1.2"
       sources."minimist-1.2.8"
-      sources."minipass-4.2.8"
+      sources."minipass-5.0.0"
       (sources."minipass-collect-1.0.2" // {
         dependencies = [
           sources."minipass-3.3.6"
@@ -152459,7 +152487,7 @@ in
       sources."sugarss-4.0.1"
       sources."supports-color-5.5.0"
       sources."supports-preserve-symlinks-flag-1.0.0"
-      sources."tar-6.1.13"
+      sources."tar-6.1.14"
       (sources."tar-fs-2.1.1" // {
         dependencies = [
           sources."chownr-1.1.4"
@@ -152794,7 +152822,7 @@ in
       sources."typescript-4.9.5"
       sources."uri-js-4.4.1"
       sources."util-deprecate-1.0.2"
-      sources."vue-eslint-parser-9.1.1"
+      sources."vue-eslint-parser-9.2.0"
       sources."which-2.0.2"
       sources."word-wrap-1.2.3"
       sources."wrappy-1.0.2"
@@ -155166,7 +155194,7 @@ in
       sources."caniuse-lite-1.0.30001482"
       sources."chrome-trace-event-1.0.3"
       sources."commander-2.20.3"
-      sources."electron-to-chromium-1.4.379"
+      sources."electron-to-chromium-1.4.380"
       sources."enhanced-resolve-5.13.0"
       sources."es-module-lexer-1.2.1"
       sources."escalade-3.1.1"
@@ -155273,7 +155301,7 @@ in
       sources."colorette-2.0.20"
       sources."commander-10.0.1"
       sources."cross-spawn-7.0.3"
-      sources."electron-to-chromium-1.4.379"
+      sources."electron-to-chromium-1.4.380"
       sources."enhanced-resolve-5.13.0"
       sources."envinfo-7.8.1"
       sources."es-module-lexer-1.2.1"
@@ -155470,7 +155498,7 @@ in
       sources."dns-equal-1.0.0"
       sources."dns-packet-5.6.0"
       sources."ee-first-1.1.1"
-      sources."electron-to-chromium-1.4.379"
+      sources."electron-to-chromium-1.4.380"
       sources."encodeurl-1.0.2"
       sources."enhanced-resolve-5.13.0"
       sources."es-module-lexer-1.2.1"
@@ -155750,7 +155778,7 @@ in
       sources."chrome-trace-event-1.0.3"
       sources."commander-2.20.3"
       sources."dir-glob-3.0.1"
-      sources."electron-to-chromium-1.4.379"
+      sources."electron-to-chromium-1.4.380"
       sources."enhanced-resolve-5.13.0"
       sources."es-module-lexer-1.2.1"
       sources."escalade-3.1.1"
@@ -157744,9 +157772,9 @@ in
         ];
       })
       sources."taketalk-1.0.0"
-      (sources."tar-6.1.13" // {
+      (sources."tar-6.1.14" // {
         dependencies = [
-          sources."minipass-4.2.8"
+          sources."minipass-5.0.0"
           sources."mkdirp-1.0.4"
         ];
       })
diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index 10c4e6e6bbc6..ea342676ba13 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -367,6 +367,23 @@ final: prev: {
     '';
   };
 
+  nodehun = prev.nodehun.override {
+    nativeBuildInputs = [final.node-gyp];
+    disallowedReferences = [ nodejs ];
+    postInstall = ''
+      # Only keep the necessary parts of build/Release to reduce closure size
+      cd $out/lib/node_modules/nodehun
+      mv build build_old
+      mkdir build
+      cp -r build_old/Release build/
+      rm -rf build_old
+      rm -rf build/Release/.deps
+
+      # Remove a development script to eliminate runtime dependency on node
+      rm node_modules/node-addon-api/tools/conversion.js
+    '';
+  };
+
   parcel = prev.parcel.override {
     buildInputs = [ final.node-gyp-build ];
     preRebuild = ''
