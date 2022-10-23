From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages."@ansible/ansible-language-server": init at 1.0.1
Date: Sun, 23 Oct 2022 08:13:31 +0000
Message-ID: <197341.patch.eab71d47d511@nixpkgs.nixlore.dev>
In-Reply-To: <197341@nixpkgs.nixlore.dev>
References: <197341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197341/commits/eab71d47d511e3ae4f6e300c18c8436aa7316cdc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.json          |   1 +
 .../node-packages/node-packages.nix           | 242 +++++++++++++-----
 2 files changed, 173 insertions(+), 70 deletions(-)

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 35ae3d92c599..e3dc41ba5886 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -1,5 +1,6 @@
 [
   "@angular/cli"
+, "@ansible/ansible-language-server"
 , "@antfu/ni"
 , "@antora/cli"
 , "@antora/site-generator-default"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index 188d3f5e9f94..edfa98c37478 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -22,13 +22,13 @@ let
         sha512 = "b90U39dx0cU6emsOvy5hxU4ApNXnE3+Tuo8XQZfiKTGelDwpMwBVgBP7QX6dGTcJgu/miyJuNJ/2naFBliNWEw==";
       };
     };
-    "@achrinza/node-ipc-9.2.5" = {
+    "@achrinza/node-ipc-9.2.6" = {
       name = "_at_achrinza_slash_node-ipc";
       packageName = "@achrinza/node-ipc";
-      version = "9.2.5";
+      version = "9.2.6";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@achrinza/node-ipc/-/node-ipc-9.2.5.tgz";
-        sha512 = "kBX7Ay911iXZ3VZ1pYltj3Rfu7Ow9H7sK4H4RSfWIfWR2JKNB40K808wppoRIEzE2j2hXLU+r6TJgCAliCGhyQ==";
+        url = "https://registry.npmjs.org/@achrinza/node-ipc/-/node-ipc-9.2.6.tgz";
+        sha512 = "ULSIYPy4ZPM301dfCxRz0l2GJjOwIo/PqmWonIu1bLml7UmnVQmH+juJcoyXp6E8gIRRNAjGYftJnNQlfy4vPg==";
       };
     };
     "@adobe/css-tools-4.0.1" = {
@@ -4648,6 +4648,15 @@ let
         sha512 = "P4ZMRFxVMnfMsOyTfBM/+nkTodLeOUfXNPo+X1bKEWBiZxRErqX/IHS5sLA0yAH8XmtKZcL7Cu6M26ztGcQYxw==";
       };
     };
+    "@flatten-js/interval-tree-1.0.19" = {
+      name = "_at_flatten-js_slash_interval-tree";
+      packageName = "@flatten-js/interval-tree";
+      version = "1.0.19";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/@flatten-js/interval-tree/-/interval-tree-1.0.19.tgz";
+        sha512 = "E+uCpmzAP6EL1L0VDligIg2oUnwbzhSMRXts8Ct7OQ+i+dFEgefExcKnTwGFa+MUZGYAIKHBoUWo/f/lhqc1Ew==";
+      };
+    };
     "@fluentui/date-time-utilities-8.5.2" = {
       name = "_at_fluentui_slash_date-time-utilities";
       packageName = "@fluentui/date-time-utilities";
@@ -20912,22 +20921,22 @@ let
         sha512 = "eyrF0jiFpY+3drT6383f1qhkbGsLSifNAjA61IUjZjmLCWjItY6LB9ft9YhoDgwfmclB2zhu51Lc7+95b8NRAg==";
       };
     };
