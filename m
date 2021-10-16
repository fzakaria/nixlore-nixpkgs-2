From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] qt-6: run fetch-kde-qt.sh to update srcs.nix
Date: Sat, 16 Oct 2021 14:44:35 +0000
Message-ID: <141883.patch.692e7bdc7d89@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/692e7bdc7d89aa1058d2aa7d949f189ebed37f3e
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/6.2/srcs.nix | 168 +++++--------------
 1 file changed, 40 insertions(+), 128 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/6.2/srcs.nix b/pkgs/development/libraries/qt-6/6.2/srcs.nix
index 7997817327cd..ec98d7b45ed2 100644
--- a/pkgs/development/libraries/qt-6/6.2/srcs.nix
+++ b/pkgs/development/libraries/qt-6/6.2/srcs.nix
@@ -7,31 +7,31 @@
     version = "6.2.0";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qt3d-everywhere-src-6.2.0.tar.xz";
-      sha256 = "03ed6a48c813c75296c19f5d721184ab168280b69d2656cf16f877d3d4c55c1d";
+      sha256 = "304352ae74fc8e7fe50a822413d69094efb25f15a2323e083a2a53dc5a43a6c6";
       name = "qt3d-everywhere-src-6.2.0.tar.xz";
     };
   };
-  qtactiveqt = {
+  qt5compat = {
     version = "6.2.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtactiveqt-everywhere-src-6.2.0.tar.xz";
-      sha256 = "868161fee0876d17079cd5bed58d1667bf19ffd0018cbe515129f11510ad2a5c";
-      name = "qtactiveqt-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qt5compat-everywhere-src-6.2.0.tar.xz";
+      sha256 = "c2e2f058ecee36a96c1b15937badeda9b7b03eb5278fa01af4ff386c4f1854fb";
+      name = "qt5compat-everywhere-src-6.2.0.tar.xz";
     };
   };
-  qtandroidextras = {
+  qtactiveqt = {
     version = "6.2.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtandroidextras-everywhere-src-6.2.0.tar.xz";
-      sha256 = "5813278690d89a9c232eccf697fc280034de6f9f02a7c40d95ad5fcf8ac8dabd";
-      name = "qtandroidextras-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtactiveqt-everywhere-src-6.2.0.tar.xz";
+      sha256 = "ed991638e27e2e8eac487c2002845827097d1e66397100eea2061d8ad790ded2";
+      name = "qtactiveqt-everywhere-src-6.2.0.tar.xz";
     };
   };
   qtbase = {
     version = "6.2.0";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtbase-everywhere-src-6.2.0.tar.xz";
-      sha256 = "909fad2591ee367993a75d7e2ea50ad4db332f05e1c38dd7a5a274e156a4e0f8";
+      sha256 = "fdfff0716d093bcb6bcd53746ce1d3c9701a6bf3326d47813866d43949b47769";
       name = "qtbase-everywhere-src-6.2.0.tar.xz";
     };
   };
@@ -39,7 +39,7 @@
     version = "6.2.0";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtcharts-everywhere-src-6.2.0.tar.xz";
-      sha256 = "e0750e4195bd8a8b9758ab4d98d437edbe273cd3d289dd6a8f325df6d13f3d11";
+      sha256 = "9114d4e05e63f5b9d5f07d53d72bf2fbfb22ffae283cc98d3371d73f04b6f4fc";
       name = "qtcharts-everywhere-src-6.2.0.tar.xz";
     };
   };
@@ -47,7 +47,7 @@
     version = "6.2.0";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtconnectivity-everywhere-src-6.2.0.tar.xz";
-      sha256 = "0380327871f76103e5b8c2a305988d76d352b6a982b3e7b3bc3cdc184c64bfa0";
+      sha256 = "4c689100bb43f78a7e30380296376b7f4dff356d9a02b0bba97362d6b497649c";
       name = "qtconnectivity-everywhere-src-6.2.0.tar.xz";
     };
   };
@@ -55,7 +55,7 @@
     version = "6.2.0";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtdatavis3d-everywhere-src-6.2.0.tar.xz";
