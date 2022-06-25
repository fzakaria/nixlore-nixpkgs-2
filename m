From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.plasmaMobileGear: 22.04 -> 22.06
Date: Sat, 25 Jun 2022 20:04:47 +0000
Message-ID: <179073.patch.dd1347c96e9a@nixpkgs.nixlore.dev>
In-Reply-To: <179073@nixpkgs.nixlore.dev>
References: <179073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179073/commits/dd1347c96e9ac18869ac9bfa8d7b8ede9707e20d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://plasma-mobile.org/2022/06/28/plasma-mobile-gear-22-06/
---
 pkgs/applications/plasma-mobile/angelfish.nix |   4 +-
 pkgs/applications/plasma-mobile/fetch.sh      |   2 +-
 pkgs/applications/plasma-mobile/kasts.nix     |   2 +
 pkgs/applications/plasma-mobile/spacebar.nix  |   2 +
 pkgs/applications/plasma-mobile/srcs.nix      | 192 +++++++++---------
 5 files changed, 107 insertions(+), 95 deletions(-)

diff --git a/pkgs/applications/plasma-mobile/angelfish.nix b/pkgs/applications/plasma-mobile/angelfish.nix
index acd3a7a8c84d..35f7b60a45a9 100644
--- a/pkgs/applications/plasma-mobile/angelfish.nix
+++ b/pkgs/applications/plasma-mobile/angelfish.nix
@@ -20,8 +20,8 @@
 , srcs
 
 # These must be updated in tandem with package updates.
-, cargoShaForVersion ? "22.04"
-, cargoSha256 ? "RtdZMBKixC3mdHeFXY9u0pHyDv93Z8p4EVY+lz1aISM="
+, cargoShaForVersion ? "22.06"
+, cargoSha256 ? "ckxShWgqGaApYoGQdrRQKCKOsbwUH5QP82x3BNM4Jx8="
 }:
 
 # Guard against incomplete updates.
diff --git a/pkgs/applications/plasma-mobile/fetch.sh b/pkgs/applications/plasma-mobile/fetch.sh
index 3a3d5b18a534..41ff6d0f7d6d 100644
--- a/pkgs/applications/plasma-mobile/fetch.sh
+++ b/pkgs/applications/plasma-mobile/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/plasma-mobile/22.04/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/plasma-mobile/22.06/ -A '*.tar.xz' )
diff --git a/pkgs/applications/plasma-mobile/kasts.nix b/pkgs/applications/plasma-mobile/kasts.nix
index 793fd5c9bdab..1903bf259bae 100644
--- a/pkgs/applications/plasma-mobile/kasts.nix
+++ b/pkgs/applications/plasma-mobile/kasts.nix
@@ -16,6 +16,7 @@
 , qtquickcontrols2
 , syndication
 , taglib
+, threadweaver
 }:
 
 let
@@ -46,6 +47,7 @@ mkDerivation rec {
     qtquickcontrols2
     syndication
     taglib
+    threadweaver
   ];
 
   preFixup = ''
diff --git a/pkgs/applications/plasma-mobile/spacebar.nix b/pkgs/applications/plasma-mobile/spacebar.nix
index 24e2f6f4715b..0e30c86df981 100644
--- a/pkgs/applications/plasma-mobile/spacebar.nix
+++ b/pkgs/applications/plasma-mobile/spacebar.nix
@@ -6,6 +6,7 @@
 
 , kcontacts
 , ki18n
+, kio
 , kirigami2
 , knotifications
 , kpeople
