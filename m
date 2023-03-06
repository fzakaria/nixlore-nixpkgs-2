From: "Raymen Scholten" <raymenscholten@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains-clion/rider-eap: init at 2023.1-EAP7
Date: Mon, 06 Mar 2023 23:30:29 +0000
Message-ID: <219902.patch.43453825e13d@nixpkgs.nixlore.dev>
In-Reply-To: <219902@nixpkgs.nixlore.dev>
References: <219902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219902/commits/43453825e13db79f167c229222bdcbd38eb5872c
X-GitHub-Login: raymens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/default.nix             | 30 +++++++++++-
 .../editors/jetbrains/versions.json           | 48 +++++++++++++++++++
 2 files changed, 76 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index c04e215b9908..b2f1f1b40496 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -54,7 +54,7 @@ let
       dontAutoPatchelf = true;
       postFixup = (attrs.postFixup or "") + lib.optionalString (stdenv.isLinux) ''
         (
-          cd $out/clion
+          cd $out/${pname}
           # bundled cmake does not find libc
           rm -rf bin/cmake/linux
           ln -s ${cmake} bin/cmake/linux
@@ -69,7 +69,7 @@ let
 
           autoPatchelf $PWD/bin
 
-          wrapProgram $out/bin/clion \
+          wrapProgram $out/bin/${pname} \
             --set CL_JDK "${jdk}"
         )
       '';
@@ -305,6 +305,19 @@ in
     update-channel = products.clion.update-channel;
   };
 
+  clion-eap = buildClion rec {
+    pname = "clion-eap";
+    version = products.clion-eap.version;
+    description  = "C/C++ IDE. New. Intelligent. Cross-platform";
+    license = lib.licenses.unfree;
+    src = fetchurl {
+      url = products.clion-eap.url;
+      sha256 = products.clion-eap.sha256;
+    };
+    wmClass = "jetbrains-clion-eap";
+    update-channel = products.clion-eap.update-channel;
+  };
+
   datagrip = buildDataGrip rec {
     pname = "datagrip";
     version = products.datagrip.version;
@@ -441,6 +454,19 @@ in
     update-channel = products.rider.update-channel;
   };
 
+  rider-eap = buildRider rec {
+    pname = "rider-eap";
+    version = products.rider-eap.version;
+    description = "A cross-platform .NET IDE based on the IntelliJ platform and ReSharper";
+    license = lib.licenses.unfree;
+    src = fetchurl {
+      url = products.rider-eap.url;
+      sha256 = products.rider-eap.sha256;
+    };
+    wmClass = "jetbrains-rider-eap";
+    update-channel = products.rider-eap.update-channel;
+  };
+
   ruby-mine = buildRubyMine rec {
     pname = "ruby-mine";
     version = products.ruby-mine.version;
diff --git a/pkgs/applications/editors/jetbrains/versions.json b/pkgs/applications/editors/jetbrains/versions.json
index 0dc6e8297c6b..94bad0367a3d 100644
--- a/pkgs/applications/editors/jetbrains/versions.json
+++ b/pkgs/applications/editors/jetbrains/versions.json
@@ -8,6 +8,14 @@
       "url": "https://download.jetbrains.com/cpp/CLion-2022.3.2.tar.gz",
       "build_number": "223.8617.54"
     },
+    "clion-eap": {
+      "update-channel": "CLion EAP",
+      "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.tar.gz",
+      "version": "2023.1 EAP",
+      "sha256": "9a2f6cc57567fed53f3c398548b59936f7ab7ab4b8386e1dce9365f95ed2c76a",
+      "url": "https://download.jetbrains.com/cpp/CLion-231.7864.77.tar.gz",
+      "build_number": "231.7864.77"
+    },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.tar.gz",
@@ -89,6 +97,14 @@
       "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.3.2.tar.gz",
       "build_number": "223.8617.53"
     },
+    "rider-eap": {
+      "update-channel": "Rider EAP",
+      "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{versionMajorMinor}-{version}.Checked.tar.gz",
+      "version": "2023.1-EAP7 EAP7",
+      "sha256": "2875448a3e3619987cf0f0ce00e23806387c0b6bae94d054ec4c1a90e8a63af7",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2023.1-EAP7-231.7864.80.Checked.tar.gz",
+      "build_number": "231.7864.80"
+    },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.tar.gz",
@@ -115,6 +131,14 @@
       "url": "https://download.jetbrains.com/cpp/CLion-2022.3.2.dmg",
       "build_number": "223.8617.54"
     },
+    "clion-eap": {
+      "update-channel": "CLion EAP",
+      "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.dmg",
+      "version": "2023.1 EAP",
+      "sha256": "d8bb8c4d6eb09e25f2de67b9c336b107c0008b189f0ff8becd6dbf5fb8b60f6c",
+      "url": "https://download.jetbrains.com/cpp/CLion-231.7864.77.dmg",
+      "build_number": "231.7864.77"
+    },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.dmg",
@@ -196,6 +220,14 @@
       "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.3.2.dmg",
       "build_number": "223.8617.53"
     },
+    "rider-eap": {
+      "update-channel": "Rider EAP",
+      "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{versionMajorMinor}-{version}.Checked.dmg",
+      "version": "2023.1-EAP7 EAP7",
+      "sha256": "a0f556e618c46c26d8b173f6105dc461c4fff7312c1b8de6ee74b5093f0336c1",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2023.1-EAP7-231.7864.80.Checked.dmg",
+      "build_number": "231.7864.80"
+    },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.dmg",
@@ -222,6 +254,14 @@
       "url": "https://download.jetbrains.com/cpp/CLion-2022.3.2-aarch64.dmg",
       "build_number": "223.8617.54"
     },
+    "clion-eap": {
+      "update-channel": "CLion EAP",
+      "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.dmg",
+      "version": "2023.1 EAP",
+      "sha256": "f16beb4107e9040ce29220bf24a2c2ddfec816a8430adf759097e9007842e4ba",
+      "url": "https://download.jetbrains.com/cpp/CLion-231.7864.77-aarch64.dmg",
+      "build_number": "231.7864.77"
+    },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.dmg",
@@ -303,6 +343,14 @@
       "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.3.2-aarch64.dmg",
       "build_number": "223.8617.53"
     },
+    "rider-eap": {
+      "update-channel": "Rider EAP",
+      "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{versionMajorMinor}-{version}.Checked-aarch64.dmg",
+      "version": "2023.1-EAP7 EAP7",
+      "sha256": "726575849700630e5fbd6a83baf9c784ff26c57e3e7957f55e27c833485e41c4",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2023.1-EAP7-231.7864.80.Checked-aarch64.dmg",
+      "build_number": "231.7864.80"
+    },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.dmg",