-      sha256 = "226a6575d573ad78aca459709722c496c23aee526aa0c38eb7c93b0bea1eb6fd";
+      sha256 = "e089295b8e33ded025ac27fff0b7e43ee91b2df0b8887431ab2236538e07db9e";
       name = "qtdatavis3d-everywhere-src-6.2.0.tar.xz";
     };
   };
@@ -63,7 +63,7 @@
     version = "6.2.0";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtdeclarative-everywhere-src-6.2.0.tar.xz";
-      sha256 = "c600d09716940f75d684f61c5bdaced797f623a86db1627da599027f6c635651";
+      sha256 = "46737feceb9e54d63ad0c87a08d33f08ca58f4b8920ccefad8f1ebd64f0d1270";
       name = "qtdeclarative-everywhere-src-6.2.0.tar.xz";
     };
   };
@@ -71,31 +71,15 @@
     version = "6.2.0";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtdoc-everywhere-src-6.2.0.tar.xz";
-      sha256 = "a47809f00f1bd690ca4e699cb32ffe7717d43da84e0167d1f562210da7714ce4";
+      sha256 = "cf2e3757e084fa542fb5059b7227e222852f82a9cda15024e428091400bba674";
       name = "qtdoc-everywhere-src-6.2.0.tar.xz";
     };
   };
-  qtgamepad = {
-    version = "6.2.0";
-    src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtgamepad-everywhere-src-6.2.0.tar.xz";
-      sha256 = "c77611f7898326d69176ad67a9b886f617cdedc368ec29f223d63537d25b075c";
-      name = "qtgamepad-everywhere-src-6.2.0.tar.xz";
-    };
-  };
-  qtgraphicaleffects = {
-    version = "6.2.0";
-    src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtgraphicaleffects-everywhere-src-6.2.0.tar.xz";
-      sha256 = "ec8d67f64967d5046410490b549c576f9b9e8b47ec68594ae84aa8870173dfe4";
-      name = "qtgraphicaleffects-everywhere-src-6.2.0.tar.xz";
-    };
-  };
   qtimageformats = {
     version = "6.2.0";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtimageformats-everywhere-src-6.2.0.tar.xz";
-      sha256 = "bf8285c7ce04284527ab823ddc7cf48a1bb79131db3a7127342167f4814253d7";
+      sha256 = "fdaa35536c3d0f8f5f313d0d52dedfbf6d8fcd81a82d6a56f473253f135072ad";
       name = "qtimageformats-everywhere-src-6.2.0.tar.xz";
     };
   };
@@ -103,7 +87,7 @@
     version = "6.2.0";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtlocation-everywhere-src-6.2.0.tar.xz";
-      sha256 = "984fcb09e108df49a8dac35d5ce6dffc49caafd2acb1c2f8a5173a6a21f392a0";
+      sha256 = "c627f85afbffe18b91e9081e9a4867b79c81a0ea24a683a2d5847c55097b5426";
       name = "qtlocation-everywhere-src-6.2.0.tar.xz";
     };
   };
@@ -111,23 +95,15 @@
     version = "6.2.0";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtlottie-everywhere-src-6.2.0.tar.xz";
-      sha256 = "cec6095ab8f714e609d2ad3ea8c4fd819461ce8793adc42abe37d0f6dc432517";
+      sha256 = "aa129261d409b5d935221acd6e38f56d68eac5e467a1990c96c654e81a2522ff";
       name = "qtlottie-everywhere-src-6.2.0.tar.xz";
     };
   };
-  qtmacextras = {
-    version = "6.2.0";
-    src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtmacextras-everywhere-src-6.2.0.tar.xz";
-      sha256 = "6959b0f2cec71cd66800f36cab797430860e55fa33c9c23698d6a08fc2b8776e";
-      name = "qtmacextras-everywhere-src-6.2.0.tar.xz";
-    };
-  };
   qtmultimedia = {
     version = "6.2.0";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtmultimedia-everywhere-src-6.2.0.tar.xz";
-      sha256 = "0c3758810e5131aabcf76e4965e4c18b8911af54d9edd9305d2a8278d8346df5";
+      sha256 = "f12b96e6da2ebfe84105c0cb6e96fbc6bda012de8998ec5c96b58c85dcb40b4f";
       name = "qtmultimedia-everywhere-src-6.2.0.tar.xz";
     };
   };
