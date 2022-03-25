From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt515: use the officially released 5.15.3 tarballs
Date: Fri, 25 Mar 2022 16:51:17 +0000
Message-ID: <165768.patch.5495dab266c1@nixpkgs.nixlore.dev>
In-Reply-To: <165768@nixpkgs.nixlore.dev>
References: <165768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165768/commits/5495dab266c12cf66e766109596396f18f37b8ff
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/fetch-kde-qt.sh           |   2 +-
 .../libraries/qt-5/5.15/default.nix           |  58 ++-
 pkgs/development/libraries/qt-5/5.15/fetch.sh |  19 +-
 .../libraries/qt-5/5.15/srcs-generated.json   | 207 ---------
 pkgs/development/libraries/qt-5/5.15/srcs.nix | 436 +++++++++++++++---
 5 files changed, 425 insertions(+), 297 deletions(-)
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/srcs-generated.json

diff --git a/maintainers/scripts/fetch-kde-qt.sh b/maintainers/scripts/fetch-kde-qt.sh
index 22d78151978b..af361acc9766 100755
--- a/maintainers/scripts/fetch-kde-qt.sh
+++ b/maintainers/scripts/fetch-kde-qt.sh
@@ -21,7 +21,7 @@ find . -type f | while read src; do
     # Sanitize file name
     filename=$(basename "$src" | tr '@' '_')
     nameVersion="${filename%.tar.*}"
-    name=$(echo "$nameVersion" | sed -e 's,-[[:digit:]].*,,' | sed -e 's,-opensource-src$,,' | sed -e 's,-everywhere-src$,,')
+    name=$(echo "$nameVersion" | sed -e 's,-[[:digit:]].*,,' | sed -e 's,-everywhere-opensource-src$,,' | sed -e 's,-opensource-src$,,' | sed -e 's,-everywhere-src$,,')
     version=$(echo "$nameVersion" | sed -e 's,^\([[:alpha:]][[:alnum:]]*-\)\+,,')
     echo "$name,$version,$src,$filename" >>$csv
 done
diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index 5943a80a701e..5631993bb7e2 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -2,8 +2,15 @@
 
 # Updates
 
-Run `./fetch.sh` to update package sources from Git.
-Check for any minor version changes.
+Before a major version update, make a copy of this directory. (We like to
+keep the old version around for a short time after major updates.) Add a
+top-level attribute to `top-level/all-packages.nix`.
+
+1. Update the URL in `pkgs/development/libraries/qt-5/$VERSION/fetch.sh`.
+2. From the top of the Nixpkgs tree, run
+   `./maintainers/scripts/fetch-kde-qt.sh pkgs/development/libraries/qt-5/$VERSION`.
+3. Check that the new packages build correctly.
+4. Commit the changes and open a pull request.
 
 */
 
@@ -21,10 +28,51 @@ Check for any minor version changes.
 
 let
 
-  srcs = import ./srcs.nix { inherit lib fetchgit fetchFromGitHub; };
-
   qtCompatVersion = srcs.qtbase.version;
 