-    "cdk8s-2.5.24" = {
+    "cdk8s-2.5.25" = {
       name = "cdk8s";
       packageName = "cdk8s";
-      version = "2.5.24";
+      version = "2.5.25";
       src = fetchurl {
-        url = "https://registry.npmjs.org/cdk8s/-/cdk8s-2.5.24.tgz";
-        sha512 = "Z0EmlEr3NNHI8E3VpjzrjJU1V+k4EjW3408ok0/HniTOlQMpIkBEvs293AFtgkbS+D0Qxov5bGCbMOchdwGbgQ==";
+        url = "https://registry.npmjs.org/cdk8s/-/cdk8s-2.5.25.tgz";
+        sha512 = "RFfK9KKykqv3oAtzfEz791Vi+nbvhxgQKCQIaimZ3x0sQMslT+OwmkrHxyGoG6cnZUVJStsyG3W75pG7yrPI3A==";
       };
     };
-    "cdk8s-plus-25-2.0.0-rc.20" = {
+    "cdk8s-plus-25-2.0.0-rc.21" = {
       name = "cdk8s-plus-25";
       packageName = "cdk8s-plus-25";
-      version = "2.0.0-rc.20";
+      version = "2.0.0-rc.21";
       src = fetchurl {
-        url = "https://registry.npmjs.org/cdk8s-plus-25/-/cdk8s-plus-25-2.0.0-rc.20.tgz";
-        sha512 = "9cLcFik+YcHhMQtWRhjy6gc9JRvYvlRAcU+BQqHIzAomuZqYQRGxC2H601E8cFkXLwsVz9yJKKSAtpMQsRcRzQ==";
+        url = "https://registry.npmjs.org/cdk8s-plus-25/-/cdk8s-plus-25-2.0.0-rc.21.tgz";
+        sha512 = "9Gtgu9NH34qNgt4468ciVdauLNDkzV/FteV6Lz6Wb0i5MQe9NuINvDssbf0byah+ihHUocodRx21teofIBkf+A==";
       };
     };
     "cdktf-0.13.1" = {
@@ -23657,13 +23666,13 @@ let
         sha512 = "xFxOwqIzR/e1k1gLiWEophSCMqXcwVHIH7akf7b/vxcUeGunlj3hvZaaqxwHsTgn+IndtkQJgSztIDWeumWJDQ==";
       };
     };
-    "constructs-10.1.136" = {
+    "constructs-10.1.137" = {
       name = "constructs";
       packageName = "constructs";
-      version = "10.1.136";
+      version = "10.1.137";
       src = fetchurl {
-        url = "https://registry.npmjs.org/constructs/-/constructs-10.1.136.tgz";
-        sha512 = "/4gE6pzTwUdsThf6VEcOaOJ00WeayNDsN+O1joSPWNa4OFqUSXxitoVaflspPpIEjt6QI3JGY8mjgHw2GQxSSg==";
+        url = "https://registry.npmjs.org/constructs/-/constructs-10.1.137.tgz";
+        sha512 = "jRuNdceHnCB1JRybA1QQL8ZPI704I6jvQmNgyhen3dvQPYfBkhbyNGVabnLPd5IDnnW4Q5y8XkYugLX2hwnLmg==";
       };
     };
     "consume-http-header-1.0.0" = {
@@ -36415,13 +36424,13 @@ let
         sha512 = "duDE+0aeKLFVrb9Kf28U84ZEHhHcvTjWIT6dJbIAQJWBaDoht0D4BK9EIhd94I3DtKRc1JCJb2+70y1lvP/hiA==";
       };
     };
-    "graphql-language-service-server-2.9.0" = {
+    "graphql-language-service-server-2.9.1" = {
       name = "graphql-language-service-server";
       packageName = "graphql-language-service-server";
-      version = "2.9.0";
+      version = "2.9.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/graphql-language-service-server/-/graphql-language-service-server-2.9.0.tgz";
-        sha512 = "atd5Jys2N3rRDXO10Mj94QZ+G7tSvOiwEwjZUigKQ7x67A2rCXlqleDz4vwr4RddTsXk/INdmklz6Ht9Bo7BRg==";
+        url = "https://registry.npmjs.org/graphql-language-service-server/-/graphql-language-service-server-2.9.1.tgz";
+        sha512 = "gcl81GASFgGw4h3t82/IppXRqTBKcQpnHsjjnRRqFp0D+pVJU5mXanAvOsQ9cxp+QjO91IfbfhsflCK0MvWwrw==";
       };
     };
     "graphql-language-service-types-1.8.7" = {
@@ -42725,13 +42734,13 @@ let
         sha512 = "iLfogMZ7tTP0g6iMGPHZOHCjn5+K4agb6oalFYbN8iUXVgf+DwKCOGTIN0TxNpy3YFvb4YhCWVENdYPDu/5Nvw==";
       };
     };