@@ -135,47 +111,23 @@
     version = "6.2.0";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtnetworkauth-everywhere-src-6.2.0.tar.xz";
-      sha256 = "fcc2ec42faa68561efa8f00cd72e662fbc06563ebc6de1dc42d96bb2997acd85";
+      sha256 = "e71504c8d6ae4cf4d573f1d91ff756f90f441e22b0af12eae2424f7e0c01d450";
       name = "qtnetworkauth-everywhere-src-6.2.0.tar.xz";
     };
   };
-  qtpurchasing = {
-    version = "6.2.0";
-    src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtpurchasing-everywhere-src-6.2.0.tar.xz";
-      sha256 = "87120d319ff2f8106e78971f7296d72a66dfe91e763d213199aea55046e93227";
-      name = "qtpurchasing-everywhere-src-6.2.0.tar.xz";
-    };
-  };
   qtquick3d = {
     version = "6.2.0";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtquick3d-everywhere-src-6.2.0.tar.xz";
-      sha256 = "5b0546323365ce34e4716f22f305ebb4902e222c1a0910b65ee448443c2f94bb";
+      sha256 = "e8f8163237468e158ace7737d60a0a722209ffda444c57c786fc53db1af851e1";
       name = "qtquick3d-everywhere-src-6.2.0.tar.xz";
     };
   };
-  qtquickcontrols = {
-    version = "6.2.0";
-    src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtquickcontrols-everywhere-src-6.2.0.tar.xz";
-      sha256 = "c393fb7384b1f047f10e91a6832cf3e6a4c2a41408b8cb2d05af2283e8549fb5";
-      name = "qtquickcontrols-everywhere-src-6.2.0.tar.xz";
-    };
-  };
-  qtquickcontrols2 = {
-    version = "6.2.0";
-    src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtquickcontrols2-everywhere-src-6.2.0.tar.xz";
-      sha256 = "671b6ce5f4b8ecc94db622d5d5fb29ef4ff92819be08e5ea55bfcab579de8919";
-      name = "qtquickcontrols2-everywhere-src-6.2.0.tar.xz";
-    };
-  };
   qtquicktimeline = {
     version = "6.2.0";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtquicktimeline-everywhere-src-6.2.0.tar.xz";
-      sha256 = "b9c247227607437acec7c7dd18ad46179d20369c9d22bdb1e9fc128dfb832a28";
+      sha256 = "67d644ad12df94e937bac3a1cb8a81a96213ec0102759a86c59ba7834ac90c8c";
       name = "qtquicktimeline-everywhere-src-6.2.0.tar.xz";
     };
   };
@@ -183,23 +135,15 @@
     version = "6.2.0";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtremoteobjects-everywhere-src-6.2.0.tar.xz";
-      sha256 = "6781b6bc90888254ea77ce812736dac00c67fa4eeb3095f5cd65e4b9c15dcfc2";
+      sha256 = "69b2ee333569bab026eaf16e4a552f912c0dc5afbe01e1609ddbb0e78b4593ca";
       name = "qtremoteobjects-everywhere-src-6.2.0.tar.xz";
     };
   };
-  qtscript = {
-    version = "6.2.0";
-    src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtscript-everywhere-src-6.2.0.tar.xz";
-      sha256 = "a299715369afbd1caa4d7fa2875d442eab91adcaacafce54a36922442624673e";
-      name = "qtscript-everywhere-src-6.2.0.tar.xz";
-    };
-  };
   qtscxml = {
     version = "6.2.0";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtscxml-everywhere-src-6.2.0.tar.xz";
-      sha256 = "60b9590b9a41c60cee7b8a8c8410ee4625f0389c1ff8d79883ec5a985638a7dc";
+      sha256 = "90d4af011a17f04a003cbd453c7e0720787e6cdacb8dfce7167179c2cd7dc839";
       name = "qtscxml-everywhere-src-6.2.0.tar.xz";
     };
   };