+  mirror = "https://download.qt.io";
+  srcs = import ./srcs.nix { inherit fetchurl; inherit mirror; } // {
+    # override qtwebengine to use the latest released version
+    qtwebengine = rec {
+      src = fetchgit {
+        url = "https://github.com/qt/qtwebengine.git";
+        sha256 = "0c8w7hhjy2y7q8v0g87sj7wbvj2mnyb9dpi78h43q1418dqrjwjj";
+        rev = "v${version}-lts";
+        fetchSubmodules = true;
+        leaveDotGit = true;
+        name = "qtwebengine-${version}.tar.gz";
+        postFetch = ''
+          # remove submodule .git directory
+          rm -rf "$out/src/3rdparty/.git"
+
+          # compress to not exceed the 2GB output limit
+          # try to make a deterministic tarball
+          tar -I 'gzip -n' \
+            --sort=name \
+            --mtime=1970-01-01 \
+            --owner=root --group=root \
+            --numeric-owner --mode=go=rX,u+rw,a-s \
+            --transform='s@^@source/@' \
+            -cf temp  -C "$out" .
+          rm -r "$out"
+          mv temp "$out"
+        '';
+      };
+      version = "5.15.8";
+    };
+    # qtwebkit does not have an official release tarball on the qt mirror and is
+    # mostly maintained by the community.
+    qtwebkit = rec {
+      src = fetchFromGitHub {
+        owner = "qt";
+        repo = "qtwebkit";
+        rev = "v${version}";
+        sha256 = "0x8rng96h19xirn7qkz3lydal6v4vn00bcl0s3brz36dfs0z8wpg";
+      };
+      version = "5.212.0-alpha4";
+    };
+  };
+
   patches = {
     qtbase = lib.optionals stdenv.isDarwin [
       ./qtbase.patch.d/0001-qtbase-mkspecs-mac.patch
@@ -117,7 +165,7 @@ let
         patches = patches.qtbase;
         inherit bison cups harfbuzz libGL;
         withGtk3 = !stdenv.isDarwin; inherit dconf gtk3;
-        inherit developerBuild decryptSslTraffic;
+        inherit debug developerBuild decryptSslTraffic;
         inherit (darwin.apple_sdk.frameworks) AGL AppKit ApplicationServices Carbon Cocoa CoreAudio CoreBluetooth
           CoreLocation CoreServices DiskArbitration Foundation OpenGL MetalKit IOKit;
         inherit (darwin) libobjc;
diff --git a/pkgs/development/libraries/qt-5/5.15/fetch.sh b/pkgs/development/libraries/qt-5/5.15/fetch.sh
index dcada3649078..90edf5fb242b 100755
--- a/pkgs/development/libraries/qt-5/5.15/fetch.sh
+++ b/pkgs/development/libraries/qt-5/5.15/fetch.sh
@@ -1,17 +1,2 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nix-prefetch-scripts jq
-
-set -eox pipefail
-
-here="$(dirname "${BASH_SOURCE[0]}")"
-modules="${here}/modules"
-srcs="${here}/srcs-generated.json"
-
-while read -r module; do
-    if [[ -z "$module" ]]; then continue; fi
-    url="https://invent.kde.org/qt/qt/${module}.git"
-    nix-prefetch-git --url $url --rev refs/heads/kde/5.15 \
-        | jq "{key: \"${module}\", value: {url,rev,sha256}}"
-done < "$modules" | jq -s 'from_entries' > "${srcs}.tmp"
-
-mv "${srcs}.tmp" "$srcs"
+WGET_ARGS=( https://download.qt.io/archive/qt/5.15/5.15.3/submodules/ \
+            -A 'qt*.tar.xz' )
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs-generated.json b/pkgs/development/libraries/qt-5/5.15/srcs-generated.json
deleted file mode 100644
index 8bf6386c4c60..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/srcs-generated.json
+++ /dev/null
@@ -1,207 +0,0 @@
-{
-  "qt3d": {
-    "url": "https://invent.kde.org/qt/qt/qt3d.git",
-    "rev": "dba14d48611b9e9d59576172658779ab4a39b416",
-    "sha256": "1w2m1rm6mhj9qbanak36rqvc30x495zvj7mh2syy1yd29by0g5i8"
-  },
-  "qtactiveqt": {
-    "url": "https://invent.kde.org/qt/qt/qtactiveqt.git",
-    "rev": "f0d03da0e37a84029a4eae1733813521482ac1fb",
-    "sha256": "0llk76lf0mh4mzj7pwd8cs55wpmfq8v1bsdzvizb1sx0vfbjh8g6"
-  },
-  "qtandroidextras": {
-    "url": "https://invent.kde.org/qt/qt/qtandroidextras.git",
-    "rev": "8cce1098c59534352aa0f343ea73861f603ac04a",
-    "sha256": "130a1yda2m7pa10as3rccz84m3617422n6s51pdn4kp8p8rk7cs6"
-  },
-  "qtbase": {
-    "url": "https://invent.kde.org/qt/qt/qtbase.git",
-    "rev": "d16bf02a11953dcac01dca73e6f3778f293adefe",
-    "sha256": "0rpyd5r60707lzfmfi3y501c7is1gzhh30bframsy8bwglck2hjj"
-  },
-  "qtcharts": {
-    "url": "https://invent.kde.org/qt/qt/qtcharts.git",
-    "rev": "130463160b4923069eb98da49edaf7d93180f4f8",
-    "sha256": "19g35cddbfh307mk76wac1ps03warynlsj7xi8i596bxiaf7i4pw"
-  },
-  "qtconnectivity": {
-    "url": "https://invent.kde.org/qt/qt/qtconnectivity.git",
-    "rev": "5e9ca5d36d65dadb98ef90013a1dcf15fbd7ae26",
-    "sha256": "1lpiq3svlnj8f8apd12if11sng7k0l8y6vhr317srzz4dd77cfry"
-  },
-  "qtdatavis3d": {
-    "url": "https://invent.kde.org/qt/qt/qtdatavis3d.git",
-    "rev": "c085311c02dd216e5a041b90c164d55b3cf3ce92",
-    "sha256": "0xya1m2csb42yisl90s9822p9q92n7ags909nlbapfsb49qwsqnj"
-  },
-  "qtdeclarative": {
-    "url": "https://invent.kde.org/qt/qt/qtdeclarative.git",
-    "rev": "1d49a5b678957adde7e2db23a485a3f48157bc8f",
-    "sha256": "1wdpgh23mdn0nny9c837iyg9kszc3m4cdmaanf8glymkzn0rkd8w"
-  },
-  "qtdoc": {
-    "url": "https://invent.kde.org/qt/qt/qtdoc.git",
-    "rev": "897e90fe304d844beaf694b82a93a50237fa8b9e",
-    "sha256": "1c4m9vlgg6bfw7hwzanl5s4vslg0r7xiz50lanhqrlcrr9i36xs1"
-  },
-  "qtgamepad": {
-    "url": "https://invent.kde.org/qt/qt/qtgamepad.git",
-    "rev": "64afa18a0a1e9588060e2e6d917bb01ccdd48a81",
-    "sha256": "1h9yb0asprynnb2qyjbmyglrkk9f9v19g6zzpk0gmixrp0h8gk46"
-  },
-  "qtgraphicaleffects": {
-    "url": "https://invent.kde.org/qt/qt/qtgraphicaleffects.git",
-    "rev": "c36998dc1581167b12cc3de8e4ac68c2a5d9f76e",
-    "sha256": "0x11n2fym765z3gyb4xnfl7v6zrip1wjkkl6nx1bxaya173fvdw8"
-  },
-  "qtimageformats": {
-    "url": "https://invent.kde.org/qt/qt/qtimageformats.git",
-    "rev": "cb82c74310837fe4e832c8ab72176a5d63e4355f",
-    "sha256": "0j4cv5sa6mm3adcjw8cv6kbzrslmhjc1rgxqgc130l8vm3vmgbkr"
-  },
-  "qtlocation": {
-    "url": "https://invent.kde.org/qt/qt/qtlocation.git",
-    "rev": "861e372b6ad81570d4f496e42fb25a6699b72f2f",
-    "sha256": "1g24pg9v6sv5zf80r48innp3h4g0hss69hnr7ygfzfvfnmmn6g52"
-  },
-  "qtlottie": {
-    "url": "https://invent.kde.org/qt/qt/qtlottie.git",
-    "rev": "fa8c8bfc6742ab98b61d1351e054e0e73e9a42f4",
-    "sha256": "1xgykaw8qjnaip6h9jx0nfadc9amb6aclk758vm5pp43dvs5j96r"
-  },
-  "qtmacextras": {
-    "url": "https://invent.kde.org/qt/qt/qtmacextras.git",
-    "rev": "e72896968697e2a8af16a312e1560948e4c40f30",
-    "sha256": "1hndpbr1nnybn7frg76q99bk1c8fhvra6wjm0q78p4a8pinrvcms"
-  },
-  "qtmultimedia": {
-    "url": "https://invent.kde.org/qt/qt/qtmultimedia.git",
-    "rev": "bd29c87027637a013f2c5e3b549fcda84e4d7545",
-    "sha256": "11pz9zzrhsr3n78ga7l3kp3gi20rpxsa4iz3wclhcbcm2xr3nd94"
-  },
-  "qtnetworkauth": {
-    "url": "https://invent.kde.org/qt/qt/qtnetworkauth.git",
-    "rev": "53870ee9bb9117702cd1f11cb1c5d1cfc2d5394a",
-    "sha256": "0idaysqpwrghih7ijrm9hagj9jw3fy9nw539fr4d9rmcggnkkzn2"
-  },
-  "qtpurchasing": {
-    "url": "https://invent.kde.org/qt/qt/qtpurchasing.git",
-    "rev": "cbf444fb570ca4f4ca21d963d2ae4010f10d473e",
-    "sha256": "1cki7n62wqm3xxn36mka0y67ngn7jvjkrvr08vsassbjb7kfsmxp"
-  },
-  "qtquick3d": {
-    "url": "https://invent.kde.org/qt/qt/qtquick3d.git",
-    "rev": "3e3e53c834b25dc2959dd30f319d12d6f84ee1e3",
-    "sha256": "1b1khfg26zl3p28yvhwjfldqy3flh10pb5hm5z0av03rz7jy7l8s"
-  },
-  "qtquickcontrols": {
-    "url": "https://invent.kde.org/qt/qt/qtquickcontrols.git",
-    "rev": "cf3f6d7fec824cdf01f9b329ab3b92b1c0e0a420",
-    "sha256": "1vxp0kwigwhqyyfm0xg8llyd1l1f4l18hmk6xqkm57xpi15x55bc"
-  },
-  "qtquickcontrols2": {
-    "url": "https://invent.kde.org/qt/qt/qtquickcontrols2.git",
-    "rev": "d8d6b14b9907adbc6ce307d52be34aaa761a58fa",
-    "sha256": "15c7nrvvn7qc3l7kdbl5wdpazqwv8zvg1aij2jvcrhbymn0zl3mc"
-  },
-  "qtquicktimeline": {
-    "url": "https://invent.kde.org/qt/qt/qtquicktimeline.git",
-    "rev": "67503cdadea43b95ddad0de1a04951aff0ce1a07",
-    "sha256": "0h4b3ibcf6rsmqmcfbwbk9pbvw3b9cac8nx2538aqvnpyyp1vhid"
-  },
-  "qtremoteobjects": {
-    "url": "https://invent.kde.org/qt/qt/qtremoteobjects.git",
-    "rev": "4d6d1e35fb8e0cb900b5e5e9266edea51dc4f735",
-    "sha256": "1zbxl5jk7x8qklrnbbaikymyviigqdq7vf0wc8gzls4126vcx146"
-  },
-  "qtscript": {
-    "url": "https://invent.kde.org/qt/qt/qtscript.git",
-    "rev": "5cec94b2c1503f106f4ef4778d016410ebb86211",
-    "sha256": "1xdri98cw7m78k9kfb53cgh8wyz98q3i623jhhcv01rvy1zsf8m1"
-  },
-  "qtscxml": {
-    "url": "https://invent.kde.org/qt/qt/qtscxml.git",
-    "rev": "7a15000f42c7a3171719727cd056f82a78244ed7",
-    "sha256": "1i2ajsj9pb1s4lk4djj1h1ay9mkz1z3m75a747cspyc1p1iymipq"
-  },
-  "qtsensors": {
-    "url": "https://invent.kde.org/qt/qt/qtsensors.git",
-    "rev": "921a31375f29e429e95352b08b2b9dbfea663cb1",
-    "sha256": "1ijayk6lf34nwv7s3ib3cfqx9sjrmr1c6jnziwmxa1l6fy3ik4g8"
-  },
-  "qtserialbus": {
-    "url": "https://invent.kde.org/qt/qt/qtserialbus.git",
-    "rev": "8884c5e43df846deac5a0c7c290eeb633d6bfe32",
-    "sha256": "1ydb5x21j26pl58mr6klnwixkqx8h119nvnzvyawz83gji3ay3a5"
-  },
-  "qtserialport": {
-    "url": "https://invent.kde.org/qt/qt/qtserialport.git",
-    "rev": "941d1d8560d1f3e40077c251fbde6fd6a5b0f0d4",
-    "sha256": "0x7ly67gddmz0hqls9109bk4rgaa97ksyv24qk4brrhzkpr7q9cx"
-  },
-  "qtspeech": {
-    "url": "https://invent.kde.org/qt/qt/qtspeech.git",
-    "rev": "a0efc38377e5bf7eed2d354d1cb4d7a0d5dc7e1b",
-    "sha256": "1ljf45f65pfp8x367qnzl0ssz7n17cxhk29qvqpz9z7rh65zqix5"
-  },
-  "qtsvg": {
-    "url": "https://invent.kde.org/qt/qt/qtsvg.git",
-    "rev": "728012f7762ecd5762d493f8796907c6456f31e7",
-    "sha256": "1ldizgybl4fp95xlzf103hqmsqdmr3jbx048jyxcb5gjd3pbwh7p"
-  },
-  "qttools": {
-    "url": "https://invent.kde.org/qt/qt/qttools.git",
-    "rev": "33693a928986006d79c1ee743733cde5966ac402",
-    "sha256": "02n0lppsp6g4s9bdvnfxpf7ndkbs9bzm0clcwvirwf2cd8q95a4n"
-  },
-  "qttranslations": {
-    "url": "https://invent.kde.org/qt/qt/qttranslations.git",
-    "rev": "8fbbdf21f127197f97b58c7d80d2fa2a59135638",
-    "sha256": "06r2jb2fsdr5fvxs748war0lr4mm3l3d3b37xc4n73y294vwrmn7"
-  },
-  "qtvirtualkeyboard": {
-    "url": "https://invent.kde.org/qt/qt/qtvirtualkeyboard.git",
-    "rev": "98d1fd864cbb6c7c012c4139118808af110fb8f0",
-    "sha256": "07xjmhca7z5bva03zk73d948qz0a3wnn4kvyy6j4cnp3w5giz5kc"
-  },
-  "qtwayland": {
-    "url": "https://invent.kde.org/qt/qt/qtwayland.git",
-    "rev": "214f7ab9d3384a4123f14d9f6cd0205cf0aaa794",
-    "sha256": "1qd64w5c16gmpgi936dfjc0pn1a1rbs752k8lfqv2xwysx7qkqwi"
-  },
-  "qtwebchannel": {
-    "url": "https://invent.kde.org/qt/qt/qtwebchannel.git",
-    "rev": "fa8b07105b5e274daaa8adcc129fa4aa0447f9f7",
-    "sha256": "0mggqa8kixknbm1p5i5lkrmkj1na3b2xflj011dkjbj8wb78i42n"
-  },
-  "qtwebglplugin": {
-    "url": "https://invent.kde.org/qt/qt/qtwebglplugin.git",
-    "rev": "550a8cee241bbf8c11863dec9587d579dcb1108b",
-    "sha256": "0p1y0b8zsm7rrkhhylndp282ghgki2cjrgc4n5zhjn732ahxg515"
-  },
-  "qtwebsockets": {
-    "url": "https://invent.kde.org/qt/qt/qtwebsockets.git",
-    "rev": "b13b56904b76e96ea52d0efe56395acc94b17d96",
-    "sha256": "047asrq7c44v7cn2d7c5zba47qzpsb6nidba77i2xn7gqlfv6z3b"
-  },
-  "qtwebview": {
-    "url": "https://invent.kde.org/qt/qt/qtwebview.git",
-    "rev": "920de5f1cd9f9001cfef1bfd2c19e6720793362f",
-    "sha256": "04hnqalabhypkd2hgl45jxf9p1p6dgjwlc5b7gs4f6588lafgd3f"
-  },
-  "qtwinextras": {
-    "url": "https://invent.kde.org/qt/qt/qtwinextras.git",
-    "rev": "3df03dab21f3e84d5a7274c64dd879854ca1bfe7",
-    "sha256": "12dkw982xcm7hxw3lxhg34wny4srbickxm9s3nz7bdyp9dmqnygx"
-  },
-  "qtx11extras": {
-    "url": "https://invent.kde.org/qt/qt/qtx11extras.git",
-    "rev": "3898f5484fd4864b047729bfeda9a1222f32364f",
-    "sha256": "04rp8arml19b03iybd7sa78dsdv7386m9ymmgqciwl13dhwjssra"
-  },
-  "qtxmlpatterns": {
-    "url": "https://invent.kde.org/qt/qt/qtxmlpatterns.git",
-    "rev": "189e28d0aff1f3d7960228ba318b83e3cadac98c",
-    "sha256": "0vs9j2i1dnlivcrzz175zz66ql1m8mrdqkglvyqjqv6cb7mpskrq"
-  }
-}
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs.nix b/pkgs/development/libraries/qt-5/5.15/srcs.nix
index 7cba1ae63f96..ce88dd4e94ff 100644
--- a/pkgs/development/libraries/qt-5/5.15/srcs.nix
+++ b/pkgs/development/libraries/qt-5/5.15/srcs.nix
@@ -1,72 +1,374 @@
-{ lib, fetchgit, fetchFromGitHub }:
+# DO NOT EDIT! This file is generated automatically.
+# Command: ./maintainers/scripts/fetch-kde-qt.sh pkgs/development/libraries/qt-5/5.15
+{ fetchurl, mirror }:
 
-let
-  version = "5.15.3";
-  overrides = {
-    qtscript.version = "5.15.4";
+{
+  qt3d = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qt3d-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "1k5lkc6fiwx9rznq9vv383hhcglva7f1v3pkzis7g1jwjh6g5d9l";
+      name = "qt3d-everywhere-opensource-src-5.15.3.tar.xz";
+    };
   };
-
-  mk = name: args:
-    let
-      override = overrides.${name} or {};
-    in
-    {
-      version = override.version or version;
-      src = override.src or
-        fetchgit {
-          inherit (args) url rev sha256;
-          fetchLFS = false;
-          fetchSubmodules = false;
-          deepClone = false;
-          leaveDotGit = false;
-        };
-    };
-in
-lib.mapAttrs mk (lib.importJSON ./srcs-generated.json)
-// {
-  # qtwebkit does not have an official release tarball on the qt mirror and is
-  # mostly maintained by the community.
-  qtwebkit = rec {
-    src = fetchFromGitHub {
-      owner = "qt";
-      repo = "qtwebkit";
-      rev = "v${version}";
-      sha256 = "0x8rng96h19xirn7qkz3lydal6v4vn00bcl0s3brz36dfs0z8wpg";
-    };
-    version = "5.212.0-alpha4";
+  qtactiveqt = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtactiveqt-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "02qd4wxkfhgixaf7z757jb972cx27r5qhp8fys5mk0i6ndlr4an8";
+      name = "qtactiveqt-everywhere-opensource-src-5.15.3.tar.xz";
+    };
   };
-
-  qtwebengine =
-    let
-      branchName = "5.15.8";
-      rev = "v${branchName}-lts";
-    in
-    {
-      version = branchName;
-
-      src = fetchgit {
-        url = "https://github.com/qt/qtwebengine.git";
-        sha256 = "04xhg5qpnxm8hzgkanml45za64c9i5pbxhki2l2wcq4b4y7f3hyr";
-        inherit rev branchName;
-        fetchSubmodules = true;
-        leaveDotGit = true;
-        name = "qtwebengine-${lib.substring 0 7 rev}.tar.gz";
-        postFetch = ''
-          # remove submodule .git directory
-          rm -rf "$out/src/3rdparty/.git"
-
-          # compress to not exceed the 2GB output limit
-          # try to make a deterministic tarball
-          tar -I 'gzip -n' \
-            --sort=name \
-            --mtime=1970-01-01 \
-            --owner=root --group=root \
-            --numeric-owner --mode=go=rX,u+rw,a-s \
-            --transform='s@^@source/@' \
-            -cf temp  -C "$out" .
-          rm -r "$out"
-          mv temp "$out"
-        '';
-      };
+  qtandroidextras = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtandroidextras-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "14li461wyq04pvz7g5badj7izvwqzizf4g3wdzn26pyffj2sy1kl";
+      name = "qtandroidextras-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtbase = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtbase-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "1dm0yf3rfn2mqgazv4bgkfz8sswwc6qqkdnp5dcw2ljx6z4lwf96";
+      name = "qtbase-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtcharts = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtcharts-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "1br32sv4nx9xcv43hsk0vvvkipxrr10qf2ds9hpx8ha6lv6qbkxc";
+      name = "qtcharts-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtcoap = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtcoap-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "1kdkrvmbc0kw4l4nmh82zwcw4m30lnzknbr5y05pm0r5nra8pgjx";
+      name = "qtcoap-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtconnectivity = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtconnectivity-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "1hb5y90zv6qrxl50achpnrihx4lk4h7aq1dg00lbwj1jmhfxlzzi";
+      name = "qtconnectivity-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtdatavis3d = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtdatavis3d-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "1n5a8rpf22y7dzw250xwb3l0nhl8wbaimlzw1qj14rcx4fvky4np";
+      name = "qtdatavis3d-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtdeclarative = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtdeclarative-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "0qj06z21clmrvf6r4lq4z565x9kwrwn48rl457wds6s5m9f5mw9k";
+      name = "qtdeclarative-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtdoc = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtdoc-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "0hqhg4g3mqysybmh9cclxbmczzb3v04gsvrjyxclm5pawanlpw1f";
+      name = "qtdoc-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtgamepad = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtgamepad-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "0gqczl8jkww1shq4nffszzn8h1iakbgdxf5kbbkd5jcv1zrvzgfy";
+      name = "qtgamepad-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtgraphicaleffects = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtgraphicaleffects-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "0swgc8g5zbsg6b7ihnl796psalgl4i751px9ir7lpcib41gqakp2";
+      name = "qtgraphicaleffects-everywhere-opensource-src-5.15.3.tar.xz";
     };
+  };
+  qtimageformats = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtimageformats-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "08p2ahm58ah173bl2jkj7rr2lv4wd1z1agbfibcx2agi1j4ijxkl";
+      name = "qtimageformats-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtknx = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtknx-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "13cgg1bcgqpn9677pdhwxk37aqm8y5fzasbk6lx8kqvk76rf6r3r";
+      name = "qtknx-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtlocation = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtlocation-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "1gbb5ji0is9ijz95pxgj6vl4n9ki3pa7ic9i06gfdy2fzp62i7x6";
+      name = "qtlocation-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtlottie = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtlottie-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "140lrjhhrlxla764lbywlxzw6gk7fwv8chrb6ims6cf8a3kabrfs";
+      name = "qtlottie-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtmacextras = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtmacextras-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "11yqi99g3hw7vijs7xigzvvjpsrcq57kixsq7j7amh1ngc608kcv";
+      name = "qtmacextras-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtmqtt = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtmqtt-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "0nyh9s0kp432vdq0al0caxsmjizsk1j72vnfibcf2xp7idgyr1mh";
+      name = "qtmqtt-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtmultimedia = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtmultimedia-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "1w06wq6ffndq5jvd9irr1dkrps610vjrsnyi9w3sl25q40vs7fif";
+      name = "qtmultimedia-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtnetworkauth = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtnetworkauth-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "08p5pr862xy75k27iy93f1kj0vq41mzp9b86f0a09pai0ak6v7pv";
+      name = "qtnetworkauth-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtopcua = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtopcua-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "1pnbjv7qciqilyivjndz6bmqpby0hjby72ais24q2z3vy4kllj2a";
+      name = "qtopcua-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtpurchasing = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtpurchasing-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "1x62kbhw9hjlxv4livr9wca48ly18d2bz0aic88298jz1hvl3yhb";
+      name = "qtpurchasing-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtquick3d = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtquick3d-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "1bff10xgx1andnpicfcg9baikppqflw7rgqh0jcbja3xjm2mcsi3";
+      name = "qtquick3d-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtquickcontrols = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtquickcontrols-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "1w1h0bj4qif43b6z94njl1zn800d4k7f6fsyrg2f9zca5v7ayd20";
+      name = "qtquickcontrols-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtquickcontrols2 = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtquickcontrols2-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "0bsnmx32qrqrndqxygp3c5naw0x4b5j121d8qks1inf3b2zfk59v";
+      name = "qtquickcontrols2-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtquicktimeline = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtquicktimeline-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "1k7295107w33ffdi8246fjf3qnb4dr612zhnjnhbgk7f98qqc8lz";
+      name = "qtquicktimeline-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtremoteobjects = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtremoteobjects-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "0g0jdd32w69n145b5ixahkivvy3fagdwwikp7ky9lrcra7axwd2y";
+      name = "qtremoteobjects-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtscript = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtscript-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "0g1l836m01vn63x7vphc3qff593042zg22sjnkyh6wagswakh17h";
+      name = "qtscript-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtscxml = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtscxml-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "0kkwfjh0vfdy96ijkcxirilv20qil172ag0vfybnq9pr1swx80sx";
+      name = "qtscxml-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtsensors = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtsensors-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "17x52yhy6a6ymqkm0svbfjrfnd3i4bzn6989dcgjwy0xzc3vpjsa";
+      name = "qtsensors-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtserialbus = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtserialbus-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "1rcxz1zp1nrmzkpc3f27pas7g1pmx0jri3vfqwis31gnlyky9gzq";
+      name = "qtserialbus-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtserialport = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtserialport-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "0cmfvga0f4qcr2p02lsiblvlgc4ch081cdx8drvhi1fmb3kp8ad1";
+      name = "qtserialport-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtspeech = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtspeech-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "0aw59d9iw89fzjzlrrzbf1rjjwqnaykppn67hhbg25jjrczwv9sq";
+      name = "qtspeech-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtsvg = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtsvg-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "12axa2h1yx6v9kjmhsjk8l3jfpp71v1xlfsmzywf7fv7rkgl3p1s";
+      name = "qtsvg-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qttools = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qttools-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "03grapgya9y4abvhhykdjrxqbv5h18vawcwkwfs7lph83bkjyfs6";
+      name = "qttools-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qttranslations = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qttranslations-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "1c1dym54v47qrpwkhwsp14msxfymklxq2rp2hq4ssdd1f3v6jy2x";
+      name = "qttranslations-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtvirtualkeyboard = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtvirtualkeyboard-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "10k3s0igxxkh1mspccnyf7j50vrywswigbya45cw11xyv2bzhxvs";
+      name = "qtvirtualkeyboard-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtwayland = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtwayland-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "02r4151g57x1hfc7syhkqk1784rq3a0jlzm3kbrsggr5amndlsk8";
+      name = "qtwayland-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtwebchannel = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtwebchannel-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "1sq2af22j0dh28b4lycic4qjfir9gpx0ym0i6350as7ssbmik81g";
+      name = "qtwebchannel-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtwebengine = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtwebengine-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "1jwrrqwrhkl73q4z06za396n3zqwznqlxa6vbp9m4rk8x6gyd9ps";
+      name = "qtwebengine-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtwebglplugin = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtwebglplugin-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "081qilqg9g29dl2aam71am5bxc9q1zr1znn1jar63f6b12s52rzw";
+      name = "qtwebglplugin-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtwebsockets = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtwebsockets-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "1lakv2p7vcnafyz40v0nkskslahq06g61lf1gmia4yfs6z2zdjcp";
+      name = "qtwebsockets-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtwebview = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtwebview-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "07fk22l0jyg1l814gfx677aag8di0lrf43ggz69ffmbji5iv0yhq";
+      name = "qtwebview-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtwinextras = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtwinextras-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "1wj36w8lrzkq0x5hd97nynbd3p3aqqbx0y0zmjqwx3ccmdfclb17";
+      name = "qtwinextras-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtx11extras = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtx11extras-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "1f1ybrqjdhib8p0h19ww69ir804yvbcrxqky815r9gbkv94b1ad3";
+      name = "qtx11extras-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
+  qtxmlpatterns = {
+    version = "5.15.3";
+    src = fetchurl {
+      url = "${mirror}/archive/qt/5.15/5.15.3/submodules/qtxmlpatterns-everywhere-opensource-src-5.15.3.tar.xz";
+      sha256 = "1bbzrhcjivpr6a40hs798ic6r787d2yfwc8j4wd402whz7rrhcv0";
+      name = "qtxmlpatterns-everywhere-opensource-src-5.15.3.tar.xz";
+    };
+  };
 }