-    "jsii-srcmak-0.1.710" = {
+    "jsii-srcmak-0.1.711" = {
       name = "jsii-srcmak";
       packageName = "jsii-srcmak";
-      version = "0.1.710";
+      version = "0.1.711";
       src = fetchurl {
-        url = "https://registry.npmjs.org/jsii-srcmak/-/jsii-srcmak-0.1.710.tgz";
-        sha512 = "B6SoqvE96yINLEbF1ioVBS8t2NLwvQXT72kGssT1ik9jQ25+Uvn2yNSoB2n5oaoFZsSmMVw+exlGAYbWFekdqw==";
+        url = "https://registry.npmjs.org/jsii-srcmak/-/jsii-srcmak-0.1.711.tgz";
+        sha512 = "VqIqymndMrvoYdr8ek5ul99Qy5hdzLHEXiMJ7jGEnzvHTTwjOBes0TV+lvGeZIic9Xox0ZmzwcXLK6KfSj+KSg==";
       };
     };
     "json-bigint-1.0.0" = {
@@ -43085,13 +43094,13 @@ let
         sha512 = "YRZbUnyaJZLZUJSRi2G/MqahCyRv9n/ds+4oIetjDF3jWQA7AG7iSeKTiZiCNqtMZM7HDyt0e/W6lEnoGEmMGA==";
       };
     };
-    "json2jsii-0.3.159" = {
+    "json2jsii-0.3.160" = {
       name = "json2jsii";
       packageName = "json2jsii";
-      version = "0.3.159";
+      version = "0.3.160";
       src = fetchurl {
-        url = "https://registry.npmjs.org/json2jsii/-/json2jsii-0.3.159.tgz";
-        sha512 = "nEIjdAhhbzkinM3WBNVgL0p2IULdHfQNk3Erc4wOuyqzx1zq2iaGkL0Ad7n6K0fasi/jm7Z58wtBCD4jjWntxQ==";
+        url = "https://registry.npmjs.org/json2jsii/-/json2jsii-0.3.160.tgz";
+        sha512 = "QYZ0hGJuxBS9o+6Ojy6hNubimhB2s5CSpRV2Z/Llsn+GnTc/WlhVp2LQo8MxFQaBXv5hgRglSb7K+0amV9SsuQ==";
       };
     };
     "json3-3.2.6" = {
@@ -45128,6 +45137,15 @@ let
         sha512 = "qLRJvl9WqcVo5cbfGeOprflN9194hf9Azd9fHikeixaziWiV1WBObR8jWE4ShQ+dZVnptd6FP8fSNRJqtq4WgA==";
       };
     };
+    "ln-sync-4.0.4" = {
+      name = "ln-sync";
+      packageName = "ln-sync";
+      version = "4.0.4";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/ln-sync/-/ln-sync-4.0.4.tgz";
+        sha512 = "8ZJ239vnF+t3spwLTxVGr+YEq7qXLBsT/J6j2khCazGEiPz+C3O0Jo+vXGlU6+1omNphN+yl6qGkYAwJLioMDA==";
+      };
+    };
     "ln-telegram-4.0.0" = {
       name = "ln-telegram";
       packageName = "ln-telegram";
@@ -53077,6 +53095,15 @@ let
         sha512 = "3ShymTWOgqGyNlh5lMJAejLuIv3W1K3fbI5Ewc6YErZU3Sp0PqsNs8UIU1O8z5+KVl/Du5ag56Gza9vdorGEoA==";
       };
     };
+    "nrf-intel-hex-1.3.0" = {
+      name = "nrf-intel-hex";
+      packageName = "nrf-intel-hex";
+      version = "1.3.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/nrf-intel-hex/-/nrf-intel-hex-1.3.0.tgz";
+        sha512 = "oXwBJxX/0Jc4fe2Jxjv3Mw9/qw9JdToDLvJuozfVx+twpkc2oSUm8W/OODX6W4kmWOaYA11ORpGLfQ8BP7mndw==";
+      };
+    };
     "nssocket-0.6.0" = {
       name = "nssocket";
       packageName = "nssocket";
@@ -53402,6 +53429,15 @@ let
         sha512 = "OSuu/pU4ENM9kmREg0BdNrUDIl1heYa4mBZacJc+vVWz4GtAwu7jO8s4AIt2aGRUTqxykpWzI3Oqnsm13tTMDA==";
       };
     };
+    "object-hash-2.2.0" = {
+      name = "object-hash";
+      packageName = "object-hash";
+      version = "2.2.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/object-hash/-/object-hash-2.2.0.tgz";
+        sha512 = "gScRMn0bS5fH+IuwyIFgnh9zBdo4DV+6GhygmWM9HyNJSgS0hScp1f5vjtm7oIIOiT9trXrShAkLFSc2IqKNgw==";
+      };
+    };
     "object-hash-3.0.0" = {
       name = "object-hash";
       packageName = "object-hash";
@@ -55328,6 +55364,15 @@ let
         sha512 = "wKufqd+pds1xTm74OHeg1o55RStvbTlB37qdNHv5FpMCd+CwzENGWY1pTt1SZ73p/1qu/fBqNxMlkI9XLqw01Q==";
       };
     };
