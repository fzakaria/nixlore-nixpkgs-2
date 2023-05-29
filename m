From: "Pavel Anpin" <pavel@anpin.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] codeium: init at 1.2.40
Date: Mon, 29 May 2023 14:51:45 +0000
Message-ID: <234808.patch.e521b200b62c@nixpkgs.nixlore.dev>
In-Reply-To: <234808@nixpkgs.nixlore.dev>
References: <234808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234808/commits/e521b200b62c8e1045bc0433803602f05e6a7915
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/plugins/plugins.json    | 30 +++++++-
 .../jetbrains/plugins/specialPlugins.nix      | 11 ++-
 pkgs/development/tools/codeium/default.nix    | 69 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 110 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/tools/codeium/default.nix

diff --git a/pkgs/applications/editors/jetbrains/plugins/plugins.json b/pkgs/applications/editors/jetbrains/plugins/plugins.json
index 1b0f0472dd40..3b75b7c26409 100644
--- a/pkgs/applications/editors/jetbrains/plugins/plugins.json
+++ b/pkgs/applications/editors/jetbrains/plugins/plugins.json
@@ -405,6 +405,33 @@
         "232.8660.197": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip"
       },
       "name": "netbeans-6-5-keymap"
+    },
+    "20540": {
+      "compatible": [
+        "clion",
+        "datagrip",
+        "goland",
+        "idea-community",
+        "idea-ultimate",
+        "mps",
+        "phpstorm",
+        "pycharm-community",
+        "pycharm-professional",
+        "rider",
+        "ruby-mine",
+        "webstorm"
+      ],
+      "builds": {
+        "223.8836.1185": "https://plugins.jetbrains.com/files/20540/351195/codeium-1.2.40.zip",
+        "231.9011.31": "https://plugins.jetbrains.com/files/20540/351195/codeium-1.2.40.zip",
+        "231.9011.34": "https://plugins.jetbrains.com/files/20540/351195/codeium-1.2.40.zip",
+        "231.9011.35": "https://plugins.jetbrains.com/files/20540/351195/codeium-1.2.40.zip",
+        "231.9011.38": "https://plugins.jetbrains.com/files/20540/351195/codeium-1.2.40.zip",
+        "231.9011.39": "https://plugins.jetbrains.com/files/20540/351195/codeium-1.2.40.zip",
+        "231.9011.41": "https://plugins.jetbrains.com/files/20540/351195/codeium-1.2.40.zip",
+        "231.9161.38": "https://plugins.jetbrains.com/files/20540/351195/codeium-1.2.40.zip"
+      },
+      "name": "codeium-ai-autocomplete-for-python-js-ts-java-go-and-more"
     }
   },
   "files": {
@@ -439,6 +466,7 @@
     "https://plugins.jetbrains.com/files/8182/367438/intellij-rust-0.4.199.5415-232.zip": "sha256-qa7R+YfVWu/x5p8t28tDtRtMH6dZCGZzMXycpK+epQo=",
     "https://plugins.jetbrains.com/files/8554/365482/featuresTrainer-232.8660.129.zip": "sha256-SCxqar6a7Q6sOFuZWNXtLRiSd7/34ydhWpL8groKT0U=",
     "https://plugins.jetbrains.com/files/8607/318851/NixIDEA-0.4.0.9.zip": "sha256-byShwSfnAG8kXhoNu7CfOwvy4Viav784NT0UmzKY6hQ=",
-    "https://plugins.jetbrains.com/files/9568/366117/go-plugin-232.8660.142.zip": "sha256-MPeTPoSUvfjwdWifKxlYHmmVNr+nOD22Hp4srRQbG/o="
+    "https://plugins.jetbrains.com/files/9568/366117/go-plugin-232.8660.142.zip": "sha256-MPeTPoSUvfjwdWifKxlYHmmVNr+nOD22Hp4srRQbG/o=",
+    "https://plugins.jetbrains.com/files/20540/351195/codeium-1.2.40.zip": "sha256-B5WuaZJWoXhQk4CBRFOGt6yF7C6beLhvcGkMwLAoZL4="
   }
 }