@@ -207,7 +151,7 @@
     version = "6.2.0";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtsensors-everywhere-src-6.2.0.tar.xz";
-      sha256 = "3f0011f9e9942cad119146b54d960438f4568a22a274cdad4fae06bb4e0e4839";
+      sha256 = "1a3ea1253408c91046ae1e775e28b1fe7acfbb7ee18952605379d35bb1e93678";
       name = "qtsensors-everywhere-src-6.2.0.tar.xz";
     };
   };
@@ -215,7 +159,7 @@
     version = "6.2.0";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtserialbus-everywhere-src-6.2.0.tar.xz";
-      sha256 = "aeeb7e5c0d3f8503215b22e1a84c0002ca67cf63862f6e3c6ef44a67ca31bd88";
+      sha256 = "b8cfe2a5b49f8e06c76072021015c107fb35a678d1d28beaba9e629be18aac41";
       name = "qtserialbus-everywhere-src-6.2.0.tar.xz";
     };
   };
@@ -223,23 +167,23 @@
     version = "6.2.0";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtserialport-everywhere-src-6.2.0.tar.xz";
-      sha256 = "59c559d748417306bc1b2cf2315c1e63eed011ace38ad92946af71f23e2ef79d";
+      sha256 = "3fb3c0c37602e6fee8c5e386b61d14f4d7a820cf9e053c6952ad6e860ce05248";
       name = "qtserialport-everywhere-src-6.2.0.tar.xz";
     };
   };
-  qtspeech = {
+  qtshadertools = {
     version = "6.2.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtspeech-everywhere-src-6.2.0.tar.xz";
-      sha256 = "c810fb9eecb08026434422a32e79269627f3bc2941be199e86ec410bdfe883f5";
-      name = "qtspeech-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtshadertools-everywhere-src-6.2.0.tar.xz";
+      sha256 = "5f66d43610a3a6739fc360d836a2c045135107c0ecd40eb3ed18ce5f3dd79c42";
+      name = "qtshadertools-everywhere-src-6.2.0.tar.xz";
     };
   };
   qtsvg = {
     version = "6.2.0";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtsvg-everywhere-src-6.2.0.tar.xz";
-      sha256 = "8bc3c2c1bc2671e9c67d4205589a8309b57903721ad14c60ea21a5d06acb585e";
+      sha256 = "af9eabefbb0dcb772f18fae4d2c39bcc23579a5dfff569c35ea7e497591db3d4";
       name = "qtsvg-everywhere-src-6.2.0.tar.xz";
     };
   };
@@ -247,7 +191,7 @@
     version = "6.2.0";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qttools-everywhere-src-6.2.0.tar.xz";
-      sha256 = "c189d0ce1ff7c739db9a3ace52ac3e24cb8fd6dbf234e49f075249b38f43c1cc";
+      sha256 = "a903d005f8ab39545aed88a13b04f13ddbbe073da7007203a91fb8b42b890057";
       name = "qttools-everywhere-src-6.2.0.tar.xz";
     };
   };
@@ -255,7 +199,7 @@
     version = "6.2.0";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qttranslations-everywhere-src-6.2.0.tar.xz";
-      sha256 = "d5788e86257b21d5323f1efd94376a213e091d1e5e03b45a95dd052b5f570db8";
+      sha256 = "5b4ecb1ee35363444f03b1eb10637d79af1d19be5a5cc53657dc0925a78b2240";
       name = "qttranslations-everywhere-src-6.2.0.tar.xz";
     };
   };
@@ -263,7 +207,7 @@
     version = "6.2.0";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtvirtualkeyboard-everywhere-src-6.2.0.tar.xz";
-      sha256 = "9a3193913be30f09a896e3b8c2f9696d2e9b3f88a63ae9ca8c97a2786b68cf55";
+      sha256 = "1055e7fe1dfaecbfd4b69f40ec1135fda1980e6e21adbe757a8a4affbfb9bcee";
       name = "qtvirtualkeyboard-everywhere-src-6.2.0.tar.xz";
     };
   };
