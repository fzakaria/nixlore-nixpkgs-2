From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] qt515: combine source locks into single JSON file
Date: Fri, 05 Nov 2021 10:32:19 +0000
Message-ID: <144730.patch.965fcab96939@nixpkgs.nixlore.dev>
In-Reply-To: <144730@nixpkgs.nixlore.dev>
References: <144730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144730/commits/965fcab9693908b1ae657b7e64f7adb73355432f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-5/5.15/default.nix           |   9 +-
 pkgs/development/libraries/qt-5/5.15/fetch.sh |  60 +----
 pkgs/development/libraries/qt-5/5.15/modules  |  41 ++++
 .../libraries/qt-5/5.15/srcs-generated.json   | 207 ++++++++++++++++++
 pkgs/development/libraries/qt-5/5.15/srcs.nix |  25 +++
 .../libraries/qt-5/5.15/srcs/default.nix      |  43 ----
 .../libraries/qt-5/5.15/srcs/qt3d.json        |   9 -
 .../libraries/qt-5/5.15/srcs/qtactiveqt.json  |   9 -
 .../qt-5/5.15/srcs/qtandroidextras.json       |   9 -
 .../libraries/qt-5/5.15/srcs/qtbase.json      |   9 -
 .../libraries/qt-5/5.15/srcs/qtcharts.json    |   9 -
 .../qt-5/5.15/srcs/qtconnectivity.json        |   9 -
 .../libraries/qt-5/5.15/srcs/qtdatavis3d.json |   9 -
 .../qt-5/5.15/srcs/qtdeclarative.json         |   9 -
 .../libraries/qt-5/5.15/srcs/qtdoc.json       |   9 -
 .../libraries/qt-5/5.15/srcs/qtgamepad.json   |   9 -
 .../qt-5/5.15/srcs/qtgraphicaleffects.json    |   9 -
 .../qt-5/5.15/srcs/qtimageformats.json        |   9 -
 .../libraries/qt-5/5.15/srcs/qtlocation.json  |   9 -
 .../libraries/qt-5/5.15/srcs/qtlottie.json    |   9 -
 .../libraries/qt-5/5.15/srcs/qtmacextras.json |   9 -
 .../qt-5/5.15/srcs/qtmultimedia.json          |   9 -
 .../qt-5/5.15/srcs/qtnetworkauth.json         |   9 -
 .../qt-5/5.15/srcs/qtpurchasing.json          |   9 -
 .../libraries/qt-5/5.15/srcs/qtquick3d.json   |   9 -
 .../qt-5/5.15/srcs/qtquickcontrols.json       |   9 -
 .../qt-5/5.15/srcs/qtquickcontrols2.json      |   9 -
 .../qt-5/5.15/srcs/qtquicktimeline.json       |   9 -
 .../qt-5/5.15/srcs/qtremoteobjects.json       |   9 -
 .../libraries/qt-5/5.15/srcs/qtscript.json    |   9 -
 .../libraries/qt-5/5.15/srcs/qtscxml.json     |   9 -
 .../libraries/qt-5/5.15/srcs/qtsensors.json   |   9 -
 .../libraries/qt-5/5.15/srcs/qtserialbus.json |   9 -
 .../qt-5/5.15/srcs/qtserialport.json          |   9 -
 .../libraries/qt-5/5.15/srcs/qtspeech.json    |   9 -
 .../libraries/qt-5/5.15/srcs/qtsvg.json       |   9 -
 .../libraries/qt-5/5.15/srcs/qttools.json     |   9 -
 .../qt-5/5.15/srcs/qttranslations.json        |   9 -
 .../qt-5/5.15/srcs/qtvirtualkeyboard.json     |   9 -
 .../libraries/qt-5/5.15/srcs/qtwayland.json   |   9 -
 .../qt-5/5.15/srcs/qtwebchannel.json          |   9 -
 .../qt-5/5.15/srcs/qtwebglplugin.json         |   9 -
 .../qt-5/5.15/srcs/qtwebsockets.json          |   9 -
 .../libraries/qt-5/5.15/srcs/qtwebview.json   |   9 -
 .../libraries/qt-5/5.15/srcs/qtwinextras.json |   9 -
 .../libraries/qt-5/5.15/srcs/qtx11extras.json |   9 -
 .../qt-5/5.15/srcs/qtxmlpatterns.json         |   9 -
 47 files changed, 283 insertions(+), 471 deletions(-)
 create mode 100644 pkgs/development/libraries/qt-5/5.15/modules
 create mode 100644 pkgs/development/libraries/qt-5/5.15/srcs-generated.json
 create mode 100644 pkgs/development/libraries/qt-5/5.15/srcs.nix
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/default.nix
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qt3d.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtactiveqt.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtandroidextras.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtbase.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtcharts.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtconnectivity.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtdatavis3d.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtdeclarative.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtdoc.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtgamepad.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtgraphicaleffects.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtimageformats.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtlocation.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtlottie.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtmacextras.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtmultimedia.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtnetworkauth.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtpurchasing.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtquick3d.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtquickcontrols.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtquickcontrols2.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtquicktimeline.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtremoteobjects.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtscript.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtscxml.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtsensors.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtserialbus.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtserialport.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtspeech.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtsvg.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qttools.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qttranslations.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtvirtualkeyboard.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtwayland.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtwebchannel.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtwebglplugin.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtwebsockets.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtwebview.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtwinextras.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtx11extras.json
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs/qtxmlpatterns.json

diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index 4db08b32b80c..1659dc51ae27 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -27,14 +27,7 @@ let
 
   mirror = "https://download.qt.io";
   srcs =
-    lib.mapAttrs
-      (name: attrs:
-        {
-          inherit (attrs) version;
-          src = fetchgit (lib.importJSON attrs.json);
-        }
-      )
-      (import ./srcs)
+    import ./srcs.nix { inherit lib fetchgit; }
     // {
       # qtwebkit does not have an official release tarball on the qt mirror and is
       # mostly maintained by the community.
diff --git a/pkgs/development/libraries/qt-5/5.15/fetch.sh b/pkgs/development/libraries/qt-5/5.15/fetch.sh
index e2c0d36903f7..e97dee310d07 100755
--- a/pkgs/development/libraries/qt-5/5.15/fetch.sh
+++ b/pkgs/development/libraries/qt-5/5.15/fetch.sh
@@ -3,57 +3,15 @@
 
 set -x -e -o pipefail
 
-module_list=( \
-    qt3d \
-    qtactiveqt \
-    qtandroidextras \
-    qtbase \
-    qtcharts \
-    qtconnectivity \
-    qtdatavis3d \
-    qtdeclarative \
-    qtdoc \
-    qtgamepad \
-    qtgraphicaleffects \
-    qtimageformats \
-    qtlocation \
-    qtlottie \
-    qtmacextras \
-    qtmultimedia \
-    qtnetworkauth \
-    qtpurchasing \
-    qtquick3d \
-    qtquickcontrols \
-    qtquickcontrols2 \
-    qtquicktimeline \
-    qtremoteobjects \
-    qtscript \
-    qtscxml \
-    qtsensors \
-    qtserialbus \
-    qtserialport \
-    qtspeech \
-    qtsvg \
-    qttools \
-    qttranslations \
-    qtvirtualkeyboard \
-    qtwayland \
-    qtwebchannel \
-    qtwebglplugin \
-    qtwebsockets \
-    qtwebview \
-    qtwinextras \
-    qtx11extras \
-    qtxmlpatterns \
-    )
+here="$(dirname "${BASH_SOURCE[0]}")"
+modules="${here}/modules"
+srcs="${here}/srcs-generated.json"
 
-srcs="$(dirname "${BASH_SOURCE[0]}")/srcs"
-mkdir -p "$srcs"
-
-for module in "${module_list[@]}"
-do
+while read -r module; do
+    if [[ -z "$module" ]]; then continue; fi
     url="https://invent.kde.org/qt/qt/${module}.git"
     nix-prefetch-git --url $url --rev refs/heads/kde/5.15 \
