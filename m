From: "Jiuyang Liu" <liu@jiuyang.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prepare aarch64 jetbrain tools
Date: Sat, 19 Aug 2023 10:37:44 +0000
Message-ID: <250161.patch.2a40885276d9@nixpkgs.nixlore.dev>
In-Reply-To: <250161@nixpkgs.nixlore.dev>
References: <250161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250161/commits/2a40885276d9a88a6c0225c153b0ecf8fcf8d7d1
X-GitHub-Login: sequencer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/default.nix             |   2 +-
 .../editors/jetbrains/plugins/plugins.json    |  46 ++++---
 .../jetbrains/plugins/specialPlugins.nix      |   3 +-
 .../editors/jetbrains/versions.json           | 117 +++++++++++++++++-
 4 files changed, 151 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 91b803babdab..a46225828f7c 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -27,7 +27,7 @@ let
   inherit (stdenv.hostPlatform) system;
 
   versions = builtins.fromJSON (lib.readFile (./versions.json));
-  versionKey = if stdenv.isLinux then "linux" else system;
+  versionKey = system;
   products = versions.${versionKey} or (throw "Unsupported system: ${system}");
 
   package = if stdenv.isDarwin then ./darwin.nix else ./linux.nix;
diff --git a/pkgs/applications/editors/jetbrains/plugins/plugins.json b/pkgs/applications/editors/jetbrains/plugins/plugins.json
index 3fa5d012ee96..04cd70dc1a37 100644
--- a/pkgs/applications/editors/jetbrains/plugins/plugins.json
+++ b/pkgs/applications/editors/jetbrains/plugins/plugins.json
@@ -38,11 +38,28 @@
     },
     "6954": {
       "compatible": [
+        "clion",
+        "datagrip",
+        "goland",
         "idea-community",
-        "idea-ultimate"
+        "idea-ultimate",
+        "mps",
+        "phpstorm",
+        "pycharm-community",
+        "pycharm-professional",
+        "rider",
+        "ruby-mine",
+        "webstorm"
       ],
       "builds": {
-        "232.8660.185": null
+        "223.8836.1185": "https://plugins.jetbrains.com/files/6954/357004/kotlin-plugin-223-1.9.0-release-358-IJ8836.35.zip",
+        "232.8660.111": null,
+        "232.8660.143": null,
+        "232.8660.185": null,
+        "232.8660.186": null,
+        "232.8660.197": null,
+        "232.8660.205": null,
+        "232.8660.212": null
       },
       "name": "kotlin"
     },
@@ -79,8 +96,8 @@
         "phpstorm"
       ],
       "builds": {
-        "232.8660.185": "https://plugins.jetbrains.com/files/7219/355564/Symfony_Plugin-2022.1.253.zip",
-        "232.8660.205": "https://plugins.jetbrains.com/files/7219/355564/Symfony_Plugin-2022.1.253.zip"
+        "232.8660.185": "https://plugins.jetbrains.com/files/7219/376592/Symfony_Plugin-2022.1.254.zip",
+        "232.8660.205": "https://plugins.jetbrains.com/files/7219/376592/Symfony_Plugin-2022.1.254.zip"
       },
       "name": "symfony-support"
     },
@@ -368,14 +385,14 @@
         "webstorm"
       ],
       "builds": {
-        "223.8836.1185": "https://plugins.jetbrains.com/files/17718/373346/github-copilot-intellij-1.2.18.2908.zip",
-        "232.8660.111": "https://plugins.jetbrains.com/files/17718/373346/github-copilot-intellij-1.2.18.2908.zip",
-        "232.8660.143": "https://plugins.jetbrains.com/files/17718/373346/github-copilot-intellij-1.2.18.2908.zip",
-        "232.8660.185": "https://plugins.jetbrains.com/files/17718/373346/github-copilot-intellij-1.2.18.2908.zip",
-        "232.8660.186": "https://plugins.jetbrains.com/files/17718/373346/github-copilot-intellij-1.2.18.2908.zip",
-        "232.8660.197": "https://plugins.jetbrains.com/files/17718/373346/github-copilot-intellij-1.2.18.2908.zip",
-        "232.8660.205": "https://plugins.jetbrains.com/files/17718/373346/github-copilot-intellij-1.2.18.2908.zip",
-        "232.8660.212": "https://plugins.jetbrains.com/files/17718/373346/github-copilot-intellij-1.2.18.2908.zip"
+        "223.8836.1185": "https://plugins.jetbrains.com/files/17718/377609/github-copilot-intellij-1.2.21.2995.zip",
+        "232.8660.111": "https://plugins.jetbrains.com/files/17718/377609/github-copilot-intellij-1.2.21.2995.zip",
+        "232.8660.143": "https://plugins.jetbrains.com/files/17718/377609/github-copilot-intellij-1.2.21.2995.zip",
+        "232.8660.185": "https://plugins.jetbrains.com/files/17718/377609/github-copilot-intellij-1.2.21.2995.zip",
+        "232.8660.186": "https://plugins.jetbrains.com/files/17718/377609/github-copilot-intellij-1.2.21.2995.zip",
+        "232.8660.197": "https://plugins.jetbrains.com/files/17718/377609/github-copilot-intellij-1.2.21.2995.zip",
+        "232.8660.205": "https://plugins.jetbrains.com/files/17718/377609/github-copilot-intellij-1.2.21.2995.zip",
+        "232.8660.212": "https://plugins.jetbrains.com/files/17718/377609/github-copilot-intellij-1.2.21.2995.zip"
       },
       "name": "github-copilot"
     },