@@ -28,6 +29,7 @@ mkDerivation rec {
   buildInputs = [
     kcontacts
     ki18n
+    kio
     kirigami2
     knotifications
     kpeople
diff --git a/pkgs/applications/plasma-mobile/srcs.nix b/pkgs/applications/plasma-mobile/srcs.nix
index e7da4d7b0f45..849118e5ce65 100644
--- a/pkgs/applications/plasma-mobile/srcs.nix
+++ b/pkgs/applications/plasma-mobile/srcs.nix
@@ -4,187 +4,195 @@
 
 {
   alligator = {
-    version = "22.04";
+    version = "22.06";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/22.04/alligator-22.04.tar.xz";
-      sha256 = "1f2s0ay4qr7ylqnx8d1fawwi4h15gza2d4dsvrww1gm8ar1miqwc";
-      name = "alligator-22.04.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.06/alligator-22.06.tar.xz";
+      sha256 = "1h4jawzmiikn81iajc62pkgdv0xlc2w9g80l04awfiz2546rcxmf";
+      name = "alligator-22.06.tar.xz";
     };
   };
   angelfish = {
-    version = "22.04";
+    version = "22.06";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/22.04/angelfish-22.04.tar.xz";
-      sha256 = "169bhkymfxcs93injzp86cvcdhv78pl4dfsscjahlh9c1g5lsbqa";
-      name = "angelfish-22.04.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.06/angelfish-22.06.tar.xz";
+      sha256 = "0s9kzkw0ikb4r4x04nyd568kika7wvi5gj0k6735nwjn5qyp933f";
+      name = "angelfish-22.06.tar.xz";
     };
   };
   audiotube = {
-    version = "22.04";
+    version = "22.06";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/22.04/audiotube-22.04.tar.xz";
-      sha256 = "0x9xmlfz39ac15c4rbg33sl1bbjmglxgz39flmrvrrw9h2m62s2x";
-      name = "audiotube-22.04.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.06/audiotube-22.06.tar.xz";
+      sha256 = "0680cr90nsa5qc9qm9vpl7993zmz0r1ms0m4f63cds7k8zrwwal0";
+      name = "audiotube-22.06.tar.xz";
     };
   };
   calindori = {
-    version = "22.04";
+    version = "22.06";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/22.04/calindori-22.04.tar.xz";
-      sha256 = "1zinhlflrx230yymlfxvm98dvvq1yig3r49bq61fmyrzq6fdfv60";
-      name = "calindori-22.04.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.06/calindori-22.06.tar.xz";
+      sha256 = "0fcbkk1yisdd6z1qvac9x6i55wfppqpdma87a0n5smm191lkjg07";
+      name = "calindori-22.06.tar.xz";
     };
   };
   kalk = {
-    version = "22.04";
+    version = "22.06";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/22.04/kalk-22.04.tar.xz";
-      sha256 = "0aaqcb7jkkqypawfkzjnqglzyni17064d0mhch8g7q0qm5izvap8";
-      name = "kalk-22.04.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.06/kalk-22.06.tar.xz";
+      sha256 = "09c3rfnljjacw55vdrgcpp18vkbbjzq6brcfs6gb0nhfgbjj6ava";
+      name = "kalk-22.06.tar.xz";
     };
   };
   kasts = {
-    version = "22.04";
+    version = "22.06";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/22.04/kasts-22.04.tar.xz";
-      sha256 = "0c60wp0i6l7ji13ap69lh21vpdq09h2nmqpzjlrwlbjqbhhx7lsh";
-      name = "kasts-22.04.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.06/kasts-22.06.tar.xz";
+      sha256 = "0hznam4gxrhz1sbykl7wr0mqa6r23mskx5qhp0lq3sxaxiy9jlrk";
+      name = "kasts-22.06.tar.xz";
     };
   };
   kclock = {
-    version = "22.04";
+    version = "22.06";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/22.04/kclock-22.04.tar.xz";
-      sha256 = "1ycln85ydd3qmzfadgg80zf7jlwx5yijxs1mbfmx7f1rr427qdk6";
-      name = "kclock-22.04.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.06/kclock-22.06.tar.xz";
+      sha256 = "1rd2gxbc3p5h1xjwn59vqr5v2xdk8b0m0dx6qsmihx1qnr2k5vrj";
+      name = "kclock-22.06.tar.xz";
     };
   };
   keysmith = {
-    version = "22.04";
+    version = "22.06";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/22.04/keysmith-22.04.tar.xz";
-      sha256 = "0cx14r820mnlh75l3blc0ywxwmlinn2wakdnwl75w6i8l46k48li";
-      name = "keysmith-22.04.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.06/keysmith-22.06.tar.xz";
+      sha256 = "0qwfvznjp85y93y3dry5pkcqz6y63wpk2h2p5m3qiymk3qckm9yj";
+      name = "keysmith-22.06.tar.xz";
     };
   };
   khealthcertificate = {
-    version = "22.04";
+    version = "22.06";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/22.04/khealthcertificate-22.04.tar.xz";
-      sha256 = "0sr90ki42m3cbjy63rl2ay02wm089wyka0lc4ik7jaic6wb47y5d";
-      name = "khealthcertificate-22.04.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.06/khealthcertificate-22.06.tar.xz";
+      sha256 = "079j9df21hcfs62ikh2q8sjxq59qiqvinicjvghk708xf0dkl8nh";
+      name = "khealthcertificate-22.06.tar.xz";
     };
   };
   koko = {
-    version = "22.04";
+    version = "22.06";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/22.04/koko-22.04.tar.xz";
-      sha256 = "0i4h2brc5dqwdmj2bs7nywrz7cgqcf7nmm6yl03047vj9aah01cw";
-      name = "koko-22.04.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.06/koko-22.06.tar.xz";
+      sha256 = "0fcwls7xq0dmb2ghn8x6xq26a4qa9ashnlm8ypcyfmfr4pvxwlml";
+      name = "koko-22.06.tar.xz";
     };
   };
   kongress = {
-    version = "22.04";
+    version = "22.06";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/22.04/kongress-22.04.tar.xz";
-      sha256 = "07yb8hddxl7m1wl0z7rcwdls3k9q89zl1d271n15j1rwrsbwiyxd";
-      name = "kongress-22.04.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.06/kongress-22.06.tar.xz";
+      sha256 = "1mlyqdv0y112z4c56a9746hc8x0xrcvw0qqafm7vvd7hy5idqsrb";
+      name = "kongress-22.06.tar.xz";
     };
   };
   krecorder = {
-    version = "22.04";
+    version = "22.06";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/22.04/krecorder-22.04.tar.xz";
-      sha256 = "0d7nvq87avw4gj6whjrlmxs361r9cvzfmfsrca5f536jlazp95pg";
-      name = "krecorder-22.04.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.06/krecorder-22.06.tar.xz";
+      sha256 = "148gqz5xya1pxw0mhs82dns0wmpvl8h48hrb5hly9jwdymb7143g";
+      name = "krecorder-22.06.tar.xz";
     };
   };
   ktrip = {
-    version = "22.04";
+    version = "22.06";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/22.04/ktrip-22.04.tar.xz";
-      sha256 = "1ijy19axc492l4naayr3d8qdjznc286105qnki8vmcaw93p48n9x";
-      name = "ktrip-22.04.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.06/ktrip-22.06.tar.xz";
+      sha256 = "123770qa8d4xhpgga6gbs7dnnfmka9jshsbkpckvbzl3ndcnlpql";
+      name = "ktrip-22.06.tar.xz";
     };
   };
   kweather = {
-    version = "22.04";
+    version = "22.06";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/22.04/kweather-22.04.tar.xz";
-      sha256 = "0080l00dya34d35sf6z2j3ra6lls0nafr045a9jmxv09763ydb5d";
-      name = "kweather-22.04.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.06/kweather-22.06.tar.xz";
+      sha256 = "0a47swzvp6z1fdn3vhgfnqz06583x6xsgvf01wsspkz4g2lxj5zk";
+      name = "kweather-22.06.tar.xz";
     };
   };
   neochat = {
-    version = "22.04";
+    version = "22.06";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/22.04/neochat-22.04.tar.xz";
-      sha256 = "04i1kn52w9jjaaw8x53mksw2vzrpsq1xrq13h158c1s3q1g9jdm8";
-      name = "neochat-22.04.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.06/neochat-22.06.tar.xz";
+      sha256 = "16wxkc3h0bqlnb7jhkk6qh1v5hj06rwaj7khzqxbm9cj8zh29wdn";
+      name = "neochat-22.06.tar.xz";
     };
   };
   plasma-dialer = {
-    version = "22.04";
+    version = "22.06";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/22.04/plasma-dialer-22.04.tar.xz";
-      sha256 = "0hnxasj6psplwykahhisipyvy67hfr820azixw5p820fzy11x2g4";
-      name = "plasma-dialer-22.04.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.06/plasma-dialer-22.06.tar.xz";
+      sha256 = "07sbjmk9hzf1nhk7jhvavikwkb4nmy0bwccs7qa4nf9g2yzbli87";
+      name = "plasma-dialer-22.06.tar.xz";
     };
   };
   plasma-phonebook = {
-    version = "22.04";
+    version = "22.06";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/22.04/plasma-phonebook-22.04.tar.xz";
-      sha256 = "14nd2yx9cf6gabb10kcaqkdn7kb96n2209qrib7daq2ldva8c9i9";
-      name = "plasma-phonebook-22.04.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.06/plasma-phonebook-22.06.tar.xz";
+      sha256 = "00h9plfjgr4bmcay56la074pza2hp4l28a566nbqqivagpn1qz8w";
+      name = "plasma-phonebook-22.06.tar.xz";
     };
   };
   plasma-settings = {
-    version = "22.04";
+    version = "22.06";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/22.04/plasma-settings-22.04.tar.xz";
-      sha256 = "1k40mviikpij1srar1hkg732qg14ld0176g1mpza0ysr3yr21vny";
-      name = "plasma-settings-22.04.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.06/plasma-settings-22.06.tar.xz";
+      sha256 = "096zyzxff0b948wnnmdykp9fm87r8xyn8kkndnjkrmacz2p3822m";
+      name = "plasma-settings-22.06.tar.xz";
     };
   };
   plasmatube = {
-    version = "22.04";
+    version = "22.06";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/22.04/plasmatube-22.04.tar.xz";
-      sha256 = "01bmxdh0aclm184j5s0kddjc7a14225bdnbkr8jlk21g9wlw8cyx";
-      name = "plasmatube-22.04.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.06/plasmatube-22.06.tar.xz";
+      sha256 = "009kcba9blhyx8xhbsxawjxayq1vrpi2byig1n1ra848kij0hi3q";
+      name = "plasmatube-22.06.tar.xz";
     };
   };
   qmlkonsole = {
-    version = "22.04.1";
+    version = "22.06";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/22.04/qmlkonsole-22.04.1.tar.xz";
-      sha256 = "06zfrqaag9sgihs5k93nssgm4smrs2ymh7q0fx35z7fcphngjpaw";
-      name = "qmlkonsole-22.04.1.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.06/qmlkonsole-22.06.tar.xz";
+      sha256 = "1h244bb566sgfgswgdqkljfdd70z4v52gxm0h5bmvmdqjhb6zg7n";
+      name = "qmlkonsole-22.06.tar.xz";
     };
   };
   spacebar = {
-    version = "22.04";
+    version = "22.06";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/22.04/spacebar-22.04.tar.xz";
-      sha256 = "0ga3symavdrq5aim924bd889b9cmv09dyplz9gcspk46w49vx3s5";
-      name = "spacebar-22.04.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.06/spacebar-22.06.tar.xz";
+      sha256 = "0jl9gvhf8dfg9y8wwxp0c86rlsmj8inrl7syb25pz57z1mvv4kkr";
+      name = "spacebar-22.06.tar.xz";
+    };
+  };
+  telly-skout = {
+    version = "22.06";
+    src = fetchurl {
+      url = "${mirror}/stable/plasma-mobile/22.06/telly-skout-22.06.tar.xz";
+      sha256 = "09ibm424x5k1kjbay1cn48car6xacz82dk6qwi8ww3jph32jm4pf";
+      name = "telly-skout-22.06.tar.xz";
     };
   };
   tokodon = {
-    version = "22.04";
+    version = "22.06";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/22.04/tokodon-22.04.tar.xz";
-      sha256 = "0c9q2ax0h047xm3g5r5cn6sxfyv2lb93dahd5z3nw67bfrzwvnw2";
-      name = "tokodon-22.04.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.06/tokodon-22.06.tar.xz";
+      sha256 = "0cgg42ys7liab754n9nwbanwl3i7iz587933vvhf5k9zmvx4jqhb";
+      name = "tokodon-22.06.tar.xz";
     };
   };
   vakzination = {
-    version = "22.04";
+    version = "22.06";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/22.04/vakzination-22.04.tar.xz";
-      sha256 = "0zadygzw4xzpwbdnb6dwjjjls1h915gp9xaf59kbfbmzwb6m4mf8";
-      name = "vakzination-22.04.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.06/vakzination-22.06.tar.xz";
+      sha256 = "0wa58a9fps9i0brbppcdkda1przxckg7sir8f2p8k842k2qnsvbp";
+      name = "vakzination-22.06.tar.xz";
     };
   };
 }
