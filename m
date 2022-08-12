From: "Andrea Bueide" <andrea@abueide.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] update jetbrains ides
Date: Fri, 12 Aug 2022 10:51:11 +0000
Message-ID: <186263.patch.66d0d997e008@nixpkgs.nixlore.dev>
In-Reply-To: <186263@nixpkgs.nixlore.dev>
References: <186263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186263/commits/66d0d997e0088e4dda7e9f8d9ebc037a37ac42e2
X-GitHub-Login: abueide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/default.nix             |  10 +-
 pkgs/applications/editors/jetbrains/shell.nix |  17 ++
 .../editors/jetbrains/versions.json           | 266 +++++++++---------
 3 files changed, 157 insertions(+), 136 deletions(-)
 create mode 100644 pkgs/applications/editors/jetbrains/shell.nix

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 4e6a91b603a5..8ee127c0b004 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -1,9 +1,9 @@
 { lib, stdenv, callPackage, fetchurl
-, jdk, cmake, gdb, zlib, python3
+, jdk, cmake, gdb, zlib, python3, gdbm
 , dotnet-sdk_6
 , maven
 , autoPatchelfHook
-, libdbusmenu
+, libdbusmenu, expat, lldb
 , vmopts ? null
 }:
 
@@ -40,11 +40,12 @@ let
     }).overrideAttrs (attrs: {
       nativeBuildInputs = (attrs.nativeBuildInputs or []) ++ optionals (stdenv.isLinux) [
         autoPatchelfHook
+        libdbusmenu
+        expat
       ];
       buildInputs = (attrs.buildInputs or []) ++ optionals (stdenv.isLinux) [
         python3
         stdenv.cc.cc
-        libdbusmenu
       ];
       dontAutoPatchelf = true;
       postFixup = (attrs.postFixup or "") + optionalString (stdenv.isLinux) ''
@@ -56,6 +57,9 @@ let
           # bundled gdb does not find libcrypto 10
           rm -rf bin/gdb/linux
           ln -s ${gdb} bin/gdb/linux
+          # bundled gdb does not find libssl 10
+          rm -rf bin/lldb/linux
+          ln -s ${lldb} bin/lldb/linux
 
           autoPatchelf $PWD/bin
 
diff --git a/pkgs/applications/editors/jetbrains/shell.nix b/pkgs/applications/editors/jetbrains/shell.nix
new file mode 100644
index 000000000000..716965a96ffb
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/shell.nix
@@ -0,0 +1,17 @@
+{ pkgs ? import <nixpkgs> {} }:
+let
+  python = pkgs.python3;
+  python-with-my-packages = python.withPackages (p: with p; [
+    xmltodict
+    requests
+    packaging
+  ]);
+in
+pkgs.mkShell {
+  buildInputs = [
+    python-with-my-packages
+  ];
+  shellHook = ''
+    PYTHONPATH=${python-with-my-packages}/${python-with-my-packages.sitePackages}
+  '';
+}
diff --git a/pkgs/applications/editors/jetbrains/versions.json b/pkgs/applications/editors/jetbrains/versions.json
index c38506432fff..b4d16e6fdc4c 100644
--- a/pkgs/applications/editors/jetbrains/versions.json
+++ b/pkgs/applications/editors/jetbrains/versions.json
@@ -3,157 +3,157 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.tar.gz",
-      "version": "2022.1.3",
-      "sha256": "6f0234d41c4ca1cf8eaa4ea5585ba4cfc17d86c16c78edc59501e0ca05a80d56",
-      "url": "https://download.jetbrains.com/cpp/CLion-2022.1.3.tar.gz",
+      "version": "2022.2",
+      "sha256": "94ffbdf82606f2f90618c1fdb89432d627e7f24ae158b36a591da2c303047436",
+      "url": "https://download.jetbrains.com/cpp/CLion-2022.2.tar.gz",
       "version-major-minor": "2022.1",
-      "build_number": "221.5921.27"
+      "build_number": "222.3345.126"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.tar.gz",
-      "version": "2022.1.5",
-      "sha256": "688fcb5996d9bdffd0735e14d10171cfefc72bc482dd773102dcc9e28e245ab8",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2022.1.5.tar.gz",
+      "version": "2022.2.1",
+      "sha256": "4015bfa478f7ee33914975b530f13930bc32eff86223e9256f2610497f95825f",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2022.2.1.tar.gz",
       "version-major-minor": "2022.1.1",
-      "build_number": "221.5787.39"
+      "build_number": "222.3345.126"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
-      "version": "2022.1.3",
-      "sha256": "b96a1cb1b6be1d1e55c85de551fbd94b9a8c0566193d784f3bc408da60e6904e",
-      "url": "https://download.jetbrains.com/go/goland-2022.1.3.tar.gz",
+      "version": "2022.2.1",
+      "sha256": "6c9ba39a96d802121908b136435220f99206c7e2e874eccee9ab0a75ec305762",
+      "url": "https://download.jetbrains.com/go/goland-2022.2.1.tar.gz",
       "version-major-minor": "2022.1",
-      "build_number": "221.5921.26"
+      "build_number": "222.3345.146"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.tar.gz",
-      "version": "2022.1.3",
-      "sha256": "f8a14e3ab100cf745dc7e329e13bd31961cd728c6b7676493b9ffb4e290a9543",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2022.1.3.tar.gz",
+      "version": "2022.2",
+      "sha256": "bbec46c56ae7c6fe92f2a16af0e3bd6a4c50786198535d368030ee24e520b997",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2022.2.tar.gz",
       "version-major-minor": "2022.1",
-      "build_number": "221.5921.22"
+      "build_number": "222.3345.118"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-no-jbr.tar.gz",
-      "version": "2022.1.3",
-      "sha256": "97748cd2dacf74701eb4ec30227d96a9b5ab5c09afc7e59443669ab839d20d02",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2022.1.3-no-jbr.tar.gz",
+      "version": "2022.2",
+      "sha256": "dcecd027c7f723fb615ad411884670c759e2a7428c3010f3d789e99b10536fe3",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2022.2-no-jbr.tar.gz",
       "version-major-minor": "2022.1",
-      "build_number": "221.5921.22"
+      "build_number": "222.3345.118"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
       "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}.tar.gz",
       "version": "2021.3.1",
       "sha256": "b7d41c4362e71f30adeaed9f0ec30afd5ac0e6eea9650ee4a19d70a5783db3e6",
-      "url": "https://download.jetbrains.com/mps/2021.3/MPS-2021.3.1.tar.gz",
+      "url": "https://download.jetbrains.com/mps/2021.3.1/MPS-2021.3.1.tar.gz",
       "version-major-minor": "2021.3",
       "build_number": "213.7172.958"
     },
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.tar.gz",
-      "version": "2022.1.3",
-      "sha256": "ea5d005f3aee2588dd725bd3aa87d5e3beb51ac87b1505f34263f9da3babd360",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2022.1.3.tar.gz",
+      "version": "2022.2",
+      "sha256": "91c96d078c26018e7994372b4eef1c2c76772473e13c1dded06ff10de31495f4",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2022.2.tar.gz",
       "version-major-minor": "2022.1",
-      "build_number": "221.5921.28"
+      "build_number": "222.3345.135"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.tar.gz",
-      "version": "2022.1.3",
-      "sha256": "888595caa9510d31fd1b56009b6346fd705e8e7cd36d07205f8bf510b92f26a5",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2022.1.3.tar.gz",
+      "version": "2022.2",
+      "sha256": "07023b299ed317cbcf34ba89f1e9385281ff971e85407c6f8a0d17447ca74fce",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2022.2.tar.gz",
       "version-major-minor": "2022.1",
-      "build_number": "221.5921.27"
+      "build_number": "222.3345.131"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.tar.gz",
-      "version": "2022.1.3",
-      "sha256": "f8b9a761529358e97d1b77510a8ef81314bccdfb0fa450f2adcd466ba1fd0bf5",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2022.1.3.tar.gz",
+      "version": "2022.2",
+      "sha256": "aace8bbd52c0ac17cbcb9ae6b7afcd7f3b7a5475facaaa6b271d47323611d6f5",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2022.2.tar.gz",
       "version-major-minor": "2022.1",
-      "build_number": "221.5921.27"
+      "build_number": "222.3345.131"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
-      "version": "2022.1.2",
-      "sha256": "4513e55d3db013986bdfda52854f89fb127a153f2588ae456d6e7a182987b741",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.1.2.tar.gz",
+      "version": "2022.2.1",
+      "sha256": "3f61c5fbdf46b94a5cb772ad51dda5a9cad8a9c7ad78dbcacf01daa2226a5633",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.2.1.tar.gz",
       "version-major-minor": "2022.1",
-      "build_number": "221.5787.36"
+      "build_number": "222.3739.37"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.tar.gz",
-      "version": "2022.1.3",
-      "sha256": "9d9c729bd1908a865c72c215b25525e3b82ffee46986b58b747cb502dc6ec2f4",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2022.1.3.tar.gz",
+      "version": "2022.2",
+      "sha256": "4300570552fb94932fe4311b6f8c7a071296e0c0c84246039f26f1b37dda9f0a",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2022.2.tar.gz",
       "version-major-minor": "2022.1",
-      "build_number": "221.5921.22"
+      "build_number": "222.3345.111"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.tar.gz",
-      "version": "2022.1.3",
-      "sha256": "cc32c57753f1846f2679cef27a365aebcdacfbbffaea9f33bef1d0da6032ed6c",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2022.1.3.tar.gz",
+      "version": "2022.2",
+      "sha256": "ef76189f51bc63f8d55c74a650158c08519d0480fad8a77c953f6b33652327f9",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2022.2.tar.gz",
       "version-major-minor": "2022.1",
-      "build_number": "221.5921.27"
+      "build_number": "222.3345.108"
     }
   },
   "x86_64-darwin": {
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.dmg",
-      "version": "2022.1.3",
-      "sha256": "6358b42546906c43e46499ea176f901df83ed8c922af65aad068ed048248138d",
-      "url": "https://download.jetbrains.com/cpp/CLion-2022.1.3.dmg",
+      "version": "2022.2",
+      "sha256": "27f92a2513ff55a3c354e46e0562c900dbab68e26455be51c3eeb42995aa2ac1",
+      "url": "https://download.jetbrains.com/cpp/CLion-2022.2.dmg",
       "version-major-minor": "2022.1",
-      "build_number": "221.5921.27"
+      "build_number": "222.3345.126"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.dmg",
-      "version": "2022.1.5",
-      "sha256": "ac96ab12d7b4593df21cd466b3cea26bcce0db2c2eb92b5d31456887f500032b",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2022.1.5.dmg",
+      "version": "2022.2.1",
+      "sha256": "7cd7bcdc7588a88459dcda5bab0e7c97751b8d7a87a37c5af8e08072fc9beb03",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2022.2.1.dmg",
       "version-major-minor": "2022.1.1",
-      "build_number": "221.5787.39"
+      "build_number": "222.3345.126"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
-      "version": "2022.1.3",
-      "sha256": "5a6821d54cd8777c937fe4dc1ef1d6cab528a24419ac0c751df6bd877a264610",
-      "url": "https://download.jetbrains.com/go/goland-2022.1.3.dmg",
+      "version": "2022.2.1",
+      "sha256": "e03f93161a3a786c4550fa8bc30233a32fb54569674aefabb7ad169bc025840a",
+      "url": "https://download.jetbrains.com/go/goland-2022.2.1.dmg",
       "version-major-minor": "2022.1",
-      "build_number": "221.5921.26"
+      "build_number": "222.3345.146"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.dmg",
-      "version": "2022.1.3",
-      "sha256": "63637f764018d50717a54c7088be6038f14fbdc8240b3e84fddecf9747471f01",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2022.1.3.dmg",
+      "version": "2022.2",
+      "sha256": "43d52e7e1008944c9ea1a47fa16091d4e4a39906bbc10ebabd425604f199d68d",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2022.2.dmg",
       "version-major-minor": "2022.1",
-      "build_number": "221.5921.22"
+      "build_number": "222.3345.118"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.dmg",
-      "version": "2022.1.3",
-      "sha256": "7297867bb7c5041015ff2e68415e35537c37bf500c53a5e003c82fc6af9515ab",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2022.1.3.dmg",
+      "version": "2022.2",
+      "sha256": "45b1ec724c8d72746d2b7f05fd229e6ef68fb82e38f420a1a0ae47faae1086a1",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2022.2.dmg",
       "version-major-minor": "2022.1",
-      "build_number": "221.5921.22"
+      "build_number": "222.3345.118"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -167,103 +167,103 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.dmg",
-      "version": "2022.1.3",
-      "sha256": "306e3bb8224bfb538d02fa33c777d744d369814f460fe254150d722507827abf",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2022.1.3.dmg",
+      "version": "2022.2",
+      "sha256": "f12241941a3076f22bb49193829c4412d45b20520a0617c0ee9bf8d94dca4575",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2022.2.dmg",
       "version-major-minor": "2022.1",
-      "build_number": "221.5921.28"
+      "build_number": "222.3345.135"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.dmg",
-      "version": "2022.1.3",
-      "sha256": "d653aaf52be86d7327d566f03a61a5ce4dfd8059948d1d612833215410dde09b",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2022.1.3.dmg",
+      "version": "2022.2",
+      "sha256": "98010c6fb4156df9d3e2c6dac8620c1d0b6529bdc01ff091e731c5bea503ce58",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2022.2.dmg",
       "version-major-minor": "2022.1",
-      "build_number": "221.5921.27"
+      "build_number": "222.3345.131"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.dmg",
-      "version": "2022.1.3",
-      "sha256": "af7594948effdbe5c9a704185d8abd65a23aab5098059f3fbfef4f29c777fd98",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2022.1.3.dmg",
+      "version": "2022.2",
+      "sha256": "606b373498b47682941ddf06493161685f33f51bf2b9a405b3535d2b3f99853f",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2022.2.dmg",
       "version-major-minor": "2022.1",
-      "build_number": "221.5921.27"
+      "build_number": "222.3345.131"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
-      "version": "2022.1.2",
-      "sha256": "ddcf6544e7302632a117ec00cf2e20688b53a47319114418fa55f7304bf49b82",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.1.2.dmg",
+      "version": "2022.2.1",
+      "sha256": "13cdaa0f83e645a0a08bc3dd05522441e591b247af853b22c8ca5bbce047a125",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.2.1.dmg",
       "version-major-minor": "2022.1",
-      "build_number": "221.5787.36"
+      "build_number": "222.3739.37"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.dmg",
-      "version": "2022.1.3",
-      "sha256": "1088ef00fef9e63cc3b24c90b4b86e20a473b1d3c72c18b0926e76a41218956f",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2022.1.3.dmg",
+      "version": "2022.2",
+      "sha256": "d806254af68425089d40a7a302ce10c87283a25399e7b667e8d261b3958f4fbb",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2022.2.dmg",
       "version-major-minor": "2022.1",
-      "build_number": "221.5921.22"
+      "build_number": "222.3345.111"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.dmg",
-      "version": "2022.1.3",
-      "sha256": "85c73a9c5415eecb18d11e22e8b6aced4c16908aaec129c5a1a7241e5f354c2a",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2022.1.3.dmg",
+      "version": "2022.2",
+      "sha256": "e9a16626aa7c7998d87f9d8c37de7f89f61b6864977d1efae3f63d606f0544aa",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2022.2.dmg",
       "version-major-minor": "2022.1",
-      "build_number": "221.5921.27"
+      "build_number": "222.3345.108"
     }
   },
   "aarch64-darwin": {
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.dmg",
-      "version": "2022.1.3",
-      "sha256": "60f3f83cc1e526f126c89c444928c2ab5dfaf26aab109de5f05baca2fdf20a24",
-      "url": "https://download.jetbrains.com/cpp/CLion-2022.1.3-aarch64.dmg",
+      "version": "2022.2",
+      "sha256": "b25375ef2d6daa75c83d624633e18850529f0a6a72ae54bbb6a22f9343cc2c86",
+      "url": "https://download.jetbrains.com/cpp/CLion-2022.2-aarch64.dmg",
       "version-major-minor": "2022.1",
-      "build_number": "221.5921.27"
+      "build_number": "222.3345.126"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.dmg",
-      "version": "2022.1.5",
-      "sha256": "31df43a4f1adab562730adade212916091fc7f7090121001840c1453d2037694",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2022.1.5-aarch64.dmg",
+      "version": "2022.2.1",
+      "sha256": "01d8de1225fb4a74f22752edf74038405f02d27565f01816d8e751d7989a75bb",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2022.2.1-aarch64.dmg",
       "version-major-minor": "2022.1.1",
-      "build_number": "221.5787.39"
+      "build_number": "222.3345.126"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
-      "version": "2022.1.3",
-      "sha256": "5e29fbd0b2ed2ea06445ee378fd12f8172cfffb122652d26579b7dfea6c774e5",
-      "url": "https://download.jetbrains.com/go/goland-2022.1.3-aarch64.dmg",
+      "version": "2022.2.1",
+      "sha256": "d078d456508d3a47d33564e27bbf1269e4d98763aa23e74eaae741b517127b40",
+      "url": "https://download.jetbrains.com/go/goland-2022.2.1-aarch64.dmg",
       "version-major-minor": "2022.1",
-      "build_number": "221.5921.26"
+      "build_number": "222.3345.146"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.dmg",
-      "version": "2022.1.3",
-      "sha256": "b436120ee2bb380f30e29582c3958e110d9c85186bde6af6fe5c571c75e99df8",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2022.1.3-aarch64.dmg",
+      "version": "2022.2",
+      "sha256": "0c53734c0a0776dbf7c28663c078d94de9162738bf8e61ad7044fca496a936cf",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2022.2-aarch64.dmg",
       "version-major-minor": "2022.1",
-      "build_number": "221.5921.22"
+      "build_number": "222.3345.118"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg",
-      "version": "2022.1.3",
-      "sha256": "0f0ec167c0394b7d4969cb0b95e08e2b469e811a1aa515971bc84d5ef4d54def",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2022.1.3-aarch64.dmg",
+      "version": "2022.2",
+      "sha256": "d790aec60c065725d704c834a0cb76fe7643c00186019990688f9a90b64fef3b",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2022.2-aarch64.dmg",
       "version-major-minor": "2022.1",
-      "build_number": "221.5921.22"
+      "build_number": "222.3345.118"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -277,56 +277,56 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.dmg",
-      "version": "2022.1.3",
-      "sha256": "68c6093701f86b6a31601e159569629ceea87c7db20b8b98089bf8efadb0310e",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2022.1.3-aarch64.dmg",
+      "version": "2022.2",
+      "sha256": "797888d4da4c63b89700cede2200808d715597d5fa6cac498d137c367f9192e3",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2022.2-aarch64.dmg",
       "version-major-minor": "2022.1",
-      "build_number": "221.5921.28"
+      "build_number": "222.3345.135"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.dmg",
-      "version": "2022.1.3",
-      "sha256": "0d578b5ab3140ac20e6a0250c2733cc2fa6888b8ab478a046181c273ac6a66cb",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2022.1.3-aarch64.dmg",
+      "version": "2022.2",
+      "sha256": "aa9d00a852ca03eebdb6c2ecbd9180f4a75a1bc253d3d7fad969c8e52f0218ea",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2022.2-aarch64.dmg",
       "version-major-minor": "2022.1",
-      "build_number": "221.5921.27"
+      "build_number": "222.3345.131"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.dmg",
-      "version": "2022.1.3",
-      "sha256": "88bcc8acc6bb7bc189466da427cc049df62062e8590108f17b080208a8008a07",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2022.1.3-aarch64.dmg",
+      "version": "2022.2",
+      "sha256": "6a75dcbc0976d995ebb55ede81bd7ebab4fc97bac3259f21d7314744a5ff794d",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2022.2-aarch64.dmg",
       "version-major-minor": "2022.1",
-      "build_number": "221.5921.27"
+      "build_number": "222.3345.131"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
-      "version": "2022.1.2",
-      "sha256": "81ce9020cc2b20f50ce73efe80969b054fce2a62a1736aed877a1141eaf07d4b",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.1.2-aarch64.dmg",
+      "version": "2022.2.1",
+      "sha256": "96e539ba43d7dcecb9e709c1b1483b4c832fbff4b9fd77f6e91b266a91125a55",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.2.1-aarch64.dmg",
       "version-major-minor": "2022.1",
-      "build_number": "221.5787.36"
+      "build_number": "222.3739.37"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.dmg",
-      "version": "2022.1.3",
-      "sha256": "ed4b77ad69207872190b3200143c8bca50234c19539fcaaf55bfa4643e7be3b0",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2022.1.3-aarch64.dmg",
+      "version": "2022.2",
+      "sha256": "c7650443f16ab9cc0b3f6fc701164633bab079f11eeb7aa93b78f2ddc73640a0",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2022.2-aarch64.dmg",
       "version-major-minor": "2022.1",
-      "build_number": "221.5921.22"
+      "build_number": "222.3345.111"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.dmg",
-      "version": "2022.1.3",
-      "sha256": "60de3524c32fbc6dde2989b7ffcfce861c069ce79bded6206dbc587c94f411a2",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2022.1.3-aarch64.dmg",
+      "version": "2022.2",
+      "sha256": "ee3faafe603550063c25911cf58682968d75cb24f90fbcca47e98d8e102a0ae4",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2022.2-aarch64.dmg",
       "version-major-minor": "2022.1",
-      "build_number": "221.5921.27"
+      "build_number": "222.3345.108"
     }
   }
 }