@@ -419,11 +436,12 @@
     "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar": "sha256-eXInfAqY3yEZRXCAuv3KGldM1pNKEioNwPB0rIGgJFw=",
     "https://plugins.jetbrains.com/files/164/275091/IdeaVim-2.1.0.zip": "sha256-2dM/r79XT+1MHDeRAUnZw6WO3dmw7MZfx9alHmBqMk0=",
     "https://plugins.jetbrains.com/files/164/369533/IdeaVim-2.4.1-signed.zip": "sha256-dI+Oh6Z+OuqiS8yJI/PbelZdg2YCmoGw9NGotvKc0no=",
-    "https://plugins.jetbrains.com/files/17718/373346/github-copilot-intellij-1.2.18.2908.zip": "sha256-pSbM2BkXrWdEVedLIh89sQ1FDnlgO+saXyZsfkI2qYA=",
+    "https://plugins.jetbrains.com/files/17718/377609/github-copilot-intellij-1.2.21.2995.zip": "sha256-jbnhHbEz78dhOH24VyuJRYLAMIiiqdViQlAELg3wypg=",
     "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip": "sha256-KrzZTKZMQqoEMw+vDUv2jjs0EX0leaPBkU8H/ecq/oI=",
     "https://plugins.jetbrains.com/files/631/368891/python-232.8660.185.zip": "sha256-SqHA6I+mJeBH/Gjos+OiTayClesl5YBLqHvXIVL5o9k=",
+    "https://plugins.jetbrains.com/files/6954/357004/kotlin-plugin-223-1.9.0-release-358-IJ8836.35.zip": "sha256-lwqj32/9MyjPlnPNMPvJHYi8YLSU6swJMxYLPjsfbSk=",
     "https://plugins.jetbrains.com/files/6981/370741/ini-232.8660.205.zip": "sha256-qxTbWKdYSb4b6CRDKup7rL8EO2qZLM9bctMlTDHfrBk=",
-    "https://plugins.jetbrains.com/files/7219/355564/Symfony_Plugin-2022.1.253.zip": "sha256-vE+fobPbtWlaSHGTLlbDcC6NkaJiA4Qp50h8flXHaJc=",
+    "https://plugins.jetbrains.com/files/7219/376592/Symfony_Plugin-2022.1.254.zip": "sha256-6JarHJ+VrvkkbUswfPI74dRxSI0RkEWhEKbxpEl1XHI=",
     "https://plugins.jetbrains.com/files/7320/346181/PHP_Annotations-9.4.0.zip": "sha256-hT5K4w4lhvNwDzDMDSvsIDGj9lyaRqglfOhlbNdqpWs=",
     "https://plugins.jetbrains.com/files/7322/368904/python-ce-232.8660.185.zip": "sha256-MD2HNM9ltLK/0KKB6Ly1qu3J8B8QD/8t0FjWEcalIkE=",
     "https://plugins.jetbrains.com/files/8182/329558/intellij-rust-0.4.194.5382-223.zip": "sha256-AgaKH4ZaxLhumk1P9BVJGpvluKnpYIulCDIRQpaWlKA=",
diff --git a/pkgs/applications/editors/jetbrains/plugins/specialPlugins.nix b/pkgs/applications/editors/jetbrains/plugins/specialPlugins.nix
index 5d04debc7b08..3461428f60bd 100644
--- a/pkgs/applications/editors/jetbrains/plugins/specialPlugins.nix
+++ b/pkgs/applications/editors/jetbrains/plugins/specialPlugins.nix
@@ -28,7 +28,8 @@
     buildPhase =
       let
         arch = (if stdenv.isLinux then "linux" else "mac") + (if stdenv.isAarch64 then "arm" else "");
-      in ''
+      in
+      ''
         runHook preBuild
         ln -sf ${delve}/bin/dlv lib/dlv/${arch}/dlv
         runHook postBuild