diff --git a/pkgs/applications/editors/jetbrains/plugins/specialPlugins.nix b/pkgs/applications/editors/jetbrains/plugins/specialPlugins.nix
index 5d04debc7b08..4090c7309ce6 100644
--- a/pkgs/applications/editors/jetbrains/plugins/specialPlugins.nix
+++ b/pkgs/applications/editors/jetbrains/plugins/specialPlugins.nix
@@ -1,4 +1,4 @@
-{ delve, autoPatchelfHook, stdenv, lib, glibc, gcc-unwrapped }:
+{ delve, autoPatchelfHook, stdenv, lib, glibc, gcc-unwrapped, codeium }:
 # This is a list of plugins that need special treatment. For example, the go plugin (id is 9568) comes with delve, a
 # debugger, but that needs various linking fixes. The changes here replace it with the system one.
 {
@@ -60,4 +60,13 @@
       fix_offset PRELUDE_POSITION
     '';
   };
+  "20540" = {
+    nativeBuildInputs = [ autoPatchelfHook ];
+    buildInputs = [ stdenv.cc.cc.lib codeium ];
+    postInstall = ''
+      mkdir -p $out/bin
+      ln -s ${codeium}/bin/codeium_language_server $out/bin/language_server_linux_x64
+    '';
+  };
 }
+
diff --git a/pkgs/development/tools/codeium/default.nix b/pkgs/development/tools/codeium/default.nix
new file mode 100644
index 000000000000..cae959297fc3
--- /dev/null
+++ b/pkgs/development/tools/codeium/default.nix
@@ -0,0 +1,69 @@
+{ stdenv, lib, fetchurl, gzip, autoPatchelfHook }:
+let
+
+  inherit (stdenv.hostPlatform) system;
+  throwSystem = throw "Unsupported system: ${system}";
+  pname = "codeium";
+  version = "1.2.40";
+  bin = "$out/bin/codeium_language_server";
+  name = "${pname}-${version}.gz";
+  srcs = {
+    x86_64-linux =  fetchurl {
+      inherit name;
+      url = "https://github.com/Exafunction/codeium/releases/download/language-server-v${version}/language_server_linux_x64.gz";
+      hash = "sha256-86IK46teZDksP6ko1E24uf2EH7rwYJV110udGUGf7Bg=";
+    };
+    aarch64-linux =  fetchurl {
+      inherit name;
+      url = "https://github.com/Exafunction/codeium/releases/download/language-server-v${version}/language_server_linux_arm.gz";
+      hash = "";
+    };
+    x86_64-darwin =  fetchurl {
+      inherit name;
+      url = "https://github.com/Exafunction/codeium/releases/download/language-server-v${version}/language_server_macos_x64.gz";
+      hash = "";
+    };
+    aarch64-darwin =  fetchurl {
+      inherit name;
+      url = "https://github.com/Exafunction/codeium/releases/download/language-server-v${version}/language_server_macos_arm.gz";
+      hash = "";
+    };
+  };
+in stdenv.mkDerivation rec {
+  inherit pname version;
+  src = srcs.${system} or throwSystem;
+
+  nativeBuildInputs = [ gzip autoPatchelfHook ];
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    gzip -dc $src > ${bin}
+    chmod +x ${bin}
+    runHook postInstall
+  '';
+
+  meta = rec {
+    description = "Codeium language server";
+    longDescription = ''
+      Codeium proprietary language server, patched for Nix(OS) compatibility.
+      bin/language_server_x must be symlinked into the plugin directory, replacing the existing binary.
+      For example:
+      ```shell
+      ln -s /run/current-system/sw/bin/codeium_language_server ~/.local/share/JetBrains/Rider2023.1/codeium/f1c80c965ed51164cc8af59131e9a4d4fc13f878/language_server_linux_x64
+      ```
+    '';
+    homepage = "https://codeium.com/";
+    downloadPage = homepage;
+    changelog = homepage;
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ anpin ];
+    mainProgram = "codeium";
+    platforms = [ "aarch64-darwin" "aarch64-linux" "x86_64-linux" "x86_64-darwin" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c17c195aa1e1..2816ffd62715 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26127,6 +26127,8 @@ with pkgs;
 
   cockpit = callPackage ../servers/monitoring/cockpit { };
 
+  codeium = callPackage ../development/tools/codeium { };
+
   codeowners = callPackage ../development/tools/codeowners { };
 
   couchdb3 = callPackage ../servers/http/couchdb/3.nix { };