+    "paid-services-4.0.1" = {
+      name = "paid-services";
+      packageName = "paid-services";
+      version = "4.0.1";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/paid-services/-/paid-services-4.0.1.tgz";
+        sha512 = "6nKjcza/tlgZXH6iRzIfypsduOHHk5DQ/zvPc8VqB/5AubnBdEJrdmpr6ZsHWiGVZuHHbgng026+TV3n7ilSVw==";
+      };
+    };
     "pako-0.2.9" = {
       name = "pako";
       packageName = "pako";
@@ -80515,6 +80560,46 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
+  "@ansible/ansible-language-server" = nodeEnv.buildNodePackage {
+    name = "_at_ansible_slash_ansible-language-server";
+    packageName = "@ansible/ansible-language-server";
+    version = "1.0.1";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/@ansible/ansible-language-server/-/ansible-language-server-1.0.1.tgz";
+      sha512 = "oHfiFWbLNUsdKChDJiy7F3fpgdw92z5AYl50l0imtUsheas8S3b2cAPKR1Z7729frWRIQLCmY46zKe8rBAGRRw==";
+    };
+    dependencies = [
+      sources."@flatten-js/interval-tree-1.0.19"
+      sources."balanced-match-1.0.2"
+      sources."brace-expansion-2.0.1"
+      sources."fs.realpath-1.0.0"
+      sources."glob-8.0.3"
+      sources."inflight-1.0.6"
+      sources."inherits-2.0.4"
+      sources."ini-3.0.1"
+      sources."lodash-4.17.21"
+      sources."minimatch-5.1.0"
+      sources."once-1.4.0"
+      sources."uuid-8.3.2"
+      sources."vscode-jsonrpc-6.0.0"
+      sources."vscode-languageserver-7.0.0"
+      sources."vscode-languageserver-protocol-3.16.0"
+      sources."vscode-languageserver-textdocument-1.0.7"
+      sources."vscode-languageserver-types-3.16.0"
+      sources."vscode-uri-3.0.6"
+      sources."wrappy-1.0.2"
+      sources."yaml-1.10.2"
+    ];
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "Ansible language server";
+      homepage = "https://github.com/ansible/ansible-language-server#readme";
+      license = "MIT";
+    };
+    production = true;
+    bypassCache = true;
+    reconstructLock = true;
+  };
   "@antfu/ni" = nodeEnv.buildNodePackage {
     name = "_at_antfu_slash_ni";
     packageName = "@antfu/ni";
@@ -85221,7 +85306,7 @@ in
       sha512 = "c/QKPdC09bYkW22m/boXkLaiz10z0Z2WHZO7zEeNdfSduqyWINZhKc6hVQU3Vk0NXW7BJAd7zWmcUrC8L9TuAA==";
     };
     dependencies = [
-      sources."@achrinza/node-ipc-9.2.5"
+      sources."@achrinza/node-ipc-9.2.6"
       sources."@akryum/winattr-3.0.0"
       sources."@ampproject/remapping-2.2.0"
       (sources."@apollo/protobufjs-1.2.6" // {
@@ -88230,10 +88315,10 @@ in
   balanceofsatoshis = nodeEnv.buildNodePackage {
     name = "balanceofsatoshis";
     packageName = "balanceofsatoshis";
-    version = "13.1.6";
+    version = "13.1.7";
     src = fetchurl {
-      url = "https://registry.npmjs.org/balanceofsatoshis/-/balanceofsatoshis-13.1.6.tgz";
-      sha512 = "jfNaXhQdt3LsxXKIAk1eL7PzSRvFt3ynuBBgOgVyNHDjbBJeYh7tWMkUG2/gQL/dbL9AHe+dGHLbMPX5Il8DTw==";
+      url = "https://registry.npmjs.org/balanceofsatoshis/-/balanceofsatoshis-13.1.7.tgz";
+      sha512 = "HyphAJyvY6od+Fxi8MwRiYA2bHDDvE8W9PyKgHLS0WGaGYfyerUhv2k3W5rG8BAoFU1IGbt4lpfb4bNqjf9oDA==";
     };
     dependencies = [
       (sources."@alexbosworth/caporal-1.4.4" // {
@@ -88427,8 +88512,16 @@ in
       sources."get-intrinsic-1.1.3"
       (sources."goldengate-11.4.0" // {
         dependencies = [
+          sources."@types/node-18.7.14"
           sources."ecpair-2.0.1"
           sources."ln-service-53.23.0"
+          (sources."ln-sync-3.14.0" // {
+            dependencies = [
+              sources."@grpc/grpc-js-1.6.11"
+              sources."lightning-5.20.2"
+              sources."ln-service-53.22.0"
+            ];
+          })
         ];
       })
       (sources."grammy-1.11.2" // {
@@ -88538,15 +88631,7 @@ in
           sources."ws-8.9.0"
         ];
       })
-      (sources."ln-sync-3.14.0" // {
-        dependencies = [
-          sources."@grpc/grpc-js-1.6.11"
-          sources."@types/node-18.7.14"
-          sources."ecpair-2.0.1"
-          sources."lightning-5.20.2"
-          sources."ln-service-53.22.0"
-        ];
-      })
+      sources."ln-sync-4.0.4"
       (sources."ln-telegram-4.0.0" // {
         dependencies = [
           sources."@grpc/grpc-js-1.7.1"
@@ -88554,9 +88639,37 @@ in
           sources."@types/express-4.17.14"
           sources."@types/node-18.8.4"
           sources."body-parser-1.20.1"
+          sources."ecpair-2.0.1"
           sources."express-4.18.2"
           sources."lightning-6.2.3"
           sources."ln-service-54.2.2"
+          (sources."ln-sync-3.14.0" // {
+            dependencies = [
+              sources."@grpc/grpc-js-1.6.11"
+              sources."@grpc/proto-loader-0.7.2"
+              sources."@types/express-4.17.13"
+              sources."@types/node-18.7.14"
+              sources."body-parser-1.20.0"
+              sources."express-4.18.1"
+              sources."lightning-5.20.2"
+              sources."ln-service-53.22.0"
+              sources."qs-6.10.3"
+              sources."type-fest-2.19.0"
+              sources."ws-8.8.1"
+            ];
+          })
+          (sources."paid-services-4.0.0" // {
+            dependencies = [
+              sources."@types/node-18.8.1"
+              sources."body-parser-1.20.0"
+              sources."ecpair-2.1.0"
+              sources."express-4.18.1"
+              sources."lightning-6.2.0"
+              sources."ln-service-54.2.0"
+              sources."qs-6.10.3"
+              sources."type-fest-3.0.0"
+            ];
+          })
           sources."qs-6.11.0"
           sources."safe-buffer-5.2.1"
           sources."type-fest-3.1.0"