diff --git a/pkgs/applications/editors/jetbrains/versions.json b/pkgs/applications/editors/jetbrains/versions.json
index ee11932fbd5b..74bbc30cbf4d 100644
--- a/pkgs/applications/editors/jetbrains/versions.json
+++ b/pkgs/applications/editors/jetbrains/versions.json
@@ -1,5 +1,5 @@
 {
-  "linux": {
+  "x86_64-linux": {
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.tar.gz",
@@ -114,6 +114,121 @@
       "build_number": "232.8660.143"
     }
   },
+  "aarch64-linux": {
+    "clion": {
+      "update-channel": "CLion RELEASE",
+      "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.tar.gz",
+      "version": "2023.2",
+      "sha256": "3088fe06e75af6f1bc2374843360a9b7242684802727aa3ce9900063d4dd9b4b",
+      "url": "https://download.jetbrains.com/cpp/CLion-2023.2-aarch64.tar.gz",
+      "build_number": "232.8660.186"
+    },
+    "datagrip": {
+      "update-channel": "DataGrip RELEASE",
+      "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.tar.gz",
+      "version": "2023.2",
+      "sha256": "65c01cc877bb2f9162520fe190560ef3b88dcc171e76c03f0c83206b4938f066",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2023.2-aarch64.tar.gz",
+      "build_number": "232.8660.111"
+    },
+    "dataspell": {
+      "update-channel": "DataSpell RELEASE",
+      "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.tar.gz",
+      "version": "2023.2",
+      "sha256": "43bd591c640a08c93c9b201a408601f1ec8f8163c8d1cda0ffccfed5cbd37f26",
+      "url": "https://download.jetbrains.com/python/dataspell-2023.2-aarch64.tar.gz",
+      "build_number": "232.8660.202"
+    },
+    "gateway": {
+      "update-channel": "Gateway RELEASE",
+      "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.tar.gz",
+      "version": "2023.2",
+      "sha256": "8b4064670f42d1812cf44068dd989d518b46fd04a8bd4b6b5e8f84e9a44f58b2",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2023.2.tar.gz",
+      "build_number": "232.8660.185"
+    },
+    "goland": {
+      "update-channel": "GoLand RELEASE",
+      "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.tar.gz",
+      "version": "2023.2",
+      "sha256": "5b8622498df0a3ca30ec6b053a0f4b10831d6da979907fb869322aecd96e861b",
+      "url": "https://download.jetbrains.com/go/goland-2023.2-aarch64.tar.gz",
+      "build_number": "232.8660.185"
+    },
+    "idea-community": {
+      "update-channel": "IntelliJ IDEA RELEASE",
+      "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.tar.gz",
+      "version": "2023.2",
+      "sha256": "aa4c5c7c940858e8ecc2420708de1ec40fa38c9cc78496b51a6b35886b1a8333",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2023.2-aarch64.tar.gz",
+      "build_number": "232.8660.185"
+    },
+    "idea-ultimate": {
+      "update-channel": "IntelliJ IDEA RELEASE",
+      "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.tar.gz",
+      "version": "2023.2",
+      "sha256": "2bd1142fa91ff36c913fa1f8d57094d233c523dc66f5034d2c7335257077aaee",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2023.2-aarch64.tar.gz",
+      "build_number": "232.8660.185"
+    },
+    "mps": {
+      "update-channel": "MPS RELEASE",
+      "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}-aarch64.tar.gz",
+      "version": "2022.3",
+      "sha256": "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",
+      "url": "https://download.jetbrains.com/mps/2022.3/MPS-2022.3-aarch64.tar.gz",
+      "build_number": "223.8836.1185"
+    },
+    "phpstorm": {
+      "update-channel": "PhpStorm RELEASE",
+      "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.tar.gz",
+      "version": "2023.2",
+      "build_number": "232.8660.205",
+      "sha256": "2c589d0880af69ac8816c2363484fcf2b9d8b9d886b1f0a5cdc708aed0c2ae2a",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2023.2-aarch64.tar.gz",
+      "version-major-minor": "2022.3"
+    },
+    "pycharm-community": {
+      "update-channel": "PyCharm RELEASE",
+      "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.tar.gz",
+      "version": "2023.2",
+      "sha256": "a8d45df364e34e948234431c38c4553402cd61cea9c8b2c72e32d2d605db931b",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2023.2-aarch64.tar.gz",
+      "build_number": "232.8660.197"
+    },
+    "pycharm-professional": {
+      "update-channel": "PyCharm RELEASE",
+      "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.tar.gz",
+      "version": "2023.2",
+      "sha256": "533916df23c39ac06df41bb98b7611b707492e51e5ad4b4a9aab8a7391edd9f2",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2023.2-aarch64.tar.gz",
+      "build_number": "232.8660.197"
+    },
+    "rider": {
+      "update-channel": "Rider RELEASE",
+      "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.tar.gz",
+      "version": "2023.2",
+      "sha256": "5cf6f3779eb19874021a87c97ecd4401ecc823c3830f25b73e10331b38397a17",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2023.2-aarch64.tar.gz",
+      "build_number": "232.8660.212"
+    },
+    "ruby-mine": {
+      "update-channel": "RubyMine RELEASE",
+      "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.tar.gz",
+      "version": "2023.2",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2023.2-aarch64.tar.gz",
+      "sha256": "6b392a66d29198c6d4e6fa84bbb1e8744bab1a9d768d87424664d97fedca42e4",
+      "build_number": "232.8660.186"
+    },
+    "webstorm": {
+      "update-channel": "WebStorm RELEASE",
+      "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.tar.gz",
+      "version": "2023.2",
+      "sha256": "e8d861c89500b6cd272e9a56710b0e3dc9952cc0cddab490e30d748b164219a5",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2023.2-aarch64.tar.gz",
+      "build_number": "232.8660.143"
+    }
+  },
   "x86_64-darwin": {
     "clion": {
       "update-channel": "CLion RELEASE",