-        | jq '{url,rev,sha256,fetchLFS,fetchSubmodules,deepClone,leaveDotGit}' \
-        > "${srcs}/${module}.json"
-done
+        | jq "{key: \"${module}\", value: {url,rev,sha256}}"
+done < "$modules" | jq -s 'from_entries' > "${srcs}.tmp"
+
+mv "${srcs}.tmp" "$srcs"
diff --git a/pkgs/development/libraries/qt-5/5.15/modules b/pkgs/development/libraries/qt-5/5.15/modules
new file mode 100644
index 000000000000..d6ce8822d541
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/5.15/modules
@@ -0,0 +1,41 @@
+qt3d
+qtactiveqt
+qtandroidextras
+qtbase
+qtcharts
+qtconnectivity
+qtdatavis3d
+qtdeclarative
+qtdoc
+qtgamepad
+qtgraphicaleffects
+qtimageformats
+qtlocation
+qtlottie
+qtmacextras
+qtmultimedia
+qtnetworkauth
+qtpurchasing
+qtquick3d
+qtquickcontrols
+qtquickcontrols2
+qtquicktimeline
+qtremoteobjects
+qtscript
+qtscxml
+qtsensors
+qtserialbus
+qtserialport
+qtspeech
+qtsvg
+qttools
+qttranslations
+qtvirtualkeyboard
+qtwayland
+qtwebchannel
+qtwebglplugin
+qtwebsockets
+qtwebview
+qtwinextras
+qtx11extras
+qtxmlpatterns
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs-generated.json b/pkgs/development/libraries/qt-5/5.15/srcs-generated.json
new file mode 100644
index 000000000000..76c4237dcaf7
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/5.15/srcs-generated.json
@@ -0,0 +1,207 @@
+{
+  "qt3d": {
+    "url": "https://invent.kde.org/qt/qt/qt3d.git",
+    "rev": "7edec6e014de27b9dd03f63875c471aac606a918",
+    "sha256": "0qv4vhciigqd8bnqzrs7y71ls7jx1p9cal2rh78m42qgskk1ci59"
+  },
+  "qtactiveqt": {
+    "url": "https://invent.kde.org/qt/qt/qtactiveqt.git",
+    "rev": "f0d03da0e37a84029a4eae1733813521482ac1fb",
+    "sha256": "0llk76lf0mh4mzj7pwd8cs55wpmfq8v1bsdzvizb1sx0vfbjh8g6"
+  },
+  "qtandroidextras": {
+    "url": "https://invent.kde.org/qt/qt/qtandroidextras.git",
+    "rev": "8cce1098c59534352aa0f343ea73861f603ac04a",
+    "sha256": "130a1yda2m7pa10as3rccz84m3617422n6s51pdn4kp8p8rk7cs6"
+  },
+  "qtbase": {
+    "url": "https://invent.kde.org/qt/qt/qtbase.git",
+    "rev": "c9fde86b0a2440133bc08f4811b6ca793be47f0a",
+    "sha256": "1fqhdkv3sp3nbzqi2a5wvxn5d4v0xcrq2bl609bdyj4nx367a8wp"
+  },
+  "qtcharts": {
+    "url": "https://invent.kde.org/qt/qt/qtcharts.git",
+    "rev": "130463160b4923069eb98da49edaf7d93180f4f8",
+    "sha256": "19g35cddbfh307mk76wac1ps03warynlsj7xi8i596bxiaf7i4pw"
+  },
+  "qtconnectivity": {
+    "url": "https://invent.kde.org/qt/qt/qtconnectivity.git",
+    "rev": "69a87a9b831e36a578594a0a13130c384ad03121",
+    "sha256": "0ph07rdf9qfxnw3z2nqbmh6na65z0p2snmlzdw80amd7s0g255kw"
+  },
+  "qtdatavis3d": {
+    "url": "https://invent.kde.org/qt/qt/qtdatavis3d.git",
+    "rev": "c085311c02dd216e5a041b90c164d55b3cf3ce92",
+    "sha256": "0xya1m2csb42yisl90s9822p9q92n7ags909nlbapfsb49qwsqnj"
+  },
+  "qtdeclarative": {
+    "url": "https://invent.kde.org/qt/qt/qtdeclarative.git",
+    "rev": "55324650f9e759a43dce927f823c9858574106c3",
+    "sha256": "0cxz4pqvb8l0wqpc4hr0xmc72csqf7dpbbzdqgil9nyyg21ihkz0"
+  },
+  "qtdoc": {
+    "url": "https://invent.kde.org/qt/qt/qtdoc.git",
+    "rev": "897e90fe304d844beaf694b82a93a50237fa8b9e",
+    "sha256": "1c4m9vlgg6bfw7hwzanl5s4vslg0r7xiz50lanhqrlcrr9i36xs1"
+  },
+  "qtgamepad": {
+    "url": "https://invent.kde.org/qt/qt/qtgamepad.git",
+    "rev": "64afa18a0a1e9588060e2e6d917bb01ccdd48a81",
+    "sha256": "1h9yb0asprynnb2qyjbmyglrkk9f9v19g6zzpk0gmixrp0h8gk46"
+  },
+  "qtgraphicaleffects": {
+    "url": "https://invent.kde.org/qt/qt/qtgraphicaleffects.git",
+    "rev": "c36998dc1581167b12cc3de8e4ac68c2a5d9f76e",
+    "sha256": "0x11n2fym765z3gyb4xnfl7v6zrip1wjkkl6nx1bxaya173fvdw8"
+  },
+  "qtimageformats": {
+    "url": "https://invent.kde.org/qt/qt/qtimageformats.git",
+    "rev": "cb82c74310837fe4e832c8ab72176a5d63e4355f",
+    "sha256": "0j4cv5sa6mm3adcjw8cv6kbzrslmhjc1rgxqgc130l8vm3vmgbkr"
+  },
+  "qtlocation": {
+    "url": "https://invent.kde.org/qt/qt/qtlocation.git",
+    "rev": "861e372b6ad81570d4f496e42fb25a6699b72f2f",
+    "sha256": "1g24pg9v6sv5zf80r48innp3h4g0hss69hnr7ygfzfvfnmmn6g52"
+  },
+  "qtlottie": {
+    "url": "https://invent.kde.org/qt/qt/qtlottie.git",
+    "rev": "fa8c8bfc6742ab98b61d1351e054e0e73e9a42f4",
+    "sha256": "1xgykaw8qjnaip6h9jx0nfadc9amb6aclk758vm5pp43dvs5j96r"
+  },
+  "qtmacextras": {
+    "url": "https://invent.kde.org/qt/qt/qtmacextras.git",
+    "rev": "e72896968697e2a8af16a312e1560948e4c40f30",
+    "sha256": "1hndpbr1nnybn7frg76q99bk1c8fhvra6wjm0q78p4a8pinrvcms"
+  },
+  "qtmultimedia": {
+    "url": "https://invent.kde.org/qt/qt/qtmultimedia.git",
+    "rev": "bd29c87027637a013f2c5e3b549fcda84e4d7545",
+    "sha256": "11pz9zzrhsr3n78ga7l3kp3gi20rpxsa4iz3wclhcbcm2xr3nd94"
+  },
+  "qtnetworkauth": {
+    "url": "https://invent.kde.org/qt/qt/qtnetworkauth.git",
+    "rev": "53870ee9bb9117702cd1f11cb1c5d1cfc2d5394a",
+    "sha256": "0idaysqpwrghih7ijrm9hagj9jw3fy9nw539fr4d9rmcggnkkzn2"
+  },
+  "qtpurchasing": {
+    "url": "https://invent.kde.org/qt/qt/qtpurchasing.git",
+    "rev": "cbf444fb570ca4f4ca21d963d2ae4010f10d473e",
+    "sha256": "1cki7n62wqm3xxn36mka0y67ngn7jvjkrvr08vsassbjb7kfsmxp"
+  },
+  "qtquick3d": {
+    "url": "https://invent.kde.org/qt/qt/qtquick3d.git",
+    "rev": "3e3e53c834b25dc2959dd30f319d12d6f84ee1e3",
+    "sha256": "1b1khfg26zl3p28yvhwjfldqy3flh10pb5hm5z0av03rz7jy7l8s"
+  },
+  "qtquickcontrols": {
+    "url": "https://invent.kde.org/qt/qt/qtquickcontrols.git",
+    "rev": "cf3f6d7fec824cdf01f9b329ab3b92b1c0e0a420",
+    "sha256": "1vxp0kwigwhqyyfm0xg8llyd1l1f4l18hmk6xqkm57xpi15x55bc"
+  },
+  "qtquickcontrols2": {
+    "url": "https://invent.kde.org/qt/qt/qtquickcontrols2.git",
+    "rev": "be66bf9a5618c745d2a6ee2262967af6307b3b07",
+    "sha256": "11h3f3rb2kqgsw7njzhjwazw1k03v12i83irjndylafiaqw6c6ks"
+  },
+  "qtquicktimeline": {
+    "url": "https://invent.kde.org/qt/qt/qtquicktimeline.git",
+    "rev": "67503cdadea43b95ddad0de1a04951aff0ce1a07",
+    "sha256": "0h4b3ibcf6rsmqmcfbwbk9pbvw3b9cac8nx2538aqvnpyyp1vhid"
+  },
+  "qtremoteobjects": {
+    "url": "https://invent.kde.org/qt/qt/qtremoteobjects.git",
+    "rev": "4d6d1e35fb8e0cb900b5e5e9266edea51dc4f735",
+    "sha256": "1zbxl5jk7x8qklrnbbaikymyviigqdq7vf0wc8gzls4126vcx146"
+  },
+  "qtscript": {
+    "url": "https://invent.kde.org/qt/qt/qtscript.git",
+    "rev": "5cec94b2c1503f106f4ef4778d016410ebb86211",
+    "sha256": "1xdri98cw7m78k9kfb53cgh8wyz98q3i623jhhcv01rvy1zsf8m1"
+  },
+  "qtscxml": {
+    "url": "https://invent.kde.org/qt/qt/qtscxml.git",
+    "rev": "7a15000f42c7a3171719727cd056f82a78244ed7",
+    "sha256": "1i2ajsj9pb1s4lk4djj1h1ay9mkz1z3m75a747cspyc1p1iymipq"
+  },
+  "qtsensors": {
+    "url": "https://invent.kde.org/qt/qt/qtsensors.git",
+    "rev": "921a31375f29e429e95352b08b2b9dbfea663cb1",
+    "sha256": "1ijayk6lf34nwv7s3ib3cfqx9sjrmr1c6jnziwmxa1l6fy3ik4g8"
+  },
+  "qtserialbus": {
+    "url": "https://invent.kde.org/qt/qt/qtserialbus.git",
+    "rev": "8884c5e43df846deac5a0c7c290eeb633d6bfe32",
+    "sha256": "1ydb5x21j26pl58mr6klnwixkqx8h119nvnzvyawz83gji3ay3a5"
+  },
+  "qtserialport": {
+    "url": "https://invent.kde.org/qt/qt/qtserialport.git",
+    "rev": "941d1d8560d1f3e40077c251fbde6fd6a5b0f0d4",
+    "sha256": "0x7ly67gddmz0hqls9109bk4rgaa97ksyv24qk4brrhzkpr7q9cx"
+  },
+  "qtspeech": {
+    "url": "https://invent.kde.org/qt/qt/qtspeech.git",
+    "rev": "a0efc38377e5bf7eed2d354d1cb4d7a0d5dc7e1b",
+    "sha256": "1ljf45f65pfp8x367qnzl0ssz7n17cxhk29qvqpz9z7rh65zqix5"
+  },
+  "qtsvg": {
+    "url": "https://invent.kde.org/qt/qt/qtsvg.git",
+    "rev": "24128cdf8bef53eddf31a5709bbbc46293006b1c",
+    "sha256": "0vinjcbq4saxhlmvb5i93bzgg30qc3j8r2qfwrzaxc4vmfhfgi56"
+  },
+  "qttools": {
+    "url": "https://invent.kde.org/qt/qt/qttools.git",
+    "rev": "33693a928986006d79c1ee743733cde5966ac402",
+    "sha256": "02n0lppsp6g4s9bdvnfxpf7ndkbs9bzm0clcwvirwf2cd8q95a4n"
+  },
+  "qttranslations": {
+    "url": "https://invent.kde.org/qt/qt/qttranslations.git",
+    "rev": "8fbbdf21f127197f97b58c7d80d2fa2a59135638",
+    "sha256": "06r2jb2fsdr5fvxs748war0lr4mm3l3d3b37xc4n73y294vwrmn7"
+  },
+  "qtvirtualkeyboard": {
+    "url": "https://invent.kde.org/qt/qt/qtvirtualkeyboard.git",
+    "rev": "353b75b2e34bdae901625bbddf5c5e3f3e6c0de5",
+    "sha256": "12nv773zc05yrbai1z6i481yinih0kxcjzgm9pa0580qz69gd9a5"
+  },
+  "qtwayland": {
+    "url": "https://invent.kde.org/qt/qt/qtwayland.git",
+    "rev": "992833ca741efe8f533c61abfaf129a1d8bfcfee",
+    "sha256": "1w8mq38k6s0fncqv113bw1pc7g10ysfmsbyg23hxh9fr5q4ia4q7"
+  },
+  "qtwebchannel": {
+    "url": "https://invent.kde.org/qt/qt/qtwebchannel.git",
+    "rev": "47be9a51b01d9fd9e7f6dca81e98d4eedcec6d38",
+    "sha256": "167rp43c86xr4grzxs4bl46y6sf1q9xa0641mgp4r94g2ipxyc1d"
+  },
+  "qtwebglplugin": {
+    "url": "https://invent.kde.org/qt/qt/qtwebglplugin.git",
+    "rev": "550a8cee241bbf8c11863dec9587d579dcb1108b",
+    "sha256": "0p1y0b8zsm7rrkhhylndp282ghgki2cjrgc4n5zhjn732ahxg515"
+  },
+  "qtwebsockets": {
+    "url": "https://invent.kde.org/qt/qt/qtwebsockets.git",
+    "rev": "e7883bc64440b1ff4666272ac6eb710ee4bc221b",
+    "sha256": "1rj99y1f0wn6g1m2k53xkni5v79zgq25yv8b9wx2bz0n2r9iasca"
+  },
+  "qtwebview": {
+    "url": "https://invent.kde.org/qt/qt/qtwebview.git",
+    "rev": "920de5f1cd9f9001cfef1bfd2c19e6720793362f",
+    "sha256": "04hnqalabhypkd2hgl45jxf9p1p6dgjwlc5b7gs4f6588lafgd3f"
+  },
+  "qtwinextras": {
+    "url": "https://invent.kde.org/qt/qt/qtwinextras.git",
+    "rev": "3df03dab21f3e84d5a7274c64dd879854ca1bfe7",
+    "sha256": "12dkw982xcm7hxw3lxhg34wny4srbickxm9s3nz7bdyp9dmqnygx"
+  },
+  "qtx11extras": {
+    "url": "https://invent.kde.org/qt/qt/qtx11extras.git",
+    "rev": "3898f5484fd4864b047729bfeda9a1222f32364f",
+    "sha256": "04rp8arml19b03iybd7sa78dsdv7386m9ymmgqciwl13dhwjssra"
+  },
+  "qtxmlpatterns": {
+    "url": "https://invent.kde.org/qt/qt/qtxmlpatterns.git",
+    "rev": "189e28d0aff1f3d7960228ba318b83e3cadac98c",
+    "sha256": "0vs9j2i1dnlivcrzz175zz66ql1m8mrdqkglvyqjqv6cb7mpskrq"
+  }
+}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs.nix b/pkgs/development/libraries/qt-5/5.15/srcs.nix
new file mode 100644
index 000000000000..9527b8aa4071
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/5.15/srcs.nix
@@ -0,0 +1,25 @@
+{ lib, fetchgit }:
+
+let
+  version = "5.15.3";
+  overrides = {
+    qtscript.version = "5.15.4";
+  };
+
+  mk = name: args:
+    let
+      override = overrides.${name} or {};
+    in
+    {
+      version = override.version or version;
+      src = override.src or
+        fetchgit {
+          inherit (args) url rev sha256;
+          fetchLFS = false;
+          fetchSubmodules = false;
+          deepClone = false;
+          leaveDotGit = false;
+        };
+    };
+in
+lib.mapAttrs mk (lib.importJSON ./srcs-generated.json)
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/default.nix b/pkgs/development/libraries/qt-5/5.15/srcs/default.nix
deleted file mode 100644
index 929ab60d4d66..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  qt3d = { version = "5.15.3"; json = ./qt3d.json; };
-  qtactiveqt = { version = "5.15.3"; json = ./qtactiveqt.json; };
-  qtandroidextras = { version = "5.15.3"; json = ./qtandroidextras.json; };
-  qtbase = { version = "5.15.3"; json = ./qtbase.json; };
-  qtcharts = { version = "5.15.3"; json = ./qtcharts.json; };
-  qtconnectivity = { version = "5.15.3"; json = ./qtconnectivity.json; };
-  qtdatavis3d = { version = "5.15.3"; json = ./qtdatavis3d.json; };
-  qtdeclarative = { version = "5.15.3"; json = ./qtdeclarative.json; };
-  qtdoc = { version = "5.15.3"; json = ./qtdoc.json; };
-  qtgamepad = { version = "5.15.3"; json = ./qtgamepad.json; };
-  qtgraphicaleffects = { version = "5.15.3"; json = ./qtgraphicaleffects.json; };
-  qtimageformats = { version = "5.15.3"; json = ./qtimageformats.json; };
-  qtlocation = { version = "5.15.3"; json = ./qtlocation.json; };
-  qtlottie = { version = "5.15.3"; json = ./qtlottie.json; };
-  qtmacextras = { version = "5.15.3"; json = ./qtmacextras.json; };
-  qtmultimedia = { version = "5.15.3"; json = ./qtmultimedia.json; };
-  qtnetworkauth = { version = "5.15.3"; json = ./qtnetworkauth.json; };
-  qtpurchasing = { version = "5.15.3"; json = ./qtpurchasing.json; };
-  qtquick3d = { version = "5.15.3"; json = ./qtquick3d.json; };
-  qtquickcontrols = { version = "5.15.3"; json = ./qtquickcontrols.json; };
-  qtquickcontrols2 = { version = "5.15.3"; json = ./qtquickcontrols2.json; };
-  qtquicktimeline = { version = "5.15.3"; json = ./qtquicktimeline.json; };
-  qtremoteobjects = { version = "5.15.3"; json = ./qtremoteobjects.json; };
-  qtscript = { version = "5.15.4"; json = ./qtscript.json; };
-  qtscxml = { version = "5.15.3"; json = ./qtscxml.json; };
-  qtsensors = { version = "5.15.3"; json = ./qtsensors.json; };
-  qtserialbus = { version = "5.15.3"; json = ./qtserialbus.json; };
-  qtserialport = { version = "5.15.3"; json = ./qtserialport.json; };
-  qtspeech = { version = "5.15.3"; json = ./qtspeech.json; };
-  qtsvg = { version = "5.15.3"; json = ./qtsvg.json; };
-  qttools = { version = "5.15.3"; json = ./qttools.json; };
-  qttranslations = { version = "5.15.3"; json = ./qttranslations.json; };
-  qtvirtualkeyboard = { version = "5.15.3"; json = ./qtvirtualkeyboard.json; };
-  qtwayland = { version = "5.15.3"; json = ./qtwayland.json; };
-  qtwebchannel = { version = "5.15.3"; json = ./qtwebchannel.json; };
-  qtwebglplugin = { version = "5.15.3"; json = ./qtwebglplugin.json; };
-  qtwebsockets = { version = "5.15.3"; json = ./qtwebsockets.json; };
-  qtwebview = { version = "5.15.3"; json = ./qtwebview.json; };
-  qtwinextras = { version = "5.15.3"; json = ./qtwinextras.json; };
-  qtx11extras = { version = "5.15.3"; json = ./qtx11extras.json; };
-  qtxmlpatterns = { version = "5.15.3"; json = ./qtxmlpatterns.json; };
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qt3d.json b/pkgs/development/libraries/qt-5/5.15/srcs/qt3d.json
deleted file mode 100644
index 2beb42f0fe96..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qt3d.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qt3d.git",
-  "rev": "7edec6e014de27b9dd03f63875c471aac606a918",
-  "sha256": "0qv4vhciigqd8bnqzrs7y71ls7jx1p9cal2rh78m42qgskk1ci59",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtactiveqt.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtactiveqt.json
deleted file mode 100644
index 01e514ebb66d..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtactiveqt.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtactiveqt.git",
-  "rev": "f0d03da0e37a84029a4eae1733813521482ac1fb",
-  "sha256": "0llk76lf0mh4mzj7pwd8cs55wpmfq8v1bsdzvizb1sx0vfbjh8g6",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtandroidextras.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtandroidextras.json
deleted file mode 100644
index 62ceb5aa8f98..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtandroidextras.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtandroidextras.git",
-  "rev": "8cce1098c59534352aa0f343ea73861f603ac04a",
-  "sha256": "130a1yda2m7pa10as3rccz84m3617422n6s51pdn4kp8p8rk7cs6",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtbase.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtbase.json
deleted file mode 100644
index 37e249040f14..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtbase.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtbase.git",
-  "rev": "c9fde86b0a2440133bc08f4811b6ca793be47f0a",
-  "sha256": "1fqhdkv3sp3nbzqi2a5wvxn5d4v0xcrq2bl609bdyj4nx367a8wp",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtcharts.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtcharts.json
deleted file mode 100644
index 560489a6e217..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtcharts.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtcharts.git",
-  "rev": "130463160b4923069eb98da49edaf7d93180f4f8",
-  "sha256": "19g35cddbfh307mk76wac1ps03warynlsj7xi8i596bxiaf7i4pw",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtconnectivity.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtconnectivity.json
deleted file mode 100644
index c606975bfe51..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtconnectivity.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtconnectivity.git",
-  "rev": "69a87a9b831e36a578594a0a13130c384ad03121",
-  "sha256": "0ph07rdf9qfxnw3z2nqbmh6na65z0p2snmlzdw80amd7s0g255kw",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtdatavis3d.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtdatavis3d.json
deleted file mode 100644
index 278e3ec4df62..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtdatavis3d.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtdatavis3d.git",
-  "rev": "c085311c02dd216e5a041b90c164d55b3cf3ce92",
-  "sha256": "0xya1m2csb42yisl90s9822p9q92n7ags909nlbapfsb49qwsqnj",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtdeclarative.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtdeclarative.json
deleted file mode 100644
index 868c49c5a2ea..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtdeclarative.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtdeclarative.git",
-  "rev": "55324650f9e759a43dce927f823c9858574106c3",
-  "sha256": "0cxz4pqvb8l0wqpc4hr0xmc72csqf7dpbbzdqgil9nyyg21ihkz0",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtdoc.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtdoc.json
deleted file mode 100644
index c00f65fd10d3..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtdoc.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtdoc.git",
-  "rev": "897e90fe304d844beaf694b82a93a50237fa8b9e",
-  "sha256": "1c4m9vlgg6bfw7hwzanl5s4vslg0r7xiz50lanhqrlcrr9i36xs1",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtgamepad.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtgamepad.json
deleted file mode 100644
index f3cbee2dedc7..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtgamepad.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtgamepad.git",
-  "rev": "64afa18a0a1e9588060e2e6d917bb01ccdd48a81",
-  "sha256": "1h9yb0asprynnb2qyjbmyglrkk9f9v19g6zzpk0gmixrp0h8gk46",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtgraphicaleffects.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtgraphicaleffects.json
deleted file mode 100644
index c78f288919f9..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtgraphicaleffects.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtgraphicaleffects.git",
-  "rev": "c36998dc1581167b12cc3de8e4ac68c2a5d9f76e",
-  "sha256": "0x11n2fym765z3gyb4xnfl7v6zrip1wjkkl6nx1bxaya173fvdw8",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtimageformats.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtimageformats.json
deleted file mode 100644
index 28795710b1e9..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtimageformats.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtimageformats.git",
-  "rev": "cb82c74310837fe4e832c8ab72176a5d63e4355f",
-  "sha256": "0j4cv5sa6mm3adcjw8cv6kbzrslmhjc1rgxqgc130l8vm3vmgbkr",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtlocation.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtlocation.json
deleted file mode 100644
index 4ed826b65562..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtlocation.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtlocation.git",
-  "rev": "861e372b6ad81570d4f496e42fb25a6699b72f2f",
-  "sha256": "1g24pg9v6sv5zf80r48innp3h4g0hss69hnr7ygfzfvfnmmn6g52",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtlottie.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtlottie.json
deleted file mode 100644
index ed255997b77b..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtlottie.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtlottie.git",
-  "rev": "fa8c8bfc6742ab98b61d1351e054e0e73e9a42f4",
-  "sha256": "1xgykaw8qjnaip6h9jx0nfadc9amb6aclk758vm5pp43dvs5j96r",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtmacextras.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtmacextras.json
deleted file mode 100644
index 9aa1128ce26e..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtmacextras.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtmacextras.git",
-  "rev": "e72896968697e2a8af16a312e1560948e4c40f30",
-  "sha256": "1hndpbr1nnybn7frg76q99bk1c8fhvra6wjm0q78p4a8pinrvcms",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtmultimedia.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtmultimedia.json
deleted file mode 100644
index 93b26b6734eb..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtmultimedia.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtmultimedia.git",
-  "rev": "bd29c87027637a013f2c5e3b549fcda84e4d7545",
-  "sha256": "11pz9zzrhsr3n78ga7l3kp3gi20rpxsa4iz3wclhcbcm2xr3nd94",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtnetworkauth.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtnetworkauth.json
deleted file mode 100644
index fa0c49185f52..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtnetworkauth.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtnetworkauth.git",
-  "rev": "53870ee9bb9117702cd1f11cb1c5d1cfc2d5394a",
-  "sha256": "0idaysqpwrghih7ijrm9hagj9jw3fy9nw539fr4d9rmcggnkkzn2",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtpurchasing.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtpurchasing.json
deleted file mode 100644
index 90c086794cbe..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtpurchasing.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtpurchasing.git",
-  "rev": "cbf444fb570ca4f4ca21d963d2ae4010f10d473e",
-  "sha256": "1cki7n62wqm3xxn36mka0y67ngn7jvjkrvr08vsassbjb7kfsmxp",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtquick3d.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtquick3d.json
deleted file mode 100644
index 3cb8d7dcc809..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtquick3d.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtquick3d.git",
-  "rev": "3e3e53c834b25dc2959dd30f319d12d6f84ee1e3",
-  "sha256": "1b1khfg26zl3p28yvhwjfldqy3flh10pb5hm5z0av03rz7jy7l8s",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtquickcontrols.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtquickcontrols.json
deleted file mode 100644
index 6bd93cf62c32..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtquickcontrols.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtquickcontrols.git",
-  "rev": "cf3f6d7fec824cdf01f9b329ab3b92b1c0e0a420",
-  "sha256": "1vxp0kwigwhqyyfm0xg8llyd1l1f4l18hmk6xqkm57xpi15x55bc",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtquickcontrols2.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtquickcontrols2.json
deleted file mode 100644
index fcacda36609f..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtquickcontrols2.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtquickcontrols2.git",
-  "rev": "be66bf9a5618c745d2a6ee2262967af6307b3b07",
-  "sha256": "11h3f3rb2kqgsw7njzhjwazw1k03v12i83irjndylafiaqw6c6ks",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtquicktimeline.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtquicktimeline.json
deleted file mode 100644
index 3a99df32920b..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtquicktimeline.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtquicktimeline.git",
-  "rev": "67503cdadea43b95ddad0de1a04951aff0ce1a07",
-  "sha256": "0h4b3ibcf6rsmqmcfbwbk9pbvw3b9cac8nx2538aqvnpyyp1vhid",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtremoteobjects.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtremoteobjects.json
deleted file mode 100644
index 5b1aefb8d40a..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtremoteobjects.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtremoteobjects.git",
-  "rev": "4d6d1e35fb8e0cb900b5e5e9266edea51dc4f735",
-  "sha256": "1zbxl5jk7x8qklrnbbaikymyviigqdq7vf0wc8gzls4126vcx146",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtscript.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtscript.json
deleted file mode 100644
index 3aefd77854c5..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtscript.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtscript.git",
-  "rev": "5cec94b2c1503f106f4ef4778d016410ebb86211",
-  "sha256": "1xdri98cw7m78k9kfb53cgh8wyz98q3i623jhhcv01rvy1zsf8m1",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtscxml.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtscxml.json
deleted file mode 100644
index b792b71119cf..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtscxml.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtscxml.git",
-  "rev": "7a15000f42c7a3171719727cd056f82a78244ed7",
-  "sha256": "1i2ajsj9pb1s4lk4djj1h1ay9mkz1z3m75a747cspyc1p1iymipq",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtsensors.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtsensors.json
deleted file mode 100644
index 2d2e1c7ea689..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtsensors.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtsensors.git",
-  "rev": "921a31375f29e429e95352b08b2b9dbfea663cb1",
-  "sha256": "1ijayk6lf34nwv7s3ib3cfqx9sjrmr1c6jnziwmxa1l6fy3ik4g8",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtserialbus.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtserialbus.json
deleted file mode 100644
index cea79ff4c553..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtserialbus.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtserialbus.git",
-  "rev": "8884c5e43df846deac5a0c7c290eeb633d6bfe32",
-  "sha256": "1ydb5x21j26pl58mr6klnwixkqx8h119nvnzvyawz83gji3ay3a5",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtserialport.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtserialport.json
deleted file mode 100644
index a4e09c149052..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtserialport.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtserialport.git",
-  "rev": "941d1d8560d1f3e40077c251fbde6fd6a5b0f0d4",
-  "sha256": "0x7ly67gddmz0hqls9109bk4rgaa97ksyv24qk4brrhzkpr7q9cx",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtspeech.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtspeech.json
deleted file mode 100644
index 317bafe92c16..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtspeech.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtspeech.git",
-  "rev": "a0efc38377e5bf7eed2d354d1cb4d7a0d5dc7e1b",
-  "sha256": "1ljf45f65pfp8x367qnzl0ssz7n17cxhk29qvqpz9z7rh65zqix5",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtsvg.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtsvg.json
deleted file mode 100644
index 9e4d5b2ea870..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtsvg.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtsvg.git",
-  "rev": "24128cdf8bef53eddf31a5709bbbc46293006b1c",
-  "sha256": "0vinjcbq4saxhlmvb5i93bzgg30qc3j8r2qfwrzaxc4vmfhfgi56",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qttools.json b/pkgs/development/libraries/qt-5/5.15/srcs/qttools.json
deleted file mode 100644
index 9045142a54ee..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qttools.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qttools.git",
-  "rev": "33693a928986006d79c1ee743733cde5966ac402",
-  "sha256": "02n0lppsp6g4s9bdvnfxpf7ndkbs9bzm0clcwvirwf2cd8q95a4n",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qttranslations.json b/pkgs/development/libraries/qt-5/5.15/srcs/qttranslations.json
deleted file mode 100644
index 09e8ac32031a..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qttranslations.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qttranslations.git",
-  "rev": "8fbbdf21f127197f97b58c7d80d2fa2a59135638",
-  "sha256": "06r2jb2fsdr5fvxs748war0lr4mm3l3d3b37xc4n73y294vwrmn7",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtvirtualkeyboard.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtvirtualkeyboard.json
deleted file mode 100644
index 76a20b6ca5d5..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtvirtualkeyboard.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtvirtualkeyboard.git",
-  "rev": "353b75b2e34bdae901625bbddf5c5e3f3e6c0de5",
-  "sha256": "12nv773zc05yrbai1z6i481yinih0kxcjzgm9pa0580qz69gd9a5",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtwayland.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtwayland.json
deleted file mode 100644
index 25b267c66c1f..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtwayland.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtwayland.git",
-  "rev": "992833ca741efe8f533c61abfaf129a1d8bfcfee",
-  "sha256": "1w8mq38k6s0fncqv113bw1pc7g10ysfmsbyg23hxh9fr5q4ia4q7",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtwebchannel.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtwebchannel.json
deleted file mode 100644
index fa6ac0bd1b74..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtwebchannel.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtwebchannel.git",
-  "rev": "47be9a51b01d9fd9e7f6dca81e98d4eedcec6d38",
-  "sha256": "167rp43c86xr4grzxs4bl46y6sf1q9xa0641mgp4r94g2ipxyc1d",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtwebglplugin.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtwebglplugin.json
deleted file mode 100644
index 386a8aa143d2..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtwebglplugin.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtwebglplugin.git",
-  "rev": "550a8cee241bbf8c11863dec9587d579dcb1108b",
-  "sha256": "0p1y0b8zsm7rrkhhylndp282ghgki2cjrgc4n5zhjn732ahxg515",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtwebsockets.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtwebsockets.json
deleted file mode 100644
index 23c2c9ae5384..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtwebsockets.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtwebsockets.git",
-  "rev": "e7883bc64440b1ff4666272ac6eb710ee4bc221b",
-  "sha256": "1rj99y1f0wn6g1m2k53xkni5v79zgq25yv8b9wx2bz0n2r9iasca",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtwebview.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtwebview.json
deleted file mode 100644
index 27a93a97da54..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtwebview.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtwebview.git",
-  "rev": "920de5f1cd9f9001cfef1bfd2c19e6720793362f",
-  "sha256": "04hnqalabhypkd2hgl45jxf9p1p6dgjwlc5b7gs4f6588lafgd3f",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtwinextras.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtwinextras.json
deleted file mode 100644
index 30847e67e560..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtwinextras.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtwinextras.git",
-  "rev": "3df03dab21f3e84d5a7274c64dd879854ca1bfe7",
-  "sha256": "12dkw982xcm7hxw3lxhg34wny4srbickxm9s3nz7bdyp9dmqnygx",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtx11extras.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtx11extras.json
deleted file mode 100644
index 4c4d665e287a..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtx11extras.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtx11extras.git",
-  "rev": "3898f5484fd4864b047729bfeda9a1222f32364f",
-  "sha256": "04rp8arml19b03iybd7sa78dsdv7386m9ymmgqciwl13dhwjssra",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs/qtxmlpatterns.json b/pkgs/development/libraries/qt-5/5.15/srcs/qtxmlpatterns.json
deleted file mode 100644
index 6363cb262967..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs/qtxmlpatterns.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "url": "https://invent.kde.org/qt/qt/qtxmlpatterns.git",
-  "rev": "189e28d0aff1f3d7960228ba318b83e3cadac98c",
-  "sha256": "0vs9j2i1dnlivcrzz175zz66ql1m8mrdqkglvyqjqv6cb7mpskrq",
-  "fetchLFS": false,
-  "fetchSubmodules": false,
-  "deepClone": false,
-  "leaveDotGit": false
-}