@@ -271,7 +215,7 @@
     version = "6.2.0";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtwayland-everywhere-src-6.2.0.tar.xz";
-      sha256 = "193732229ff816f3aaab9a5e2f6bed71ddddbf1988ce003fe8dd84a92ce9aeb5";
+      sha256 = "d6787fce74bde1a3386bcbe43c078c712471bab09f1946c40fc2327232d27d4c";
       name = "qtwayland-everywhere-src-6.2.0.tar.xz";
     };
   };
@@ -279,7 +223,7 @@
     version = "6.2.0";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtwebchannel-everywhere-src-6.2.0.tar.xz";
-      sha256 = "127fe79c43b386713f151ed7d411cd81e45e29f9c955584f29736f78c9303ec1";
+      sha256 = "518391ed74b087da3c15058c9c17760204425599ef3ffe61b1b73edc2028c171";
       name = "qtwebchannel-everywhere-src-6.2.0.tar.xz";
     };
   };
@@ -287,23 +231,15 @@
     version = "6.2.0";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtwebengine-everywhere-src-6.2.0.tar.xz";
-      sha256 = "c8afca0e43d84f7bd595436fbe4d13a5bbdb81ec5104d605085d07545b6f91e0";
+      sha256 = "c6e530a61bea2e7fbb50308a2b4e7fdb4f7c7b61a28797973270acffc020809d";
       name = "qtwebengine-everywhere-src-6.2.0.tar.xz";
     };
   };
-  qtwebglplugin = {
-    version = "6.2.0";
-    src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtwebglplugin-everywhere-src-6.2.0.tar.xz";
-      sha256 = "81e782b517ed29e10bea1aa90c9f59274c98a910f2c8b105fa78368a36b41446";
-      name = "qtwebglplugin-everywhere-src-6.2.0.tar.xz";
-    };
-  };
   qtwebsockets = {
     version = "6.2.0";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtwebsockets-everywhere-src-6.2.0.tar.xz";
-      sha256 = "a0b42d85dd34ff6e2d23400e02f83d8b85bcd80e60efd1521d12d9625d4a233f";
+      sha256 = "4278a1aa961f4b9c752db38ee3f5319b56f1033d0e6982eabbba6eaffb14c59f";
       name = "qtwebsockets-everywhere-src-6.2.0.tar.xz";
     };
   };
@@ -311,32 +247,8 @@
     version = "6.2.0";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtwebview-everywhere-src-6.2.0.tar.xz";
-      sha256 = "be9f46167e4977ead5ef5ecf883fdb812a4120f2436383583792f65557e481e7";
+      sha256 = "75fbc1e372d4034361c16571798ac94e8c3ccfbdfbb06dca40b7c2230235708e";
       name = "qtwebview-everywhere-src-6.2.0.tar.xz";
     };
   };
-  qtwinextras = {
-    version = "6.2.0";
-    src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtwinextras-everywhere-src-6.2.0.tar.xz";
-      sha256 = "65b8272005dec00791ab7d81ab266d1e3313a3bbd8e54e546d984cf4c4ab550e";
-      name = "qtwinextras-everywhere-src-6.2.0.tar.xz";
-    };
-  };
-  qtx11extras = {
-    version = "6.2.0";
-    src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtx11extras-everywhere-src-6.2.0.tar.xz";
-      sha256 = "7014702ee9a644a5a93da70848ac47c18851d4f8ed622b29a72eed9282fc6e3e";
-      name = "qtx11extras-everywhere-src-6.2.0.tar.xz";
-    };
-  };
-  qtxmlpatterns = {
-    version = "6.2.0";
-    src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtxmlpatterns-everywhere-src-6.2.0.tar.xz";
-      sha256 = "76ea2162a7c349188d7e7e4f6c77b78e8a205494c90fee3cea3487a1ae2cf2fa";
-      name = "qtxmlpatterns-everywhere-src-6.2.0.tar.xz";
-    };
-  };
 }