@@ -88629,18 +88742,7 @@ in
       sources."os-shim-0.1.3"
       sources."os-tmpdir-1.0.2"
       sources."p2tr-1.3.2"
-      (sources."paid-services-4.0.0" // {
-        dependencies = [
-          sources."@grpc/grpc-js-1.7.1"
-          sources."@grpc/proto-loader-0.7.3"
-          sources."@types/express-4.17.14"
-          sources."@types/node-18.8.1"
-          sources."lightning-6.2.0"
-          sources."ln-service-54.2.0"
-          sources."type-fest-3.0.0"
-          sources."ws-8.9.0"
-        ];
-      })
+      sources."paid-services-4.0.1"
       sources."parseurl-1.3.3"
       sources."path-to-regexp-0.1.7"
       sources."pinkie-2.0.4"
@@ -91102,10 +91204,10 @@ in
   cdk8s-cli = nodeEnv.buildNodePackage {
     name = "cdk8s-cli";
     packageName = "cdk8s-cli";
-    version = "2.1.23";
+    version = "2.1.24";
     src = fetchurl {
-      url = "https://registry.npmjs.org/cdk8s-cli/-/cdk8s-cli-2.1.23.tgz";
-      sha512 = "exftQ0AUyoZREBVi5rAuCC2QbmtH3OtugY9Ckj4aZ0J0gxzLCw8vpH73mnxOVlar5JjfONQtH3kkTU4KKUU9rQ==";
+      url = "https://registry.npmjs.org/cdk8s-cli/-/cdk8s-cli-2.1.24.tgz";
+      sha512 = "MJ8WcIqXGBraAX6umbk0eKQsO8YhVNKco0fA1TzzFi+BTeygRNeMY/wZpFxxpx0JUrKHKPw2gXeg32Y2MRS8wg==";
     };
     dependencies = [
       sources."@jsii/check-node-1.70.0"
@@ -91123,8 +91225,8 @@ in
       sources."braces-3.0.2"
       sources."camelcase-6.3.0"
       sources."case-1.6.3"
-      sources."cdk8s-2.5.24"
-      sources."cdk8s-plus-25-2.0.0-rc.20"
+      sources."cdk8s-2.5.25"
+      sources."cdk8s-plus-25-2.0.0-rc.21"
       sources."chalk-4.1.2"
       sources."cliui-7.0.4"
       sources."clone-2.1.2"
@@ -91137,7 +91239,7 @@ in
       sources."color-name-1.1.4"
       sources."colors-1.4.0"
       sources."commonmark-0.30.0"
-      sources."constructs-10.1.136"
+      sources."constructs-10.1.137"
       sources."date-format-4.0.14"
       sources."debug-4.3.4"
       sources."decamelize-5.0.1"
@@ -91191,14 +91293,14 @@ in
           sources."yargs-16.2.0"
         ];
       })
-      (sources."jsii-srcmak-0.1.710" // {
+      (sources."jsii-srcmak-0.1.711" // {
         dependencies = [
           sources."fs-extra-9.1.0"
         ];
       })
       sources."json-schema-0.4.0"
       sources."json-schema-traverse-1.0.0"
-      sources."json2jsii-0.3.159"
+      sources."json2jsii-0.3.160"
       sources."jsonfile-6.1.0"
       sources."locate-path-5.0.0"
       sources."lodash.truncate-4.4.2"
@@ -91373,7 +91475,7 @@ in
       sources."combined-stream-1.0.8"
       sources."commonmark-0.30.0"
       sources."concat-map-0.0.1"
-      sources."constructs-10.1.136"
+      sources."constructs-10.1.137"
       sources."convert-to-spaces-1.0.2"
       sources."cookie-0.4.2"
       sources."cross-spawn-7.0.3"
@@ -91505,7 +91607,7 @@ in
           sources."yargs-parser-20.2.9"
         ];
       })
-      (sources."jsii-srcmak-0.1.710" // {
+      (sources."jsii-srcmak-0.1.711" // {
         dependencies = [
           sources."fs-extra-9.1.0"
           sources."jsonfile-6.1.0"
@@ -96974,10 +97076,10 @@ in
   elasticdump = nodeEnv.buildNodePackage {
     name = "elasticdump";
     packageName = "elasticdump";
-    version = "6.92.0";
+    version = "6.92.1";
     src = fetchurl {
-      url = "https://registry.npmjs.org/elasticdump/-/elasticdump-6.92.0.tgz";
-      sha512 = "i1UYXYujm8tRhh5rEyssShTm3Rf30H+JJZ6m+udcZrZ0hcIJbILgU+ncKnBlNBQ3XVZVESeqMdzT15A/VE/xPA==";
+      url = "https://registry.npmjs.org/elasticdump/-/elasticdump-6.92.1.tgz";
+      sha512 = "TrPHQ0rHsRbOfl4rWydGJ1vM+0KzZCkHylDpG9rowP9osEq/Q/DXCGCWjJ3u+COpNnGjFhcjXttzk+0hx3beMQ==";
     };
     dependencies = [
       sources."@fast-csv/format-4.3.5"
@@ -110459,10 +110561,10 @@ in
   graphql-language-service-cli = nodeEnv.buildNodePackage {
     name = "graphql-language-service-cli";
     packageName = "graphql-language-service-cli";
-    version = "3.3.10";
+    version = "3.3.11";
     src = fetchurl {
-      url = "https://registry.npmjs.org/graphql-language-service-cli/-/graphql-language-service-cli-3.3.10.tgz";
-      sha512 = "sFLUSJ9EAG5B95gmRboIpQB0scicqviYUc5bguEjUPlz/K/6jYnWfyFipisSJDa/gBXd+EqKEqf/GrzklZJS/w==";
+      url = "https://registry.npmjs.org/graphql-language-service-cli/-/graphql-language-service-cli-3.3.11.tgz";
+      sha512 = "slmNNw6eENqjm9Jd3e2EJg7xQYxriO1hz37N1a++k+exyKv81aKLkwIVV8YxjCDbFzh6pbuqUs/6j2R4cyC+zA==";
     };
     dependencies = [
       sources."@ardatan/sync-fetch-0.0.1"
@@ -110558,7 +110660,7 @@ in
         ];
       })
       sources."graphql-language-service-5.1.0"
-      sources."graphql-language-service-server-2.9.0"
+      sources."graphql-language-service-server-2.9.1"
       sources."graphql-ws-5.11.2"
       sources."has-flag-3.0.0"
       sources."iconv-lite-0.6.3"
