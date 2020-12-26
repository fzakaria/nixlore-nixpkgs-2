From: "Andreas" <hamburger1984@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/40] regenerated srcs.nix using the simpler fetch-kde-qt.sh
Date: Sat, 26 Dec 2020 21:04:55 +0000
Message-ID: <107666.patch.5fc28adda0bf@nixpkgs.nixlore.dev>
In-Reply-To: <107666@nixpkgs.nixlore.dev>
References: <107666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107666/commits/5fc28adda0bf8e4e766c27c45a4cbd390d95a234
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/fetch.sh                |   2 +-
 pkgs/applications/kde/srcs.nix                | 448 +++++++++---------
 pkgs/desktops/plasma-5/srcs.nix               |  98 ++--
 .../libraries/kde-frameworks/fetch.sh         |   2 +-
 .../libraries/kde-frameworks/srcs.nix         | 166 +++----
 pkgs/development/libraries/qt-5/5.15/srcs.nix |  86 ++--
 6 files changed, 401 insertions(+), 401 deletions(-)

diff --git a/pkgs/applications/kde/fetch.sh b/pkgs/applications/kde/fetch.sh
index 8cb42c9269c9..17dc2d24fb02 100644
--- a/pkgs/applications/kde/fetch.sh
+++ b/pkgs/applications/kde/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( http://download.kde.org/stable/release-service/20.12.0/src/ )
+WGET_ARGS=( http://download.kde.org/stable/release-service/20.12.0/src/ -A '*.tar.xz' )
diff --git a/pkgs/applications/kde/srcs.nix b/pkgs/applications/kde/srcs.nix
index a4eeed1d6298..7b37fc0d9c41 100644
--- a/pkgs/applications/kde/srcs.nix
+++ b/pkgs/applications/kde/srcs.nix
@@ -7,7 +7,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/akonadi-20.12.0.tar.xz";
-      sha256 = "37318b79992264e996d8afa14fa332e984a60e3a31de36f6da03ca395c2e6813";
+      sha256 = "04v85rf3kjh3vbv3dpii787ad1796ailz8dgv2bfjr12k5wqnc9p";
       name = "akonadi-20.12.0.tar.xz";
     };
   };
@@ -15,7 +15,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/akonadi-calendar-20.12.0.tar.xz";
-      sha256 = "6171a6b6e7e20f4de5744fb514dd3ae804871c9fe93b92cf01cc978353992821";
+      sha256 = "0898k59q75yc077r4fz9kwf8f1787bfi9dagfkjls3z2wyvacwb1";
       name = "akonadi-calendar-20.12.0.tar.xz";
     };
   };
@@ -23,7 +23,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/akonadi-calendar-tools-20.12.0.tar.xz";
-      sha256 = "22ef277ebffd6147fe8b1d2562818b39a5aca1c78682c116ae3de6193b8e367e";
+      sha256 = "0ziniqxikrixmqbc30l6qyhsr99rif0n498xigz4fqgxpxz2gvr2";
       name = "akonadi-calendar-tools-20.12.0.tar.xz";
     };
   };
@@ -31,7 +31,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/akonadiconsole-20.12.0.tar.xz";
-      sha256 = "f34c5e7ec4b5c11d5dec7cda40d3a36d00916916ad924c1ae455ce51a3b8bd43";
+      sha256 = "0hxxp2im3kjmwhd4r4md2rlr203dlg9l1nkwxifivhdmqiz5wk7k";
       name = "akonadiconsole-20.12.0.tar.xz";
     };
   };
@@ -39,7 +39,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/akonadi-contacts-20.12.0.tar.xz";
-      sha256 = "1e4d21c2897596db2f5d3b21a830c9ea9f247142bc4338013010db471f4c31bd";
+      sha256 = "1g9i9hglgnqh600khhxw89qj97zar4qah89vblpxp5kmi7122k8y";
       name = "akonadi-contacts-20.12.0.tar.xz";
     };
   };
@@ -47,7 +47,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/akonadi-import-wizard-20.12.0.tar.xz";
-      sha256 = "dc9e87635312c641606dd42c24cc790c2d7de0b340474554ce907de8fcb1af7d";
+      sha256 = "0zdgn7yfhzchrra4ais0ngh7sb8cg7628b6ldmh43ihjadiqg7nw";
       name = "akonadi-import-wizard-20.12.0.tar.xz";
     };
   };
@@ -55,7 +55,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/akonadi-mime-20.12.0.tar.xz";
-      sha256 = "bf6d0a4dd15c26bdffb4b20d6de3ca35fa5e09440c0e02f6206941d45154885b";
+      sha256 = "0nw8ai8x8hb943v043hc8h4mxyimrbins3djnkzvs9jws56hlvdz";
       name = "akonadi-mime-20.12.0.tar.xz";
     };
   };
@@ -63,7 +63,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/akonadi-notes-20.12.0.tar.xz";
-      sha256 = "d6237903b79d31e0a685d955c77fc216ce3ac0fcefeaec3e9326ad80d008eccd";
+      sha256 = "1kgc13881b96jczfrspgzk03mkhnq9zwfmfrhnkf0ccxnw1pj8yn";
       name = "akonadi-notes-20.12.0.tar.xz";
     };
   };
@@ -71,7 +71,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/akonadi-search-20.12.0.tar.xz";
-      sha256 = "1e5c3d22c412e25e4a93a0ab02bd94bd652965752d9001aa87ca10596766061c";
+      sha256 = "0706crkmj46ahym0341dfmjjjrdxjjyh5ax0jd55xqhjqhi3sp0y";
       name = "akonadi-search-20.12.0.tar.xz";
     };
   };
@@ -79,7 +79,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/akregator-20.12.0.tar.xz";
-      sha256 = "5d4ddbbbb4d19f8d443f6c8a69372d0635960b41bf8735247f45ff8af3f995c3";
+      sha256 = "1hwmz7rqmzs5gwj3b1xz845rcd865lvnk2kc7x28v7yinjxxnkax";
       name = "akregator-20.12.0.tar.xz";
     };
   };
@@ -87,7 +87,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/analitza-20.12.0.tar.xz";
-      sha256 = "dda39c7ffbb8c47e8b6ff4682948e68be2ea382c16f3f4bb4c1484631eb3a4cb";
+      sha256 = "1jx4ncg6710l9jxz9wqn5hwfmqlbwr42js7ldy5pxi5qzdzrr8yx";
       name = "analitza-20.12.0.tar.xz";
     };
   };
@@ -95,7 +95,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/ark-20.12.0.tar.xz";
-      sha256 = "b7bc762eca2f2cd9dc13ca583291133cec3c4f08ab72779a59b54c5d6e4e45b7";
+      sha256 = "1ds59rp5sk5mb6d7fwmb117krv1w2f8k4n6a2gfdjb1gr8p7dg5p";
       name = "ark-20.12.0.tar.xz";
     };
   };
@@ -103,7 +103,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/artikulate-20.12.0.tar.xz";
-      sha256 = "5ea01243ea3c3e8054aa0746a4872e6f2a99a8709376b1b9646a2314a412fca4";
+      sha256 = "197w2aj188vacjwv2xlkf2l9jakg5s3s8ih7m9a80giwx91i582y";
       name = "artikulate-20.12.0.tar.xz";
     };
   };
@@ -111,7 +111,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/audiocd-kio-20.12.0.tar.xz";
-      sha256 = "aa91bbdca10a14a3bd4758d4b2b1d1bed9ed3073bf216845ec174f9378f2c872";
+      sha256 = "0wn8y9w96kqpxi2nh8dzfcqfvndys6qv5m2q8yys650al7fbp4da";
       name = "audiocd-kio-20.12.0.tar.xz";
     };
   };
@@ -119,7 +119,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/baloo-widgets-20.12.0.tar.xz";
-      sha256 = "9af708f4749effb02a87ef37decb3bd3cfe1365521290a49093f86da93dd1aa2";
+      sha256 = "18hsvn9xm1iz154hla91alvf3kyk7g5xwdzghwmb1zwyfks0ixws";
       name = "baloo-widgets-20.12.0.tar.xz";
     };
   };
@@ -127,7 +127,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/blinken-20.12.0.tar.xz";
-      sha256 = "62fbe9d032bdda4dce5f5cb73b59dbef5baff324cbd45b4cb35e3e0e19695b1e";
+      sha256 = "07jvd4chwgjynd65pm6b4krsynzgvdckpdswbz74vnmx6b8fkyv2";
       name = "blinken-20.12.0.tar.xz";
     };
   };
@@ -135,7 +135,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/bomber-20.12.0.tar.xz";
-      sha256 = "4abc6b8a9b99fcaee01e5b519307145950b1ac2b12c48bdf1afdc9904ae54cba";
+      sha256 = "1fjcwm591jgx3bgqpi0j5fnb2l2r2h3r6lav3vhaxz4rkf56pg2a";
       name = "bomber-20.12.0.tar.xz";
     };
   };
@@ -143,7 +143,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/bovo-20.12.0.tar.xz";
-      sha256 = "1ff3609c1d2c1a7afd9d87b27bb5b78f83df7fc221f8ac86aa1d546306530ba3";
+      sha256 = "18qbac366m0xma3ary11q9zxz0wgnysppcl7kpypl6ic3nf61wqz";
       name = "bovo-20.12.0.tar.xz";
     };
   };
@@ -151,7 +151,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/calendarsupport-20.12.0.tar.xz";
-      sha256 = "2a8fa770904c81d1f9452f2782507263c2ee8a07a5affc3ef847ea89335ed31b";
+      sha256 = "06ykbqrqksj7z0zgrbx50y5fxhk3f98849rg8pwx30acj1qag3ra";
       name = "calendarsupport-20.12.0.tar.xz";
     };
   };
@@ -159,7 +159,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/cantor-20.12.0.tar.xz";
-      sha256 = "d8fd85639c86d7cd1826f1278b913c1aa45f4e4fd9eff6890441d5de3578a5aa";
+      sha256 = "1am5g0sxxma10j4zdvyr9x75z90s7j8qn9zi4qccvmw6kiiqbzfq";
       name = "cantor-20.12.0.tar.xz";
     };
   };
@@ -167,7 +167,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/cervisia-20.12.0.tar.xz";
-      sha256 = "a3e8b6aad1792f27d9fba69bc2abf2c84118f9667f0abf693892bccf5325f49c";
+      sha256 = "177l4m9wzg4j71lvy2kzcvwihhf8yamw56x6zgcjfbvrs6mbds53";
       name = "cervisia-20.12.0.tar.xz";
     };
   };
@@ -175,7 +175,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/dolphin-20.12.0.tar.xz";
-      sha256 = "02b384e85b00aaaf1b4efd7ee7ca9d2f98991b850aa3645b7161219e9087ccd3";
+      sha256 = "1lychy89w8b1f5dn98qahldrk61gkp5ffzpx9qdszah0bgl89cq2";
       name = "dolphin-20.12.0.tar.xz";
     };
   };
@@ -183,7 +183,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/dolphin-plugins-20.12.0.tar.xz";
-      sha256 = "1f1124f89540e19f6d17723fc6d779428736acc2cfcb82c38b547141eca5942f";
+      sha256 = "0bwllpn42walig1q5jygqan3d1s2g7bwcgvj2xnrzqa0jpw2848z";
       name = "dolphin-plugins-20.12.0.tar.xz";
     };
   };
@@ -191,7 +191,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/dragon-20.12.0.tar.xz";
-      sha256 = "4462fd75fde78dc8a7c97d2e93e502902d6076c2f2d78021354b359ed4a07c24";
+      sha256 = "093wl3a9wdab6lhq1mzjq9v60bch0bjr6bkxr6kwi3g7zmszsqj4";
       name = "dragon-20.12.0.tar.xz";
     };
   };
@@ -199,7 +199,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/elisa-20.12.0.tar.xz";
-      sha256 = "0e1bed3836da289361b9a9616caadf24479e184e6b8918747567b46535058508";
+      sha256 = "02450lsnbd37fms1i2bb9qc9wir4vym6qqd9p5hr6a6s6qwfs6qf";
       name = "elisa-20.12.0.tar.xz";
     };
   };
@@ -207,7 +207,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/eventviews-20.12.0.tar.xz";
-      sha256 = "0188442796414e1a61aa75b0dbd0dfd11d001d3f82aee05f3a7ad6cdcdff336e";
+      sha256 = "0vikzz6wvmks79gy1bl27wfh07fivz8dpc3mm9hilkj1jqkl9201";
       name = "eventviews-20.12.0.tar.xz";
     };
   };
@@ -215,7 +215,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/ffmpegthumbs-20.12.0.tar.xz";
-      sha256 = "e4440887c7104ebb56b05bcf9a8b66e7430d838cf6894767a46c6952f6e0a259";
+      sha256 = "0nd2w3v54sbcliklg2gnij1hshz7cs5rmksvn1bbnkhhqy3hhi74";
       name = "ffmpegthumbs-20.12.0.tar.xz";
     };
   };
@@ -223,7 +223,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/filelight-20.12.0.tar.xz";
-      sha256 = "445197abf17e03f0fcfb70b8be3d8e5b5eb5a7dfafc8fbc3177bd9f860781354";
+      sha256 = "0m0kg1hginbv2z1zpj5gvykvapjviqyvxf3hzgyg00vyy6mrfla4";
       name = "filelight-20.12.0.tar.xz";
     };
   };
@@ -231,7 +231,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/granatier-20.12.0.tar.xz";
-      sha256 = "e617de534aa59766c910f19232b8d44721eaab145c26d11cb5772ca6fc3fd0bb";
+      sha256 = "1fyh7zyacb3pnlfd29jw2jmyl8a7sjw354pi234nd5x5999xw5z6";
       name = "granatier-20.12.0.tar.xz";
     };
   };
@@ -239,7 +239,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/grantlee-editor-20.12.0.tar.xz";
-      sha256 = "7e48495bdc76ebcb037a8cc44a31d6583e0d6f247d630b7e1f4d46b66e1f7474";
+      sha256 = "0x3l3xpbcijd3xz0nqvx4iphsgjqsqqlmi4cg81wpsvnvidljj3y";
       name = "grantlee-editor-20.12.0.tar.xz";
     };
   };
@@ -247,7 +247,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/grantleetheme-20.12.0.tar.xz";
-      sha256 = "0cfa0cb1f169e60c77a5a62551a1e9f7f31a2f4caea13f129420cfa314cd141c";
+      sha256 = "070lrlaa7kr0jh93z8df9hpimwzpx6hm29d6lmvhrrk9y6qhryhc";
       name = "grantleetheme-20.12.0.tar.xz";
     };
   };
@@ -255,7 +255,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/gwenview-20.12.0.tar.xz";
-      sha256 = "343b0e0fa00631f837a3b11c973197d372b0588b0450fe0b8067b56a21ab39e1";
+      sha256 = "1q9rmchnmdb7h05zwl04idcb0wnkjwqrf75ilcvzhc86l07hwfrl";
       name = "gwenview-20.12.0.tar.xz";
     };
   };
@@ -263,7 +263,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/incidenceeditor-20.12.0.tar.xz";
-      sha256 = "2e07739795a0c32039c3ee087723df4e613829897aa8ed71e3ce4156dd11f16a";
+      sha256 = "0spi27fmchffwdqyva3si4lkhqafvwipf27fqcwj1hx0jnbp61rf";
       name = "incidenceeditor-20.12.0.tar.xz";
     };
   };
@@ -271,7 +271,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/itinerary-20.12.0.tar.xz";
-      sha256 = "65cc8b8937d39523cbc1689d41311266f460938533b49433c1467302ac4a201b";
+      sha256 = "06r09an04ws6q4rr9d1khn9n1x3628ql37b8q75j75fk6y4qpk35";
       name = "itinerary-20.12.0.tar.xz";
     };
   };
@@ -279,7 +279,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/juk-20.12.0.tar.xz";
-      sha256 = "a6f9f58f6a354de083ff6274ceaad2025f2876b70c45e8451cb90dd4848e908a";
+      sha256 = "12lhis2d83dr3i2yhi8cnxv2hpq2samcwx32zy1y0k9mda7zbyd6";
       name = "juk-20.12.0.tar.xz";
     };
   };
@@ -287,7 +287,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/k3b-20.12.0.tar.xz";
-      sha256 = "24cf0b91f4731ed04d90fb2efce3985231833dc3cd0ddc24b83eace3e060a0c7";
+      sha256 = "1ix0c3hf7b1yp0jdq3fdqcyq6cajk3izqbpvj16x07kkyj8hpkr4";
       name = "k3b-20.12.0.tar.xz";
     };
   };
@@ -295,7 +295,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kaccounts-integration-20.12.0.tar.xz";
-      sha256 = "5bc0d40fd52a01bf6d80f7d2db54414dc5bcbf693d1c01e8546e1adaf9137f8d";
+      sha256 = "13bz2gwxl6kfakl0271xd6zvriad85adplpph1nvy09asl7x9h2v";
       name = "kaccounts-integration-20.12.0.tar.xz";
     };
   };
@@ -303,7 +303,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kaccounts-providers-20.12.0.tar.xz";
-      sha256 = "77f4394b47e9787f6683dec5519d2118997baa32abcc1a09fbe4b2602d003bdd";
+      sha256 = "1p9v00nn1cp4zc4imk5b6am7p68q46fm3ifyhdk7yy798x5kkx3p";
       name = "kaccounts-providers-20.12.0.tar.xz";
     };
   };
@@ -311,7 +311,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kaddressbook-20.12.0.tar.xz";
-      sha256 = "6ceff2002af65c6edc0cfa98ac4b29c6fc451e48c15c853f6e65c356408dc7db";
+      sha256 = "1ny7im05dhv5dqzqap6190g4bz66555sr67s1kf6wp7n580g5vvc";
       name = "kaddressbook-20.12.0.tar.xz";
     };
   };
@@ -319,7 +319,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kajongg-20.12.0.tar.xz";
-      sha256 = "b9d4634cb6fe7e7fa12be3f3254cc02fe98912083034be3b7bfbf47fba5dcd0d";
+      sha256 = "03fdbnx7zx7vgcxvwd1h1098ks9gq162bwz35fhpyzpynr667m5r";
       name = "kajongg-20.12.0.tar.xz";
     };
   };
@@ -327,7 +327,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kalarm-20.12.0.tar.xz";
-      sha256 = "081b6d6e039406e064be0f37d75a8dfc7b7126909c181169716a160d63b1e9f6";
+      sha256 = "1xp9n5ihs5kaf5li264wj0k72yzwimddfdqgprjf01ll0dp6s6q8";
       name = "kalarm-20.12.0.tar.xz";
     };
   };
@@ -335,7 +335,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kalarmcal-20.12.0.tar.xz";
-      sha256 = "7a6c76edfafbfc10b3f392ce05eca4921904df321c395dbc9a5b036439c924d6";
+      sha256 = "1mi4r4wn80svkay5sf8w6bgh86cjlkn0bkljyfri1z7vzbnpcv3s";
       name = "kalarmcal-20.12.0.tar.xz";
     };
   };
@@ -343,7 +343,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kalgebra-20.12.0.tar.xz";
-      sha256 = "7e638940d7d3dbbe98c6631aa1a7576af50f379ffff229e46d7cd32d599c8be2";
+      sha256 = "1qlbkicjvlvwdpj2kwpzkwvhzxbaayks26k3qscbxnyksx08jqvy";
       name = "kalgebra-20.12.0.tar.xz";
     };
   };
@@ -351,7 +351,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kalzium-20.12.0.tar.xz";
-      sha256 = "aed26e1dde8393fc9bb1db15a4b9b611a472f27cce2b6cbf362466eded51ba8e";
+      sha256 = "13msa7nysri46sznqayfgkr7590insws85fvn6dzr4w3vqfnxlmf";
       name = "kalzium-20.12.0.tar.xz";
     };
   };
@@ -359,7 +359,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kamera-20.12.0.tar.xz";
-      sha256 = "70f3d7ca9a8db91c45622492fa5976ba28fea07023ad8ac619cc2ab8665c2d5f";
+      sha256 = "0prdbikbhanc3738mb93f2hgwa5sfrczm4i4c92irfcdkb5dgwvh";
       name = "kamera-20.12.0.tar.xz";
     };
   };
@@ -367,7 +367,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kamoso-20.12.0.tar.xz";
-      sha256 = "09a9d617f8521ac107545940e8d50dc393d76027a40fac18b4cecc7d54fa8114";
+      sha256 = "0541z9a7vk6fnhcaq3x44xhdg4y31payhh2rah3w26jjz0bxda89";
       name = "kamoso-20.12.0.tar.xz";
     };
   };
@@ -375,7 +375,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kanagram-20.12.0.tar.xz";
-      sha256 = "0f3fa7c52537f9c31744816fb1ec44967b9fb35b270a20ebec88e51bed9e3504";
+      sha256 = "011mkvniprc8xkmj02i7bfrryywn8knb2vw18hbw7y9p4p2sfgqg";
       name = "kanagram-20.12.0.tar.xz";
     };
   };
@@ -383,7 +383,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kapman-20.12.0.tar.xz";
-      sha256 = "7086781ac11be14fd5f3e96aa0bb3f0c6681954e5999e6f8ff6f6412a9d9a393";
+      sha256 = "14x3v6li4r3gzzwfd6ar9saq2rhc7yxs0sp9ygalzq8vq4d7i1kh";
       name = "kapman-20.12.0.tar.xz";
     };
   };
@@ -391,7 +391,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kapptemplate-20.12.0.tar.xz";
-      sha256 = "1c88a5c1d4122e3e4635fc3649042cdcde8d08ac007832a72c302559c45d28ad";
+      sha256 = "1b98bp25j99h5jkk4y00mh48vpnw5h24jdpw6m33wbhjsk0sb20w";
       name = "kapptemplate-20.12.0.tar.xz";
     };
   };
@@ -399,7 +399,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kate-20.12.0.tar.xz";
-      sha256 = "69017d7369bbcac7a3e350fc0e02cbcfbf5ce09e89149e765a1cd647f3cb3c0f";
+      sha256 = "03rwrgrlgmhwb9v9w549kvh5rgygrc10xz2hwfiwgjmvd5rps0b9";
       name = "kate-20.12.0.tar.xz";
     };
   };
@@ -407,7 +407,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/katomic-20.12.0.tar.xz";
-      sha256 = "00bca558a18de42ff896376c1c2665dde19e7e041d18e6ed13ac16c3754189b6";
+      sha256 = "1dl985sw65mc2gnyc60x0iz9xqfxclk1qv1pjvw2zr4dl5cabg00";
       name = "katomic-20.12.0.tar.xz";
     };
   };
@@ -415,7 +415,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kbackup-20.12.0.tar.xz";
-      sha256 = "612302a289d5ecfa0045935dbe7e349ee0f3bab79ef4720f5390a846736cd35d";
+      sha256 = "0pfkdirlda4hac7p5x4ynyxg7q4y6izbwpck8l0gmv6mi6i048v1";
       name = "kbackup-20.12.0.tar.xz";
     };
   };
@@ -423,7 +423,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kblackbox-20.12.0.tar.xz";
-      sha256 = "10ac9688b5857f7d672c33357b203d4854cb1fe2175cc7c713873eb008e14551";
+      sha256 = "0la5w44b0gl72g3wfp0pw8gwnm287lh7nd9k5ikpszw5nn49db0h";
       name = "kblackbox-20.12.0.tar.xz";
     };
   };
@@ -431,7 +431,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kblocks-20.12.0.tar.xz";
-      sha256 = "62c858bfd3445d712a58b681884ceebbd368b08daeb0cd4812b7aaf56baace27";
+      sha256 = "09yfm9mzbamp294cvc5finq6ilxvxr68i0dnb0m72pa4sfzmij32";
       name = "kblocks-20.12.0.tar.xz";
     };
   };
@@ -439,7 +439,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kbounce-20.12.0.tar.xz";
-      sha256 = "666d2374fcf99c3a4964d6b604a4ea04a3537b50ba0ddd473176708ac307be7a";
+      sha256 = "0ymy0z1qlw3n653xs3dsa1xm78q4xaj09dnnci4km77rzis26vb6";
       name = "kbounce-20.12.0.tar.xz";
     };
   };
@@ -447,7 +447,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kbreakout-20.12.0.tar.xz";
-      sha256 = "440e55b7656532ab46bbfb538d5e8e89f25cbfbdae70c38ac178780b3a13124f";
+      sha256 = "0kqj2cx0ny3qq65c6w5fpnzmrwl9irg8slzvpd3anck5cnvma3j4";
       name = "kbreakout-20.12.0.tar.xz";
     };
   };
@@ -455,7 +455,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kbruch-20.12.0.tar.xz";
-      sha256 = "b74531af478cd0dd3340f9063e410e046123359aec3d6e54b431756e9f187f52";
+      sha256 = "0lkz32gnwx9inia6wggck8sj6q841r0kw1pr80rxvl4c8ypk2idp";
       name = "kbruch-20.12.0.tar.xz";
     };
   };
@@ -463,7 +463,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kcachegrind-20.12.0.tar.xz";
-      sha256 = "e9543784589d7de2de8bfcd0e398f708f54543a208115ab492843cd996a06ac4";
+      sha256 = "1i3al2bdjg44jas5l488l91lbx88yycf7l7wiggf4zcxb223fm79";
       name = "kcachegrind-20.12.0.tar.xz";
     };
   };
@@ -471,7 +471,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kcalc-20.12.0.tar.xz";
-      sha256 = "3c92a39a349225cbe6fa1eeb84ea5a937172d6a216e06e9f63b954118390482b";
+      sha256 = "0as8j21i2m5rcfgnxq0nlbb74wckbbm89sqyzbkcn9cj6jda74iw";
       name = "kcalc-20.12.0.tar.xz";
     };
   };
@@ -479,7 +479,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kcalutils-20.12.0.tar.xz";
-      sha256 = "c89cc5278e2701ac25445b0cb637468b26a3d54da1f81d67b9b49920017f70bf";
+      sha256 = "1gvhgw0j16dlp5kivy519pas69lb8qvvc32v8hjsq097iqkwb768";
       name = "kcalutils-20.12.0.tar.xz";
     };
   };
@@ -487,7 +487,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kcharselect-20.12.0.tar.xz";
-      sha256 = "3e96bdff6a60b0ca0bb8496c7a2d8d1fec19a3233956ddd6bcb4bb21a2a3d37b";
+      sha256 = "0yyklfi23fxlpkbdsmir4fiikv0zilnplv29p05wmc30dbzvv5iy";
       name = "kcharselect-20.12.0.tar.xz";
     };
   };
@@ -495,7 +495,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kcolorchooser-20.12.0.tar.xz";
-      sha256 = "dedcf2020b98c7edc7945d01ae6b38ac62d27c2e6b4e898c98a2f620fffca7ba";
+      sha256 = "1fm7zkzj1xm2k268jkkb5ryd4qmc71msw0axjk3yviwq1c1g5p6y";
       name = "kcolorchooser-20.12.0.tar.xz";
     };
   };
@@ -503,7 +503,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kcron-20.12.0.tar.xz";
-      sha256 = "12a688f158d174b94f6ab67fb9e72b86ff5d8d34100f4093e26a837cf7894c87";
+      sha256 = "11sci7vpr0vawa9l03qh6j6mvzw65gkvjzxnd97vjx6ib3qqi9hj";
       name = "kcron-20.12.0.tar.xz";
     };
   };
@@ -511,7 +511,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kdebugsettings-20.12.0.tar.xz";
-      sha256 = "dc62647957f68a6579f43474d96a2efed1cd5a3249f5f6bd87a72deef02d3561";
+      sha256 = "0q9m5pqfwbd7hyyzdxa969dcvlgy5rmdjx1lyiwnb2pnaxwn8qnw";
       name = "kdebugsettings-20.12.0.tar.xz";
     };
   };
@@ -519,7 +519,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kdeconnect-kde-20.12.0.tar.xz";
-      sha256 = "92339009b2b41337827a6fa22b500a46ca192e6fa4cd493af13f9b9f9ad58d20";
+      sha256 = "084dsnd9z6rzy4x4kkd4dwp1kjj61982p8kgga13f4xln84r0cwj";
       name = "kdeconnect-kde-20.12.0.tar.xz";
     };
   };
@@ -527,7 +527,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kde-dev-scripts-20.12.0.tar.xz";
-      sha256 = "b38233ff8ab8ddf19c433ae298545a44595d8f710a8b277d4a3b6ebafbdadf88";
+      sha256 = "126zvbxvlviv99yjg2qaf67msna4b9a9iqis8ffg3pdqibzk70mk";
       name = "kde-dev-scripts-20.12.0.tar.xz";
     };
   };
@@ -535,7 +535,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kde-dev-utils-20.12.0.tar.xz";
-      sha256 = "5390c9e2f9f416faf2f0c80741db1768bed6a4b1625bcd12bdbdb767165f42c7";
+      sha256 = "1is2bwb6gdxxpl9csnv2n6jddgk82zdl21y8y3rgl5plz7ick42k";
       name = "kde-dev-utils-20.12.0.tar.xz";
     };
   };
@@ -543,7 +543,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kdeedu-data-20.12.0.tar.xz";
-      sha256 = "bb96df997b6126204c049771a4980f9f06d37af243fdac7c84567697ba779122";
+      sha256 = "08lifyx9fxjnhiyarza3y9xd61lz1yca8wcp0i6209k1gfcxz5mv";
       name = "kdeedu-data-20.12.0.tar.xz";
     };
   };
@@ -551,7 +551,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kdegraphics-mobipocket-20.12.0.tar.xz";
-      sha256 = "6572bd16eb1af1a1fe458ea898e8391a74a37997047a39f3fbc0bc742940a83a";
+      sha256 = "0fm880lp9g60zgrkjyh4jxws6x0s77l9ia4f8pza3w8sxcbbswk5";
       name = "kdegraphics-mobipocket-20.12.0.tar.xz";
     };
   };
@@ -559,7 +559,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kdegraphics-thumbnailers-20.12.0.tar.xz";
-      sha256 = "790dd2d4d27ca5677007182384582cc265759a3fe660ef477bda4e9f9b158fd1";
+      sha256 = "1lcg2ndryknsgd3yyq767yd7arf25ic888qq0xq6g9bwsbad43br";
       name = "kdegraphics-thumbnailers-20.12.0.tar.xz";
     };
   };
@@ -567,7 +567,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kdenetwork-filesharing-20.12.0.tar.xz";
-      sha256 = "cc0f8554e3b0ed2654d7bcfddad1fd8b5714b1852458b66775b7bcf7e9df565d";
+      sha256 = "0panvzlzgg5pfmkvcn14hnqi8mwbzp8xmzdwsxa2dvdhwda8a3yc";
       name = "kdenetwork-filesharing-20.12.0.tar.xz";
     };
   };
@@ -575,7 +575,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kdenlive-20.12.0.tar.xz";
-      sha256 = "c2be4227edc29e9d835dbe21ee3ca2986a44cd494dffc8b353a526510fb40d74";
+      sha256 = "0x0dnh7m29m5afrwizsd976l8slql8yfw8dybn1rv7n2xlkl5gn2";
       name = "kdenlive-20.12.0.tar.xz";
     };
   };
@@ -583,7 +583,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kdepim-addons-20.12.0.tar.xz";
-      sha256 = "c6dded77181d32b3eb5f8940eadd3e39bfa75c8d0981104acd9b3364c62e4e3d";
+      sha256 = "0gaf5v368cwvrm511089imfaggrr7vfylh49bzmv6chx31vyvpf6";
       name = "kdepim-addons-20.12.0.tar.xz";
     };
   };
@@ -591,7 +591,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kdepim-runtime-20.12.0.tar.xz";
-      sha256 = "6dd4cd1328aeb2699a51abf41056b7bb009104803a3f2cf70fc4966b21344b01";
+      sha256 = "00ab6hhnp5n41zvjqgrsh029205vnxb11x5ba6d6kcmf509wvm3d";
       name = "kdepim-runtime-20.12.0.tar.xz";
     };
   };
@@ -599,7 +599,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kdesdk-kioslaves-20.12.0.tar.xz";
-      sha256 = "59d02f5b11685f7e4cc4c4a5209c96df84b5b78c04ce94e970b07f0ce766aebf";
+      sha256 = "1gxfcvkhqzxhf3lr9kh4ijvvb16zjsf219f4qi67wpv825djzl2r";
       name = "kdesdk-kioslaves-20.12.0.tar.xz";
     };
   };
@@ -607,7 +607,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kdesdk-thumbnailers-20.12.0.tar.xz";
-      sha256 = "7b10b5edd45d86ecf5392e14e449fc453798dadc3196fb91ef6078a1e55ef7b8";
+      sha256 = "1f7pbvjs2y30xy8zp5iivkd9hds5zi4y851f77syr1jxsknva43v";
       name = "kdesdk-thumbnailers-20.12.0.tar.xz";
     };
   };
@@ -615,7 +615,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kdf-20.12.0.tar.xz";
-      sha256 = "e995da41f20c3be0f4ee81574d2b84677d4024fd41adc345f67efe70d365eb84";
+      sha256 = "117bcp9p1zkyyr2w7ba1zlj40zb7hhmlsmw1xvsf0fqcy90xm5g9";
       name = "kdf-20.12.0.tar.xz";
     };
   };
@@ -623,7 +623,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kdialog-20.12.0.tar.xz";
-      sha256 = "2479ea4a4568314abbefff4d4edb84b2ac437f59805908044d001792efc46a1d";
+      sha256 = "07baqkpr45q09l20hnc0b5zl7b5jhkdlwkgzxyxllcb88m5fly94";
       name = "kdialog-20.12.0.tar.xz";
     };
   };
@@ -631,7 +631,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kdiamond-20.12.0.tar.xz";
-      sha256 = "f1531c598595c2765d7ba6faccd82cba6d1de2e651033851515a094146cfddc7";
+      sha256 = "1iyxrx3422asa58kh0siwvi1svds5kccrym6gdfpdhlmhmciqlzi";
       name = "kdiamond-20.12.0.tar.xz";
     };
   };
@@ -639,7 +639,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/keditbookmarks-20.12.0.tar.xz";
-      sha256 = "a17cc82f3698470eade7ed2e9437b2bd4c6b0ede211a5829d130d4e6efe21d90";
+      sha256 = "140xwbpydm1hs4lmh6i1vq76nk5xn8vr8bpdwynhwiwq6qpwhz51";
       name = "keditbookmarks-20.12.0.tar.xz";
     };
   };
@@ -647,7 +647,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kfind-20.12.0.tar.xz";
-      sha256 = "006e6a842b85f4c3387b4333e2eba869d0ae13e0516b069325963630a74b768d";
+      sha256 = "13bn9fkk0dln4n9hcssiw09sxl39m3my4cs3gcwc7x455f26lvh0";
       name = "kfind-20.12.0.tar.xz";
     };
   };
@@ -655,7 +655,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kfloppy-20.12.0.tar.xz";
-      sha256 = "8b8edbef665820f6b7d270f5034c4ddf04b5b8aabfffdda49d626610a929351a";
+      sha256 = "06im56li0rk2knjdvzxzmawba16z9m607xbhsavzc82qcvpxp3lb";
       name = "kfloppy-20.12.0.tar.xz";
     };
   };
@@ -663,7 +663,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kfourinline-20.12.0.tar.xz";
-      sha256 = "aba4d1c17b732217ea5e060c898afd26caa16b0d87fab575c288b932361d9d5e";
+      sha256 = "0plx3lv35fc8q9svbyl71mms3ji6zn58j306bvm1f8kkgg0x395b";
       name = "kfourinline-20.12.0.tar.xz";
     };
   };
@@ -671,7 +671,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kgeography-20.12.0.tar.xz";
-      sha256 = "ace0252aa0c6c2b925d72b3aa781e467d6bd25a0a1d14b994ea169b6cbe6835e";
+      sha256 = "0pl3wv5vcsd19sclpld1l0jvvmk7wj0sffibswjvkhn6l0m2bq5c";
       name = "kgeography-20.12.0.tar.xz";
     };
   };
@@ -679,7 +679,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kget-20.12.0.tar.xz";
-      sha256 = "c67b7968f2d9bbc3528042b5fc899066783789e4d98ba4b6fe51d4030564ec59";
+      sha256 = "0ngcch2h7m2izsva92yrwj4kfy36j24zrda2h19c7fyry9l7jyy6";
       name = "kget-20.12.0.tar.xz";
     };
   };
@@ -687,7 +687,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kgoldrunner-20.12.0.tar.xz";
-      sha256 = "d1bdce536ba4eb6aa4e76ddf59fa5f1b7e787b69fc9d206d145eaa94472b2a9f";
+      sha256 = "17ra5d3r9ajy2inj17gwd5xphzhvbzx5kpvdwyj6msx4dd9wxgfi";
       name = "kgoldrunner-20.12.0.tar.xz";
     };
   };
@@ -695,7 +695,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kgpg-20.12.0.tar.xz";
-      sha256 = "8c21ad78039c7f8d7bcc5d3c25587533705e94c4c07552b36dc4e3340bfda66d";
+      sha256 = "0vd6zl5k9qy4dnrm4xf0qja5ww1kfmc2ag2xrixqszww0dwas8cc";
       name = "kgpg-20.12.0.tar.xz";
     };
   };
@@ -703,7 +703,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/khangman-20.12.0.tar.xz";
-      sha256 = "43424a87b624c4dca603095c7b35ad463e4e35f9946157c660b8d6939a91ef8e";
+      sha256 = "13pgj6d97mmqc335fqclz4slwgj6mlspnp090fkdri14ns3llhj3";
       name = "khangman-20.12.0.tar.xz";
     };
   };
@@ -711,7 +711,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/khelpcenter-20.12.0.tar.xz";
-      sha256 = "8544416929518a3744b933c88a13f4f878fd6fab915866069557862f663c855a";
+      sha256 = "0nl57ik2z1jpjl36cn4imdpzsy7qyh9qmj1kp523g2ji55ll2i45";
       name = "khelpcenter-20.12.0.tar.xz";
     };
   };
@@ -719,7 +719,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kidentitymanagement-20.12.0.tar.xz";
-      sha256 = "1063a222119a7ac5197f3adb7367eb7a5ce562da7303b899c6f964d59f103d91";
+      sha256 = "149x22gxar7rqscvh0vkv9ifap3sxdkp7nrsgwcwayls24ia4qqh";
       name = "kidentitymanagement-20.12.0.tar.xz";
     };
   };
@@ -727,7 +727,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kig-20.12.0.tar.xz";
-      sha256 = "16f09ee6fde0865ad2fb87528eae8d8ec4ab7e69a35ab43ec25fa91f0e200626";
+      sha256 = "09h64071zaazq8zb8nm3d5zapi4finp8wll7zg95m1p0zpk9xw0n";
       name = "kig-20.12.0.tar.xz";
     };
   };
@@ -735,7 +735,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kigo-20.12.0.tar.xz";
-      sha256 = "e9bbc622ad41e542890008d4a75ce1fae8d249a310dd23dabd56bbfabd280721";
+      sha256 = "088752yzmfsnppd27p8hld4x5s7sw5fagm08024l5ra1mlicdfz9";
       name = "kigo-20.12.0.tar.xz";
     };
   };
@@ -743,7 +743,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/killbots-20.12.0.tar.xz";
-      sha256 = "1e21b561db12110b762edb4196feb960307fb1bc5854e34f54965b41387f2689";
+      sha256 = "1296gww42nwnai7y6m2qpjqpyc30p7z9chfv5rv0n48jvdhva88y";
       name = "killbots-20.12.0.tar.xz";
     };
   };
@@ -751,7 +751,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kimagemapeditor-20.12.0.tar.xz";
-      sha256 = "51a547986491141ace0c5537473e677ddf90921419a55d1b5fe4dfa906692910";
+      sha256 = "0419d43akpz4bwdmv98r2j991pvxcwz4fdsm1k71l54icjc4g9ai";
       name = "kimagemapeditor-20.12.0.tar.xz";
     };
   };
@@ -759,7 +759,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kimap-20.12.0.tar.xz";
-      sha256 = "d2f355e11f61bc25dc448b2943824940e34f918803b5af0e0079d7a914575354";
+      sha256 = "0m2kawaakmvr007azd83i28lzqs096146acb8kf2bg313zhmbwyj";
       name = "kimap-20.12.0.tar.xz";
     };
   };
@@ -767,7 +767,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kio-extras-20.12.0.tar.xz";
-      sha256 = "530a9643009647d6b8e8e799b4018ce5d06a687c918f53af6652dbfa7fe3ab29";
+      sha256 = "0adbwdzzmnsjcspm73wigil6ml75ih0v96g7x2wdciwn011rc2jk";
       name = "kio-extras-20.12.0.tar.xz";
     };
   };
@@ -775,7 +775,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kio-gdrive-20.12.0.tar.xz";
-      sha256 = "332e60ae9df25cc40b31e7afabc0dc0cadc4129a9204832e5d93cdab4746e52e";
+      sha256 = "0bp58r3spkckblp8614jk89c9b8cvk0apbz7645w8p7jknp60bik";
       name = "kio-gdrive-20.12.0.tar.xz";
     };
   };
@@ -783,7 +783,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kipi-plugins-20.12.0.tar.xz";
-      sha256 = "54bac3f5beffd4034cbc12ca8c7fbf6816f921be1db39e64a081b9c4f271878e";
+      sha256 = "13l7f7rc9fc1l1j9xcqxpqhzj5k8pxzqrjhjpi607m7zpvsw7fjl";
       name = "kipi-plugins-20.12.0.tar.xz";
     };
   };
@@ -791,7 +791,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kirigami-gallery-20.12.0.tar.xz";
-      sha256 = "df6b363765e6671e0abc3f19c0abe3b2ef1f0e3a563964ab9acc3c7fa9629b32";
+      sha256 = "0clvcalpyg6ckamn8fan7871zvxjwfmw069zph51wrz6clvkcsyz";
       name = "kirigami-gallery-20.12.0.tar.xz";
     };
   };
@@ -799,7 +799,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kiriki-20.12.0.tar.xz";
-      sha256 = "9d4cffaa7fd5f8f3802b11ef1eb48fbe1dd26e55c0d4dd78f644e6401d623456";
+      sha256 = "0milc8fl1rj4yrwdvm60ampd47dyiys1xvqi5f0g7y6mgymgyk4x";
       name = "kiriki-20.12.0.tar.xz";
     };
   };
@@ -807,7 +807,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kiten-20.12.0.tar.xz";
-      sha256 = "207131e7e4b3a57d6f452fdd478e91257582cd7d9056abb584c46ceea0dd43d2";
+      sha256 = "1lj3vnhfwv64hjssnmlhgp6q4x95j674gp9g8mppv9dkwkkk2w90";
       name = "kiten-20.12.0.tar.xz";
     };
   };
@@ -815,7 +815,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kitinerary-20.12.0.tar.xz";
-      sha256 = "74a11aacd790f86a5b99de152cfcd329b0c2a7697ae6f3c6f3e80fd250f87393";
+      sha256 = "14vkz18d43z8yg3g7rksd6kw5c19sgy2q5fyk5dnmy4hsyn1m8bl";
       name = "kitinerary-20.12.0.tar.xz";
     };
   };
@@ -823,7 +823,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kjumpingcube-20.12.0.tar.xz";
-      sha256 = "f8aa68d71256f8aabc49fcc0c142502fd7ed352ce6ba516ff9254049681c67d6";
+      sha256 = "1mk73il4jh15z5pm3fp65hsyvmrga11c3h7w96yamy2n2bbniapq";
       name = "kjumpingcube-20.12.0.tar.xz";
     };
   };
@@ -831,7 +831,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kldap-20.12.0.tar.xz";
-      sha256 = "938c6dfd79fcfb02aac1b08467bceab99994f861197fef82694dfa6eb3b44b02";
+      sha256 = "00jbnjrnxyjdd61fyzqrc7w996drxay6g15hq6m05yzwg7ynv34k";
       name = "kldap-20.12.0.tar.xz";
     };
   };
@@ -839,7 +839,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kleopatra-20.12.0.tar.xz";
-      sha256 = "d99543b615b03381aa266677e81d690e57b2009d84e1a0b03f9a1ba697ce7bfc";
+      sha256 = "1z3vrsbsc6ws7yqa1qc4kl0b4mqfd4fyhxv64sm82cxh2nv475fr";
       name = "kleopatra-20.12.0.tar.xz";
     };
   };
@@ -847,7 +847,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/klettres-20.12.0.tar.xz";
-      sha256 = "cdb85764f5f28c9f03abad20329206d5bf5a5c1481a8b9f550ef5502160f5ffa";
+      sha256 = "1yjz1wb04mgga3svka412if5mgym0s93485dmc1rz37jymj5gf6d";
       name = "klettres-20.12.0.tar.xz";
     };
   };
@@ -855,7 +855,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/klickety-20.12.0.tar.xz";
-      sha256 = "310baa29e713a53478c8d19c9cab97303f17320e7c01c177e5109563f23ac287";
+      sha256 = "11y27br6758hwmvw20bw1qr1fgrhjymrr76ir1w3998kwwlsl2ri";
       name = "klickety-20.12.0.tar.xz";
     };
   };
@@ -863,7 +863,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/klines-20.12.0.tar.xz";
-      sha256 = "306ed70f9cb789455223bb9d9de74020df2f2622af917d6c8f84cecc15b71479";
+      sha256 = "0y8lnwawrkl4ixn7v4dg48k2zpr083krv7dv4d94b2dpkh7xfvih";
       name = "klines-20.12.0.tar.xz";
     };
   };
@@ -871,7 +871,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kmag-20.12.0.tar.xz";
-      sha256 = "0ade18c35210cd80827ba239a413343663f04efe9974efdf6fe2aa50a3549975";
+      sha256 = "0xcrajim1ap2dzgyyx4rzr7g0qrn6h9s8fd2gf181k8hab1iipha";
       name = "kmag-20.12.0.tar.xz";
     };
   };
@@ -879,7 +879,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kmahjongg-20.12.0.tar.xz";
-      sha256 = "8d73117b087476967775c6d8f8fd39901e06bc199c80cbceed6afd2f962492b9";
+      sha256 = "1fcj4jb2zzbaxp7cp04w36y0c7lh77yzin66fmvrcxkl11xi2wwd";
       name = "kmahjongg-20.12.0.tar.xz";
     };
   };
@@ -887,7 +887,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kmail-20.12.0.tar.xz";
-      sha256 = "89ded51ac8d33c62a15ba592b2beca13d05670541cc1515567ad30e4a6d7a5f2";
+      sha256 = "1wm5sykf8c5dcxam3h8waiq5dl0krazb54m5bfhn4g6kr0ddbpl9";
       name = "kmail-20.12.0.tar.xz";
     };
   };
@@ -895,7 +895,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kmail-account-wizard-20.12.0.tar.xz";
-      sha256 = "b14cbd75209c9e294e781ab6051f3519df1ae8559a78da409c8697a0bdee8aa3";
+      sha256 = "18waxsys15w6ki0dly4sapl1mpqr6lghbdhsg172k7lw41svsk5i";
       name = "kmail-account-wizard-20.12.0.tar.xz";
     };
   };
@@ -903,7 +903,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kmailtransport-20.12.0.tar.xz";
-      sha256 = "3ead5834ecb409f04114b30656ac8849f118929dd88cd5b120338e1c50b0bc1c";
+      sha256 = "075wn181r3ik42qxb36qkn91iwa9i2n5c1mk2i0z02dlxhs5ib9y";
       name = "kmailtransport-20.12.0.tar.xz";
     };
   };
@@ -911,7 +911,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kmbox-20.12.0.tar.xz";
-      sha256 = "c7f32faa9b9a6424c2fa063c9b0b84c3a250a7fcd37a056e3f3997428fd28ed3";
+      sha256 = "1lwfsa7l55rr7xp0aynkzjkm18n3hh5rng06zb128r4skfm2zwy7";
       name = "kmbox-20.12.0.tar.xz";
     };
   };
@@ -919,7 +919,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kmime-20.12.0.tar.xz";
-      sha256 = "03375fd4963ad87c675b091c82e4d4ecfd5b17ed513964f7567a38e6b33caf64";
+      sha256 = "0r5g7jrycf3savvn8faixlbmpzgcskj84709bdkprn1sjva5ydq3";
       name = "kmime-20.12.0.tar.xz";
     };
   };
@@ -927,7 +927,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kmines-20.12.0.tar.xz";
-      sha256 = "e59c16919880ce081cfab2f0a655e41a61db85f5ee18b827c7d70a2c07e41243";
+      sha256 = "0hqjwh3jq2npqwkvh67fyn2xnq8swiasdw5jz8f0ikl0k28id775";
       name = "kmines-20.12.0.tar.xz";
     };
   };
@@ -935,7 +935,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kmix-20.12.0.tar.xz";
-      sha256 = "161b743868a4fe3dad42c5a50a9568c61d8e44cf73f1f4f3e53e2de1c8936e72";
+      sha256 = "0wkfjg4f2b9ywprz9wbkrx28w7f6d2ahm9f58ankvzm4d0w786qn";
       name = "kmix-20.12.0.tar.xz";
     };
   };
@@ -943,7 +943,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kmousetool-20.12.0.tar.xz";
-      sha256 = "768281644d77d9cbc0e88165b411f77ec86400fe3e0961aaba4f0b41cc884e8a";
+      sha256 = "12jfi36422sgpam6229yzq069j3yyw8v8rc1x30cpnbp9mj830kn";
       name = "kmousetool-20.12.0.tar.xz";
     };
   };
@@ -951,7 +951,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kmouth-20.12.0.tar.xz";
-      sha256 = "1a97bd05b8776d8dca074252e4c34317686f93628a5eed623fadd8600d8bb228";
+      sha256 = "0a5jic6n1n5d7xifsplaca9nys0p8g1y8lj20z58svbpp02vv5qs";
       name = "kmouth-20.12.0.tar.xz";
     };
   };
@@ -959,7 +959,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kmplot-20.12.0.tar.xz";
-      sha256 = "d5ac4d6cc79fdbf4d073588a3b9e20bfb69a115b38e6516c6e1823a29e507cbd";
+      sha256 = "1gbwa2ga48qqdrn53riqbc8rmdmz42g3p2jqfg8g9nwzqxn4vb6m";
       name = "kmplot-20.12.0.tar.xz";
     };
   };
@@ -967,7 +967,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/knavalbattle-20.12.0.tar.xz";
-      sha256 = "9892c53e387d61a5caa536e0fee4f35d017deefbb57a40c6062b18bb1571380f";
+      sha256 = "03rqf4avn61b0v340ymmzgp7s0axygjgxq1nlp5aaqbx70zcb4lq";
       name = "knavalbattle-20.12.0.tar.xz";
     };
   };
@@ -975,7 +975,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/knetwalk-20.12.0.tar.xz";
-      sha256 = "5ff242b71a0f261018ce2ae5b9d0aa37635ced7352ff084ef1edc5bb0d901318";
+      sha256 = "060kj06vpigdy570izsjfgnmqqrpmb8bkr9arqc109hg3avl5wjz";
       name = "knetwalk-20.12.0.tar.xz";
     };
   };
@@ -983,7 +983,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/knights-20.12.0.tar.xz";
-      sha256 = "0b3787ca018f221eb6182953ea4f2c2c573e4231e4dfae2582405574bdde576a";
+      sha256 = "0sjpvsyp8ma0h8jsxpz46513wmrc5i7yllr932v1w8lg0758fdqb";
       name = "knights-20.12.0.tar.xz";
     };
   };
@@ -991,7 +991,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/knotes-20.12.0.tar.xz";
-      sha256 = "084ec065435b6a74973396d6bb2322321fad5c81875615e3cdc7272b40ed4e2b";
+      sha256 = "0asfxm02n9y7rpiiaml7h5fas7rj48ivpmln6fbp8sjv8djw0kh8";
       name = "knotes-20.12.0.tar.xz";
     };
   };
@@ -999,7 +999,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kolf-20.12.0.tar.xz";
-      sha256 = "20c8de0ca5f08385a5a9a94fe8df021ebffe3683872145a226edb592ff35f7d2";
+      sha256 = "1lpp6pzr5dgd4si4a8c7hcvgxgqy0bgyhkx9m6jqb0zhll6dxj10";
       name = "kolf-20.12.0.tar.xz";
     };
   };
@@ -1007,7 +1007,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kollision-20.12.0.tar.xz";
-      sha256 = "cb3c61ab261b6583d7f82d6dde3db55a324142a2c05f0bd0d392df1f9d5a1ea0";
+      sha256 = "180ybafizpwjsg80npy0l9142cjsnlyxwv9dz3bq6r8v4smn2g6b";
       name = "kollision-20.12.0.tar.xz";
     };
   };
@@ -1015,7 +1015,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kolourpaint-20.12.0.tar.xz";
-      sha256 = "d80940e27155304aa0842fa3c08d72f8e383eb45beff49dc1a66b12b030be4ca";
+      sha256 = "1jp41c1jpcb63bf4kzxy8pmq7qzqfa6w18rghjh4lc2mf7i402fq";
       name = "kolourpaint-20.12.0.tar.xz";
     };
   };
@@ -1023,7 +1023,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kompare-20.12.0.tar.xz";
-      sha256 = "6d838d59031dc91cbd0f690b881ec3b35e70e63a921c5454f709520f8646576a";
+      sha256 = "0sjp8s30ylh9yxa5874j7bk70pmkqcg8h2v91yyirj8x0dcqv0vd";
       name = "kompare-20.12.0.tar.xz";
     };
   };
@@ -1031,7 +1031,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/konqueror-20.12.0.tar.xz";
-      sha256 = "485d139eabfa5bde9be01cdd349867c9b7a68775a72d5396fd4f4d1e7d4865d8";
+      sha256 = "1n3591yiwkagznb56bd7fn3sddy9cyc39p8ww2dxwnzsmfg16pa8";
       name = "konqueror-20.12.0.tar.xz";
     };
   };
@@ -1039,7 +1039,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/konquest-20.12.0.tar.xz";
-      sha256 = "9096973444fb0ca93380374ba515011ec19eb7d5fe5f9461011d93bd0d90dc52";
+      sha256 = "0lnwj06vv4qx05hr8pzysnvrxh8y04asajrph0rsj37v8hs9g5lh";
       name = "konquest-20.12.0.tar.xz";
     };
   };
@@ -1047,7 +1047,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/konsole-20.12.0.tar.xz";
-      sha256 = "6d3ba8a4e5baeda3f8b380f122313de1421836892994f1ddf0e6872696598d59";
+      sha256 = "0ncdb6b2d1z6y3fz3519i4v1hhp17lqj5wc0ngwa7vdswnjahfvd";
       name = "konsole-20.12.0.tar.xz";
     };
   };
@@ -1055,7 +1055,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kontact-20.12.0.tar.xz";
-      sha256 = "6ffcb5f0bcea355d8f16555fbf26e7b2ccba7dabe7b8e24be6d8f02020275877";
+      sha256 = "0xsq4wh21w6qwr5y5f77mdyvmk5jwwkbypsm2s7msdgapkqbbz3g";
       name = "kontact-20.12.0.tar.xz";
     };
   };
@@ -1063,7 +1063,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kontactinterface-20.12.0.tar.xz";
-      sha256 = "cf947c8cde12af33c25bd1fcca9a7f25828b75b25c38ea5250a1b4a9d5d188bb";
+      sha256 = "1fw8s7askd51a19flf2wn9sqp0i5gydcmz6ibg137bqjvs67r56g";
       name = "kontactinterface-20.12.0.tar.xz";
     };
   };
@@ -1071,7 +1071,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kontrast-20.12.0.tar.xz";
-      sha256 = "b5cc97ee0c1c2bde2249c2dd286570bb3d7da9cc563cf6d7c2c3478cb1dc8389";
+      sha256 = "12c3vjqqqiy3qbbzcg2nrjlpsgdvf1jjipf294idwaqw1kp9gk5m";
       name = "kontrast-20.12.0.tar.xz";
     };
   };
@@ -1079,7 +1079,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/konversation-20.12.0.tar.xz";
-      sha256 = "d933d6b2f3dab4633cf58f5ea7b961cb8a7886d09263f9199fa7228eaadf5e8c";
+      sha256 = "132yvym8w8m7kwczjqwjs237i2nbc6wsfplgyly67d6syfrdccyr";
       name = "konversation-20.12.0.tar.xz";
     };
   };
@@ -1087,7 +1087,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kopete-20.12.0.tar.xz";
-      sha256 = "f6d3daf864004b5739c967c49c30bef1ca8fc5b266977705379499a1b2d7feda";
+      sha256 = "1npysyra36cl6w2pg5v6nb2qzjpipqq9ri37r4wmfjq0ckwdmlzn";
       name = "kopete-20.12.0.tar.xz";
     };
   };
@@ -1095,7 +1095,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/korganizer-20.12.0.tar.xz";
-      sha256 = "3e6d4d54dda36b174cb531a6c9a542734a8f564bb6971d40549bf09baecfbb2c";
+      sha256 = "0b5vryp9pw4vai01v5xn9db8yjkk8ajwk9iinm61fsx3vma4sv9y";
       name = "korganizer-20.12.0.tar.xz";
     };
   };
@@ -1103,7 +1103,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kosmindoormap-20.12.0.tar.xz";
-      sha256 = "c1c1de825cc0dddce608372c8046b667b3f2154330205a8e824fe63dfbab49e2";
+      sha256 = "1qj9mgxkvrjgha75l81h8caz5cv7nr380b1p13kdrpf0bj1dxhf1";
       name = "kosmindoormap-20.12.0.tar.xz";
     };
   };
@@ -1111,7 +1111,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kpat-20.12.0.tar.xz";
-      sha256 = "c00f9afeb7b2d4e37e626a9379df08f30077d0c1965a674795b099dd11588d8f";
+      sha256 = "13wdb08xv6dhjm3nfnlnq787f07k13gpk4vac9zf7m5jnzz9l3y0";
       name = "kpat-20.12.0.tar.xz";
     };
   };
@@ -1119,7 +1119,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kpimtextedit-20.12.0.tar.xz";
-      sha256 = "64fb748137768b0450c202dfccaf085eb5711b5394283b73c39bc4a2c0a269e6";
+      sha256 = "1rk9lb0a5i4vqdrkna4lacdp3day12pwrpq2q98092vn6y0p9yv4";
       name = "kpimtextedit-20.12.0.tar.xz";
     };
   };
@@ -1127,7 +1127,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kpkpass-20.12.0.tar.xz";
-      sha256 = "a337c2e374d1b2e820b921911484425aabd4fe864fd5c8103931b7294d3617ec";
+      sha256 = "1v0p6r6jkdri748cimaghvzd9ass8a219491p4hficnifkiw4dx3";
       name = "kpkpass-20.12.0.tar.xz";
     };
   };
@@ -1135,7 +1135,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kpmcore-20.12.0.tar.xz";
-      sha256 = "9227c3a06e18e31271b630e0f1de7c7c3ddabe9cca7b6f8cb24c5c800a52d79e";
+      sha256 = "17npa8580p2cna66yyyakjzdlgbwgkgg3q1hnrqi5qqqdshc69wj";
       name = "kpmcore-20.12.0.tar.xz";
     };
   };
@@ -1143,7 +1143,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kpublictransport-20.12.0.tar.xz";
-      sha256 = "9defb083b87b06ee721d10f9d201e6f5ee76547620ceab1bb76b1f2c17308c67";
+      sha256 = "0rwc60bjq7vbnwdspki0fra7dvpmwq0x5y8h3mrfw1kvp21v1vwx";
       name = "kpublictransport-20.12.0.tar.xz";
     };
   };
@@ -1151,7 +1151,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kqtquickcharts-20.12.0.tar.xz";
-      sha256 = "6034c27b6f75c7fba7c4bf468661022d8f7f38cf2728af82095b2de41eab2cb1";
+      sha256 = "1c9cmcgf8bav161aya17rww7z3rd09hqcimzqjkzpivmdxxw4d30";
       name = "kqtquickcharts-20.12.0.tar.xz";
     };
   };
@@ -1159,7 +1159,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/krdc-20.12.0.tar.xz";
-      sha256 = "c5c73594018f3774ff828ff0e90c22e79bf5b7a9a41447b2d8bd27c6eee62b4a";
+      sha256 = "0jibwvpcc9xxv2r4f554m6vzb6z7486fkw4ghbzp8dwg06a3biy5";
       name = "krdc-20.12.0.tar.xz";
     };
   };
@@ -1167,7 +1167,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kreversi-20.12.0.tar.xz";
-      sha256 = "9c6ab533fca996ef12b5c49578113daef5b416059a9ada238837f1c778e86afe";
+      sha256 = "1zkax1wcgw9pi0ixm6ls0lbb9xdf7l8pi5f4nl9fz5m9zhrvaslw";
       name = "kreversi-20.12.0.tar.xz";
     };
   };
@@ -1175,7 +1175,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/krfb-20.12.0.tar.xz";
-      sha256 = "8327804ccbdffefa7cc29f64d953d423843abe33e2af62d2a367a0645ea42e54";
+      sha256 = "0m1flig69837lg965bz26fz3m113si9xjr4zq9ygmznzrd6809w3";
       name = "krfb-20.12.0.tar.xz";
     };
   };
@@ -1183,7 +1183,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kross-interpreters-20.12.0.tar.xz";
-      sha256 = "4bb0b7f2e071ec6a63ca85defa8a0951c827fd7dab69d090a014f8eadad1ad2b";
+      sha256 = "0axds7dfmy0ll28d0sdbgpyjgj2i165gmpl5r9inmv3iw3rbgc2b";
       name = "kross-interpreters-20.12.0.tar.xz";
     };
   };
@@ -1191,7 +1191,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kruler-20.12.0.tar.xz";
-      sha256 = "4976fdef20abc10e05122f6d284f0b3cd187ce7bf56a3ae286ad693a5d6e259c";
+      sha256 = "1715drfklsddhvi3lspmgg78gl9w1d7jhv9g282hxhdb43pzsxj9";
       name = "kruler-20.12.0.tar.xz";
     };
   };
@@ -1199,7 +1199,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kshisen-20.12.0.tar.xz";
-      sha256 = "cb3dbf3c8dae6aa4ea1b591cc8e5964ff53e3e5e8d5b8aaedeb1c5191cc83cc3";
+      sha256 = "1hrwr0f1kidivsp8lnwdbqz3xxagjvjwh72r3gma8smfilybygfb";
       name = "kshisen-20.12.0.tar.xz";
     };
   };
@@ -1207,7 +1207,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/ksirk-20.12.0.tar.xz";
-      sha256 = "415846803df9bd2180d2b865efd6fa0a2deffb5ac95435e0038c7dd341b5c783";
+      sha256 = "10y7nm0x6zcc0gh3am69bbxyyb8azbbfyrdqsa023ggr7n04cn21";
       name = "ksirk-20.12.0.tar.xz";
     };
   };
@@ -1215,7 +1215,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/ksmtp-20.12.0.tar.xz";
-      sha256 = "39682dc5464fd269c75eb67a363ae438ed1e3e0af0d1cb6a742dd6fe17e437f7";
+      sha256 = "1xrpwhbzxmidfimcplgh18z1xv9qwhx3cymnbv3nkljg8v2jss1r";
       name = "ksmtp-20.12.0.tar.xz";
     };
   };
@@ -1223,7 +1223,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/ksnakeduel-20.12.0.tar.xz";
-      sha256 = "9feb7336aa46192c5336ac39fc1be698bf0e029fd0ca21dcdbbf0f8b8a78e656";
+      sha256 = "0mp6g258n3xzvgf23jnhkw10xgwqwqdzqfdc6r9jq6a6m8v77swz";
       name = "ksnakeduel-20.12.0.tar.xz";
     };
   };
@@ -1231,7 +1231,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kspaceduel-20.12.0.tar.xz";
-      sha256 = "51b5aab6328c8c41705730fe9b4640a697657ca15a8c5754a84cb8f8bc813daa";
+      sha256 = "1aixh6ygif2cm1a5g32sl5y6b5x68139pzihaxq4334c6avamdai";
       name = "kspaceduel-20.12.0.tar.xz";
     };
   };
@@ -1239,7 +1239,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/ksquares-20.12.0.tar.xz";
-      sha256 = "3e0c04117526e121668d4b5482e2f68d0bdcf3f373a76466e07c0aea17180d32";
+      sha256 = "0chd30byl2kww1k699vkygrxq2wdyvi84m2bimk23q96fl8h831y";
       name = "ksquares-20.12.0.tar.xz";
     };
   };
@@ -1247,7 +1247,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/ksudoku-20.12.0.tar.xz";
-      sha256 = "22bc6360666ebabffc58f09b1cd3e330d7c57257d7e33ad2ba3687a98ecf465e";
+      sha256 = "0pj6ry7ak1rnpb93mqypaxrcbmrhwg9ir6zhb3ybzfkfcrh67g12";
       name = "ksudoku-20.12.0.tar.xz";
     };
   };
@@ -1255,7 +1255,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/ksystemlog-20.12.0.tar.xz";
-      sha256 = "dd485238d4c2cd0ab2c603d5fc4ec60c6f4603ee5e3876cca577011cd0749508";
+      sha256 = "024mfk81q0bplp67cf2yxq1lcvqcqr7grm83qsr0mkf2shw54j6x";
       name = "ksystemlog-20.12.0.tar.xz";
     };
   };
@@ -1263,7 +1263,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kteatime-20.12.0.tar.xz";
-      sha256 = "fabef94581df93d805c69b62407599a4adf8fe504b60e3c2479db22223e0e9ee";
+      sha256 = "1vp9w0ij5clx8z1f6q2ba3zgibd4k5sl0qlvqq2xi4yzh52zkgps";
       name = "kteatime-20.12.0.tar.xz";
     };
   };
@@ -1271,7 +1271,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/ktimer-20.12.0.tar.xz";
-      sha256 = "9a9ec2385c39b4f225bc07071de2c708cba77ec0d69543250a70003fcb2edf89";
+      sha256 = "12fz5v5ky03h18jl75fnq1zagjq8qzi1s1q7phjz5d1rbhwc57ls";
       name = "ktimer-20.12.0.tar.xz";
     };
   };
@@ -1279,7 +1279,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/ktnef-20.12.0.tar.xz";
-      sha256 = "755307e99f7ced99695a19d3beceb074c0479db2670b8feed3c25b5b1f274f97";
+      sha256 = "15sg4wgmnny2sgp8y2v7naflgh3ln37bxlqrb9lrkvbwkzlhflvm";
       name = "ktnef-20.12.0.tar.xz";
     };
   };
@@ -1287,7 +1287,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/ktorrent-20.12.0.tar.xz";
-      sha256 = "e4b55c47ceea349e8cc248b74e27ae42c53cd48dc6bfcf416519c7bb5a399749";
+      sha256 = "0jcp75dbpiqrcm0wzgy6ipa3ria2mqklxds8qa69wd7arr3mrdg4";
       name = "ktorrent-20.12.0.tar.xz";
     };
   };
@@ -1295,7 +1295,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/ktouch-20.12.0.tar.xz";
-      sha256 = "22ae749d176ab2aba408f670579bd993c84156d1d757e9ddf38aa43e156717e9";
+      sha256 = "1s8pcwakx94aygfyjmyps5b43j4kv6dmfw7n12japcka2yfp9bi2";
       name = "ktouch-20.12.0.tar.xz";
     };
   };
@@ -1303,7 +1303,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/ktp-accounts-kcm-20.12.0.tar.xz";
-      sha256 = "a3229b8619a01f96bc7683deec8b838278efdf96dcea98c00d47b5524704c6fd";
+      sha256 = "1zf60i3m5da71p09isnwjvgyyy42hf5yrpl3fsy9c7x03639n8m3";
       name = "ktp-accounts-kcm-20.12.0.tar.xz";
     };
   };
@@ -1311,7 +1311,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/ktp-approver-20.12.0.tar.xz";
-      sha256 = "f29357db106e493a2f32be6c64201aeeba0c21e64c349df9f5f0c9e8de547239";
+      sha256 = "0fbjakgfijghypwrsd2cwqhhrfpf38h68v5y68pkljbf23dmg4zj";
       name = "ktp-approver-20.12.0.tar.xz";
     };
   };
@@ -1319,7 +1319,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/ktp-auth-handler-20.12.0.tar.xz";
-      sha256 = "9b414f1eeb7b3ceecf357f4feabc8a963bab372fc0c4c3f36d7a890cf1883b18";
+      sha256 = "061vi3qhr2bsdprw7i605wvsnfwniayflkvz6p7ywg3vxcg4yhcv";
       name = "ktp-auth-handler-20.12.0.tar.xz";
     };
   };
@@ -1327,7 +1327,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/ktp-call-ui-20.12.0.tar.xz";
-      sha256 = "2deabfe55dcc55c2342e2fd2281f040fcd3a4f979b4f5a0f6ff9ff907784110a";
+      sha256 = "02hihivr1zzrdw7mlkwvjx7kmk8g0hgjilig5qsc4mfcbpjvzsid";
       name = "ktp-call-ui-20.12.0.tar.xz";
     };
   };
@@ -1335,7 +1335,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/ktp-common-internals-20.12.0.tar.xz";
-      sha256 = "f8e893bb3aa2cf72dc6408105935751d7c9a97aa414cd7ab449e6d3d8a6b433f";
+      sha256 = "0gs3df53svcy8jmxfk21mabrlz0xflsmj408ckf75kx27axr7s7q";
       name = "ktp-common-internals-20.12.0.tar.xz";
     };
   };
@@ -1343,7 +1343,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/ktp-contact-list-20.12.0.tar.xz";
-      sha256 = "a40a66654a88895834f89a67fea6874a7d623eb5390440b6dfd6076c83ab7a87";
+      sha256 = "11vsmf1nq1ynvyv4011rnlz64zaahykgwrwsz0s5i2c899jnc2m4";
       name = "ktp-contact-list-20.12.0.tar.xz";
     };
   };
@@ -1351,7 +1351,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/ktp-contact-runner-20.12.0.tar.xz";
-      sha256 = "fec5769b48b9edefd594a1f49a671bf7bc77191e481e48bc795c2f4866f1ec5b";
+      sha256 = "0nzcy5k4hbswg6y4h7j83qcpgg7p3dkrmx51jkayzvdr92dpdigy";
       name = "ktp-contact-runner-20.12.0.tar.xz";
     };
   };
@@ -1359,7 +1359,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/ktp-desktop-applets-20.12.0.tar.xz";
-      sha256 = "e7eacd6cf7cd5600be8aec7cb40c2dffb714025c14586f2957ee692da5b7c168";
+      sha256 = "0s61nyjjssgfawlnyn0lbh119dzz5l6b8z7ciaz00mndyxncvsp7";
       name = "ktp-desktop-applets-20.12.0.tar.xz";
     };
   };
@@ -1367,7 +1367,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/ktp-filetransfer-handler-20.12.0.tar.xz";
-      sha256 = "f2082fca6c70f5b6ccc30163b47a2d12cc0e149d4a46066fd7d412965d2a9004";
+      sha256 = "014h59frc4nlsxphcijakla0xk0j5mxb8qq1qg6bdxbhdk52y27j";
       name = "ktp-filetransfer-handler-20.12.0.tar.xz";
     };
   };
@@ -1375,7 +1375,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/ktp-kded-module-20.12.0.tar.xz";
-      sha256 = "56e8dbb1673801c99e9760e1de2e61303d155d3ca813b5967512c7f4a004716d";
+      sha256 = "0vbi0jhg9iqjfnbba4x87ifiag9hc4pdxqb0jygcj09qcyqxps2n";
       name = "ktp-kded-module-20.12.0.tar.xz";
     };
   };
@@ -1383,7 +1383,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/ktp-send-file-20.12.0.tar.xz";
-      sha256 = "3f97d06b4b8a924e1ea9fa96f24e0d8d93e5c5cf872612103e36550663657448";
+      sha256 = "0j3lcmihcm9n7q8149l7rz2yb4wd1m7g55psm4g4x4la9dmx15rz";
       name = "ktp-send-file-20.12.0.tar.xz";
     };
   };
@@ -1391,7 +1391,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/ktp-text-ui-20.12.0.tar.xz";
-      sha256 = "25fd230f5fb4e688750df6fa13953c1b398372fe4846ba65541693d4e74cc395";
+      sha256 = "15f39kkx94qnaijvlij8zrr86f8v7jai7ypn1msqirmlbw7j7z95";
       name = "ktp-text-ui-20.12.0.tar.xz";
     };
   };
@@ -1399,7 +1399,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/ktuberling-20.12.0.tar.xz";
-      sha256 = "215a1158bd0dcac7cd0fec2a88d08aa381c3804059b3bc9a11179c47294e9b56";
+      sha256 = "0mlv9qllg70p26dbrcsr820c70d3ib88hapc1z6wgjhdpmc12ni1";
       name = "ktuberling-20.12.0.tar.xz";
     };
   };
@@ -1407,7 +1407,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kturtle-20.12.0.tar.xz";
-      sha256 = "bf60bff1b207857faa9f970099e447d04962ce8c09018c10f5e6dd07f381e68d";
+      sha256 = "13g6h7rhgpg6yl88q089ik764jfh8zj9j04pkym7z187nbqvyq5z";
       name = "kturtle-20.12.0.tar.xz";
     };
   };
@@ -1415,7 +1415,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kubrick-20.12.0.tar.xz";
-      sha256 = "f88a4f43a9ba7640bc08c47435532d48ebe20a8c79ef2211d05a1fd3f8f57540";
+      sha256 = "0h3mypwd67sss08j5vvrih5f5ss85m9kax6412y40xmsm51lz2pq";
       name = "kubrick-20.12.0.tar.xz";
     };
   };
@@ -1423,7 +1423,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kwalletmanager-20.12.0.tar.xz";
-      sha256 = "8253d2bdba00c8e016572296de60452fd0f82944e175d7914d7527131e74b8ee";
+      sha256 = "1vmqfhg169vm9n8xfxg18hlzil1g8mhdx5i2awbf1j00payx4lw2";
       name = "kwalletmanager-20.12.0.tar.xz";
     };
   };
@@ -1431,7 +1431,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kwave-20.12.0.tar.xz";
-      sha256 = "0448a54a0a48953dfaf9f8ac5b0cc4fde4ceb407063eee724b2ade1e69cc9d45";
+      sha256 = "0icxrilixpia9drfwgh60yscxr7xqh65pb7qz7x3v5a8195aaj04";
       name = "kwave-20.12.0.tar.xz";
     };
   };
@@ -1439,7 +1439,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/kwordquiz-20.12.0.tar.xz";
-      sha256 = "e8b6eb31abee41e190775a4cb9d36631e1ca93e796b9efa074751dc248f87b66";
+      sha256 = "0rkvz14c47bmfjhfzfcnwy9wmq9icv9vjk2sfy8f2hgfmcqypdp8";
       name = "kwordquiz-20.12.0.tar.xz";
     };
   };
@@ -1447,7 +1447,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/libgravatar-20.12.0.tar.xz";
-      sha256 = "8800c4a5270725abcaa1bc2c1739e5f5e8a56e403419581946dee7994a1df375";
+      sha256 = "0xgk3m59kryy8qcmh69l81pabs7mwlwifb5wl75an9874yjw8048";
       name = "libgravatar-20.12.0.tar.xz";
     };
   };
@@ -1455,7 +1455,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/libkcddb-20.12.0.tar.xz";
-      sha256 = "a922f201a9366f66ab3292f3f9e34d03fbd0183a6c23d8b5bd3730b69c567b25";
+      sha256 = "09bvasfbcc1ppnsxh8vc78cd1yq39pizkwwj6amncvrnm40z48m9";
       name = "libkcddb-20.12.0.tar.xz";
     };
   };
@@ -1463,7 +1463,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/libkcompactdisc-20.12.0.tar.xz";
-      sha256 = "e74c0a2952ab93213482851a2cf2bc3299f33614467d73054f871e26d6092078";
+      sha256 = "0y1017b2c7l79w2p6za62hvg769jpkr2q6l5h8s234xba8lhlk77";
       name = "libkcompactdisc-20.12.0.tar.xz";
     };
   };
@@ -1471,7 +1471,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/libkdcraw-20.12.0.tar.xz";
-      sha256 = "99926c46cbf77aa28da63b0a625980d47beb5291ce00f6a187d77e37e9752e5a";
+      sha256 = "0niffplkfznphyhzc06fj59fnyylh1cn42ivls6s4ypprd36r4lr";
       name = "libkdcraw-20.12.0.tar.xz";
     };
   };
@@ -1479,7 +1479,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/libkdegames-20.12.0.tar.xz";
-      sha256 = "48a019d871a99ae903b8dd01482473aae32d10d55cac918f2b8626e37958688b";
+      sha256 = "12v8b1wy69l65f7r3b2wsl82vqxafcj4h0fxp01yk6m9f7c1k828";
       name = "libkdegames-20.12.0.tar.xz";
     };
   };
@@ -1487,7 +1487,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/libkdepim-20.12.0.tar.xz";
-      sha256 = "587265834c1c05877e6a48fe1687e1907378cad10b3a13cc691ec5227b467a10";
+      sha256 = "043s8rxj5i8yd7616fhbs757hwwhw63idzj8d9z8f18w9j1nawjq";
       name = "libkdepim-20.12.0.tar.xz";
     };
   };
@@ -1495,7 +1495,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/libkeduvocdocument-20.12.0.tar.xz";
-      sha256 = "a6df8eb7f5269f4853bee0491c6cd9d15631e734f67dddc17d7e9091443e049e";
+      sha256 = "17h47r29343ygp0xszgn6kkk2mniv5n1qjg0pr9li7r6ynvqxpx6";
       name = "libkeduvocdocument-20.12.0.tar.xz";
     };
   };
@@ -1503,7 +1503,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/libkexiv2-20.12.0.tar.xz";
-      sha256 = "534a28648861f1d10e46a5b95c4c7dc27eb2028bf1e0cddd9814237d9c8d114c";
+      sha256 = "0k0iinf7s8qlk3fwvq7iic1b4zn2gm65rfd58q7d3wb1i1j2hjjk";
       name = "libkexiv2-20.12.0.tar.xz";
     };
   };
@@ -1511,7 +1511,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/libkgapi-20.12.0.tar.xz";
-      sha256 = "da3f183df9ae5efde8244a0558203a27d0905e94b6af8721e570ad9820c31009";
+      sha256 = "028hqch9ibbhwlhqgbxnjig91l1778h5h1aa4klgspmfz4yihgys";
       name = "libkgapi-20.12.0.tar.xz";
     };
   };
@@ -1519,7 +1519,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/libkipi-20.12.0.tar.xz";
-      sha256 = "efb8b33f495a7481e2d1b69954980761f7f267dbc1d287cd1f77fe970d04b42e";
+      sha256 = "0bml0h6rgzkp3z6qgln1vdkz5xv10yc596dns7i82x2s94zv7f7g";
       name = "libkipi-20.12.0.tar.xz";
     };
   };
@@ -1527,7 +1527,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/libkleo-20.12.0.tar.xz";
-      sha256 = "9da666931763520582047cf472dac436b6efac076f0245befc0f884658c6f91e";
+      sha256 = "07prqrc4d20gzjz4a0kg0ynfzdinqkd75x3w0j10alk32y9nd9lx";
       name = "libkleo-20.12.0.tar.xz";
     };
   };
@@ -1535,7 +1535,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/libkmahjongg-20.12.0.tar.xz";
-      sha256 = "d8bd7cf2ac1cf3e5c2616849eaddc513c2a8f45c795ad53c75254e7cdcfa9282";
+      sha256 = "10ljzbf7qki5flydankrbksaihhkqpfyljb8c71fbwqwmkr7rgfq";
       name = "libkmahjongg-20.12.0.tar.xz";
     };
   };
@@ -1543,7 +1543,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/libkomparediff2-20.12.0.tar.xz";
-      sha256 = "8b92b729d2d1c7998b22ffd6a7ae95f46954785d4855ce6cfa7a1fb401cf66ec";
+      sha256 = "1v36rw0v87vsz9ncwma8bmw58sgljnpagmpz4a5rkiyis8lvg4lb";
       name = "libkomparediff2-20.12.0.tar.xz";
     };
   };
@@ -1551,7 +1551,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/libksane-20.12.0.tar.xz";
-      sha256 = "5bc01f05a55e1d97a45352b9f708af25e09324618836b8a60c59fa2c6e77d066";
+      sha256 = "0rnhfxp2ryjr1jkbhdl8c4j97q15mw4ggfajafj9f7ayll2izh2v";
       name = "libksane-20.12.0.tar.xz";
     };
   };
@@ -1559,7 +1559,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/libksieve-20.12.0.tar.xz";
-      sha256 = "45698fe9b04b1c400094aef80920acbbf9a811e64db5a3ea3d821cc7c1578da7";
+      sha256 = "19wdaz0wf7427pma7dadwq8siydvmhh0ky5fjh04072bn3lqysa5";
       name = "libksieve-20.12.0.tar.xz";
     };
   };
@@ -1567,7 +1567,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/libktorrent-20.12.0.tar.xz";
-      sha256 = "3780a29f401c02b1851d39fcad4697cc105371a70fefa28fde090830c66968e7";
+      sha256 = "1rv8d7330209vs7s5vqglxqm646cjx3avz1r3n2v20hw82gs501p";
       name = "libktorrent-20.12.0.tar.xz";
     };
   };
@@ -1575,7 +1575,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/lokalize-20.12.0.tar.xz";
-      sha256 = "c3229f3fa876e6b096b29d9b578ecf9bfd93d5ff46ab23df4edfdf821f2c2fde";
+      sha256 = "1pig5hgq5pyz9vgj7as6zzar7zcvry75g6wxnabb1rknm0zry8n3";
       name = "lokalize-20.12.0.tar.xz";
     };
   };
@@ -1583,7 +1583,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/lskat-20.12.0.tar.xz";
-      sha256 = "914afb2cd3ad905f5f232d4904775dce3de8913c10704c34ee924f626effe9f1";
+      sha256 = "1wg9zxp64kwjxqs4qw0h7j8yhgffbmvh8j9d4dgmz45dscngnjli";
       name = "lskat-20.12.0.tar.xz";
     };
   };
@@ -1591,7 +1591,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/mailcommon-20.12.0.tar.xz";
-      sha256 = "d5601ae3b93f37216c726b8b0173b7af2023a29e9116c3c3fcf574cd944b76ce";
+      sha256 = "1kkn9facsx7mzk1w65liksi2685gnxrh32vbf9n22drzp7iilq6m";
       name = "mailcommon-20.12.0.tar.xz";
     };
   };
@@ -1599,7 +1599,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/mailimporter-20.12.0.tar.xz";
-      sha256 = "7b7b184ce4d9e59686f9d87c6e86869bae3dfec6e44d9af3370febc3bc206b73";
+      sha256 = "0wvb42yc7sqg6zrrlkg4qvz3vblvhs36wz6qz639drfrwi61hyvv";
       name = "mailimporter-20.12.0.tar.xz";
     };
   };
@@ -1607,7 +1607,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/marble-20.12.0.tar.xz";
-      sha256 = "aa5a7891a7f8d0b6b9abdcbc99fc4dc783f6b93e898b3b9fcbe69b7348c1eb85";
+      sha256 = "11gbq54776z6rfgkp2w97swzd0y79py9kg6wmfwvdl7qly8phnma";
       name = "marble-20.12.0.tar.xz";
     };
   };
@@ -1615,7 +1615,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/markdownpart-20.12.0.tar.xz";
-      sha256 = "49d1c972a3ded86e52b464f811ec21554cc74024c967470caaa8ed1c1ba93e57";
+      sha256 = "0mrym4dirvd8m864fry94i0cfk2m47n13y34ni96xn6yldrckla9";
       name = "markdownpart-20.12.0.tar.xz";
     };
   };
@@ -1623,7 +1623,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/mbox-importer-20.12.0.tar.xz";
-      sha256 = "74a71d17f33cc81400bdadccb1e5905f87dac5ea40a8e8da5bc8ea1ee3cd350b";
+      sha256 = "02rmrpiixsn8bgdfia20xb2xm1szj3jv3k5dpl019j1wycbiv9vl";
       name = "mbox-importer-20.12.0.tar.xz";
     };
   };
@@ -1631,7 +1631,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/messagelib-20.12.0.tar.xz";
-      sha256 = "b0a126d2544b3cdfb025caca6374dad2708e9112fe4118f8a94684a9c15fc3f1";
+      sha256 = "1wf3bz0sk126m7w1hhgy2a8qww6jv9s67jna4nqdyg2bak92d8dh";
       name = "messagelib-20.12.0.tar.xz";
     };
   };
@@ -1639,7 +1639,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/minuet-20.12.0.tar.xz";
-      sha256 = "ffd16fab1d009e77f0fb8fdcc857cede050d7b6371aca690cb40c5f7b8a5f1a4";
+      sha256 = "197ilnwggia0rf8adb3icdxhs1fyrrbwip4gzgq7g7h03nmnzlgz";
       name = "minuet-20.12.0.tar.xz";
     };
   };
@@ -1647,7 +1647,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/okular-20.12.0.tar.xz";
-      sha256 = "972c5395dad9c47b0251237b476d569bcd21855710a1bf8ec50fa7e6f0472bce";
+      sha256 = "1kib8zqfd9qgqn7bz88hay2j3kcvarnlfyr3a417pi6rvaam6b4p";
       name = "okular-20.12.0.tar.xz";
     };
   };
@@ -1655,7 +1655,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/palapeli-20.12.0.tar.xz";
-      sha256 = "ab346cc16728808ae68b2edbbec9f3a9fecfd7a44521f4807854d2fec94bbf77";
+      sha256 = "0xxz9g4zxljlg20g88a5lkbwzzm9yg4vxnrfigk8m018cz0nqd5b";
       name = "palapeli-20.12.0.tar.xz";
     };
   };
@@ -1663,7 +1663,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/parley-20.12.0.tar.xz";
-      sha256 = "18e30dccb7a5c47a1acbeca594fde7b9f4275129914aaad8e723e940af52f738";
+      sha256 = "0f7paapl1s93wzcaljli558jgx5rwzyr99gcrcd7mi55nz60vqqq";
       name = "parley-20.12.0.tar.xz";
     };
   };
@@ -1671,7 +1671,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/partitionmanager-20.12.0.tar.xz";
-      sha256 = "77e9edb7fac1f0a1798c0dcf1a422f4dabb710921a9026b4e1e06803ee2be31e";
+      sha256 = "07p35gp06s70w6s2d40sj88bgasd5x11mkqdiiws3w61zavyvsbp";
       name = "partitionmanager-20.12.0.tar.xz";
     };
   };
@@ -1679,7 +1679,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/picmi-20.12.0.tar.xz";
-      sha256 = "5fd7c2e38eac38a1471d42f0a2723756e06efecc8668fed1ff0c4069494dd8b5";
+      sha256 = "1dfq9m4njh0czz8zws46rkz6xq2n6xra5w223m3s2f5civiw5msz";
       name = "picmi-20.12.0.tar.xz";
     };
   };
@@ -1687,7 +1687,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/pimcommon-20.12.0.tar.xz";
-      sha256 = "54c6e51730bc10c67bade70a67f2500aa4fe4d2db32572bff3fecc4f7ab85c5c";
+      sha256 = "0p2wp1x4zk7yyfzp49dk5m6zx90aa3r6f2p7mmxwc45w60bybijl";
       name = "pimcommon-20.12.0.tar.xz";
     };
   };
@@ -1695,7 +1695,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/pim-data-exporter-20.12.0.tar.xz";
-      sha256 = "b4af9554e1f425798340f9d6e8fb70e31305faaf4f071e8a7195b993bbeb5f48";
+      sha256 = "0j2zxfxr7fcmf651w1sgmzx0a4z3f3xyimpr821pj9glw5a9bbxl";
       name = "pim-data-exporter-20.12.0.tar.xz";
     };
   };
@@ -1703,7 +1703,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/pim-sieve-editor-20.12.0.tar.xz";
-      sha256 = "07f940ffd38adc071d267f32bea9777d34b2ed33ac3177534d52e5e8daba3daf";
+      sha256 = "1brxpbdfiraj9m9pfcdc6gnv4d3xfylvwckz4qfhgp4asgzl1y87";
       name = "pim-sieve-editor-20.12.0.tar.xz";
     };
   };
@@ -1711,7 +1711,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/poxml-20.12.0.tar.xz";
-      sha256 = "799af7bf24e336023f5f89e22593931a1f5d95fbcec3f65d39ab7de75d3e2e1a";
+      sha256 = "06if7rfyfzdb75fzdhyfzfams7qsjf9jbql9bwzh4dp34jzzg6kr";
       name = "poxml-20.12.0.tar.xz";
     };
   };
@@ -1719,7 +1719,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/print-manager-20.12.0.tar.xz";
-      sha256 = "da373dbc907eda513ee8d41b8b2b3a118d390bae62b829c77076f63b1c3168d3";
+      sha256 = "1lv864f3pxknf33jkf32mq5kk38i78mqn6ylx0z53nkyj2y3sdys";
       name = "print-manager-20.12.0.tar.xz";
     };
   };
@@ -1727,7 +1727,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/rocs-20.12.0.tar.xz";
-      sha256 = "3f7016c98f37202d4bbd82fc62ff2afcdc60725957a522de2db2856528808458";
+      sha256 = "0n44h0l6b1dj5pg259apb5r61p7w5bzn5z42pm5js81piz4icw1z";
       name = "rocs-20.12.0.tar.xz";
     };
   };
@@ -1735,7 +1735,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/signon-kwallet-extension-20.12.0.tar.xz";
-      sha256 = "7019c1b9b42930c2b0ab197674eeb435eccf6fef2aeda8b87a989479b1ee1e2e";
+      sha256 = "0bhyxsqpk54qgawaiv9axxpwzv1mnkp78xhrmfqc4c19njww26bh";
       name = "signon-kwallet-extension-20.12.0.tar.xz";
     };
   };
@@ -1743,7 +1743,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/spectacle-20.12.0.tar.xz";
-      sha256 = "0efa48c9646c8df804d2dd474fbce7f131f3918d9acd10e43cf983f699768e1a";
+      sha256 = "06lffsczd0zr7kj11kcsin8z6cgiwyy4yiyxs82gi3bcck4liyhf";
       name = "spectacle-20.12.0.tar.xz";
     };
   };
@@ -1751,7 +1751,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/step-20.12.0.tar.xz";
-      sha256 = "98d07be949cbca0d6088d3de2383d596a01f74c16fac73192478c34e1ebe8cc1";
+      sha256 = "1hccpqg4xhvq4hcp7b3gq5s1z84nsn1j7pnki1h0vjnb97lppl4q";
       name = "step-20.12.0.tar.xz";
     };
   };
@@ -1759,7 +1759,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/svgpart-20.12.0.tar.xz";
-      sha256 = "bc018419d05078f1ddf5b991c9c76448b1b1722dba914085553bde253b7895f5";
+      sha256 = "1xcmg0xjbpivan2l14ds5mrb3ca8ck3wk4drypfz2y2hs0cq80dw";
       name = "svgpart-20.12.0.tar.xz";
     };
   };
@@ -1767,7 +1767,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/sweeper-20.12.0.tar.xz";
-      sha256 = "2ec17afbe7f9f575cc8f6e1f8badfeb9b743b42a7d901bb54c01d6e84c95c454";
+      sha256 = "0m64jm6fimh19jsip43x5as47dxrzsnqn7vfiz67bxgrwzxpmh9f";
       name = "sweeper-20.12.0.tar.xz";
     };
   };
@@ -1775,7 +1775,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/umbrello-20.12.0.tar.xz";
-      sha256 = "216bfa1bca11c28d41c3d2f8ba818b03090d138b00def56221d1901bff63b4b7";
+      sha256 = "1dxlcgzip46i45igbph0ic9hs283if0vmy6jqd0qvhhir8dzlsr1";
       name = "umbrello-20.12.0.tar.xz";
     };
   };
@@ -1783,7 +1783,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/yakuake-20.12.0.tar.xz";
-      sha256 = "a1a1f914ffb4364ba57dd66daf9366aeb9da8fe0d14b4c41b5a7ad3befdcbb9c";
+      sha256 = "175vvkpkpbd7nm0lqjyiw27xmfdfcs9syvfngnjlndmlzwagk8d1";
       name = "yakuake-20.12.0.tar.xz";
     };
   };
@@ -1791,7 +1791,7 @@
     version = "20.12.0";
     src = fetchurl {
       url = "${mirror}/stable/release-service/20.12.0/src/zeroconf-ioslave-20.12.0.tar.xz";
-      sha256 = "04d70b4b504ff157dfb7c98a0512fe066d8ff901394883064626396c4dff9d14";
+      sha256 = "054xzx6nqf968q386j1r07wqyv86zq90b2n9nzgmgwaga15hpmq4";
       name = "zeroconf-ioslave-20.12.0.tar.xz";
     };
   };
diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
index ecca8c5bfdde..886074c44e64 100644
--- a/pkgs/desktops/plasma-5/srcs.nix
+++ b/pkgs/desktops/plasma-5/srcs.nix
@@ -7,7 +7,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/bluedevil-5.20.4.tar.xz";
-      sha256 = "522ad4ff3f3fc4e213328f821041d40b5126d0d3ca49ecc9aea35c59e2c64129";
+      sha256 = "0aa1qvi5jp53mv4yqjfasg82cl8bsi0i10lg689y5i1z7zzx8ajj";
       name = "bluedevil-5.20.4.tar.xz";
     };
   };
@@ -15,7 +15,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/breeze-5.20.4.tar.xz";
-      sha256 = "b61b3f9961c196bbcfb33519bbec06d19e6267182f7215e21071a5619681b30f";
+      sha256 = "03xkh6b639bi23i1awig31kn57ni0vnbn69mng7vp5n1c6cky6xn";
       name = "breeze-5.20.4.tar.xz";
     };
   };
@@ -23,7 +23,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/breeze-grub-5.20.4.tar.xz";
-      sha256 = "8692b6800e89b97973b50d6915f9ca028cdcb0354c34b54719af54441e3f3feb";
+      sha256 = "1srz7wg48m5g353vad2c6nqdr302rbwias8dnmrpkfc91s0bd4l6";
       name = "breeze-grub-5.20.4.tar.xz";
     };
   };
@@ -31,7 +31,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/breeze-gtk-5.20.4.tar.xz";
-      sha256 = "8905b3a0ff40a48ed2f00f69b7e30c4658deb9fbd1afc61700a28d078693b61d";
+      sha256 = "07dnjf30g3d200bwdbyizfwxwn261kivfs8gy398x920zyhb61c9";
       name = "breeze-gtk-5.20.4.tar.xz";
     };
   };
@@ -39,7 +39,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/breeze-plymouth-5.20.4.tar.xz";
-      sha256 = "879d4bd8d0c42a5c1f51497a4ee4ebb3e69f7904170bafa392b95e1c0ce05ada";
+      sha256 = "1njsw061qpmrjaisy2qp0iwrzrmkxgj4wyj9a4gmqan4s3c4p7c7";
       name = "breeze-plymouth-5.20.4.tar.xz";
     };
   };
@@ -47,7 +47,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/discover-5.20.4.tar.xz";
-      sha256 = "3669648fa39e14a8da059373c9a01caacfd5b126d61daed65d5d7aae7ab30012";
+      sha256 = "04h0ndxawyjxbpbaw7fn4sqxbkxa3jhcjwwk0pdah54ylf7n8s9n";
       name = "discover-5.20.4.tar.xz";
     };
   };
@@ -55,7 +55,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/drkonqi-5.20.4.tar.xz";
-      sha256 = "55d4a166ee74c4a935c69cec64ecd8eb3fdd79aae8dcd996f6432a873be3fac8";
+      sha256 = "1j7swcxqfaj3ysbdkp78m9wxsgzbv3n69v4wqqsski3lxrka3m2m";
       name = "drkonqi-5.20.4.tar.xz";
     };
   };
@@ -63,7 +63,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/kactivitymanagerd-5.20.4.tar.xz";
-      sha256 = "210215dd9a49fda98febb60f73f4cc95eda3eb9ec96c0db2f2881f6be13afb34";
+      sha256 = "0d7v7bhnn7w8yar0sv69kvms7vcmrks763xnxf7skza9kbfia0i1";
       name = "kactivitymanagerd-5.20.4.tar.xz";
     };
   };
@@ -71,7 +71,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/kde-cli-tools-5.20.4.tar.xz";
-      sha256 = "55f35158715bafdd51e448a2760327ed4f91c54fcd3da807dec2736d077b16a3";
+      sha256 = "18qngc3nswy2vq3shgfd9z2r2kzd4w1pd8j8wi8xvbsvf5c53wsm";
       name = "kde-cli-tools-5.20.4.tar.xz";
     };
   };
@@ -79,7 +79,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/kdecoration-5.20.4.tar.xz";
-      sha256 = "8d1224a50a2e8c0ec24faab4453432eb8083b35a63e479523de95dce644226e8";
+      sha256 = "1s1689jcwpg97m97kr33barq707b68s4bd5a9z10x31f1ajj84ld";
       name = "kdecoration-5.20.4.tar.xz";
     };
   };
@@ -87,7 +87,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/kde-gtk-config-5.20.4.tar.xz";
-      sha256 = "db3510cb08788c915be5e034106145597de5a412236b60c57b8db4b64dbbd7b1";
+      sha256 = "1cfppd6vdd4dgg2n0sr32ajfazar8mhi0d70wmdr333q135i0dfv";
       name = "kde-gtk-config-5.20.4.tar.xz";
     };
   };
@@ -95,7 +95,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/kdeplasma-addons-5.20.4.tar.xz";
-      sha256 = "44768c7fb00386bc4f005c773bca59d8acc354f8a3f43efa6565cefc74d490d7";
+      sha256 = "1mwhsisgrkk5cpx3xx53z1ac7b6qb753nxsw017vr1h3n1zqqxj4";
       name = "kdeplasma-addons-5.20.4.tar.xz";
     };
   };
@@ -103,7 +103,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/kgamma5-5.20.4.tar.xz";
-      sha256 = "59b1247dfc3c45247cff62e3706b52c9a1be2cf9cfe6e92c9c7299fc5cb51b41";
+      sha256 = "0h8vnmfgr6bjkhnfkrngz4nbx8f9a9mp1qv2zxy28i9wziyj9car";
       name = "kgamma5-5.20.4.tar.xz";
     };
   };
@@ -111,7 +111,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/khotkeys-5.20.4.tar.xz";
-      sha256 = "13c7e5a38f095056c6411b8dc91fc0640256c0a6f0a5166ba716e2454388d648";
+      sha256 = "0j6ni11lbqhnlxmid9ghlv05c0k4q0gwk38v8735cl09iyiybiqk";
       name = "khotkeys-5.20.4.tar.xz";
     };
   };
@@ -119,7 +119,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/kinfocenter-5.20.4.tar.xz";
-      sha256 = "09af2cafde33d0c8a824451ca532a443b6f571e20037fe6b31245c9984e9a6b3";
+      sha256 = "1cx6x629jp1465mzwdq0w9qzbdj3lhraa7254jlcil1kvspjrbq9";
       name = "kinfocenter-5.20.4.tar.xz";
     };
   };
@@ -127,7 +127,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/kmenuedit-5.20.4.tar.xz";
-      sha256 = "32c2d2eb979e43e4cc0892aa9460eb8ebaf603b77385b9f058a48ca4347dde4b";
+      sha256 = "0jyyglsa9354b3qbk1bknw1zdflfxdh99alj136f8hwyjzmx5hij";
       name = "kmenuedit-5.20.4.tar.xz";
     };
   };
@@ -135,7 +135,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/kscreen-5.20.4.tar.xz";
-      sha256 = "4063fae5cb40a22a98fd0cc217e9b0ea4aef6518203c4bbe2664d5d01dfb9d9c";
+      sha256 = "174xzcfx1mb44sz4ng1031jyyjpan3lighhcznc2m8j0rgjzlqs0";
       name = "kscreen-5.20.4.tar.xz";
     };
   };
@@ -143,7 +143,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/kscreenlocker-5.20.4.tar.xz";
-      sha256 = "d80d4625a0a48a7a63c5ff8255e8639eb2fb57ebc436c46979949b39fc530126";
+      sha256 = "09h1agy3k6wlg5lw8dn4xdbzpclycgl5b0pzqmipm2m4l0jlc3fq";
       name = "kscreenlocker-5.20.4.tar.xz";
     };
   };
@@ -151,7 +151,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/ksshaskpass-5.20.4.tar.xz";
-      sha256 = "a391ba0490ca41a33207adb6aff2233165d4aeed119fd056489d6eccfc81f218";
+      sha256 = "067jh7ycqvlx91bd17qixnpd8r9i4grazdmd0wra6hfaj02bm4d3";
       name = "ksshaskpass-5.20.4.tar.xz";
     };
   };
@@ -159,7 +159,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/ksysguard-5.20.4.tar.xz";
-      sha256 = "a5f247b24ce75a28f301446fbeb25abf968e77e0c32cd4be9b574a21d3bbfaf4";
+      sha256 = "1x7spg9j2jjpkfzd8b63w1vqx5mzbarbwvs407rjhnp79jr4gwm5";
       name = "ksysguard-5.20.4.tar.xz";
     };
   };
@@ -167,7 +167,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/kwallet-pam-5.20.4.tar.xz";
-      sha256 = "0749056e9acbbc194b20be5b0921383013ed6c268c22cf905aeeda32514d3ac9";
+      sha256 = "1j9s9m8k5npfba8cy8lc4rnfs4rh70hhjnxy415ikg6bk9p0aj87";
       name = "kwallet-pam-5.20.4.tar.xz";
     };
   };
@@ -175,7 +175,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/kwayland-integration-5.20.4.tar.xz";
-      sha256 = "2dd985dd8d21cdc7743b9f297d0d582f960339b4714953564f2f047d28cee53d";
+      sha256 = "0gg5rql7s11g9xb56jbinhwh75igb06psacz7dscgk91ipfqbn9d";
       name = "kwayland-integration-5.20.4.tar.xz";
     };
   };
@@ -183,7 +183,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/kwayland-server-5.20.4.tar.xz";
-      sha256 = "3edc7b73baa6fa8b0bec51272e8786bab41998b0f675262d5086fdf6c1e9bb44";
+      sha256 = "0i5vx70zdzc6a0njcxgnn2c1kd5shs3jw9sixh5qpym6p9rppp1y";
       name = "kwayland-server-5.20.4.tar.xz";
     };
   };
@@ -191,7 +191,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/kwin-5.20.4.tar.xz";
-      sha256 = "c59861e9d456974bffaff2cb371cd8d31bdb789f89a60af632089c556111662a";
+      sha256 = "0ak625hmb7086bv0m9l9kxwdn6ykv0f3gjzjmzzlp5snskln3665";
       name = "kwin-5.20.4.tar.xz";
     };
   };
@@ -199,7 +199,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/kwrited-5.20.4.tar.xz";
-      sha256 = "f02b900538246f4df2707585052b732552d2ea115a16f8fbda618fa02e5a1bb2";
+      sha256 = "1chvb8pa13v1vbxzh5js27md4li5fcmhb1bmf3r4svr4702r0azh";
       name = "kwrited-5.20.4.tar.xz";
     };
   };
@@ -207,7 +207,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/libkscreen-5.20.4.tar.xz";
-      sha256 = "ce1bd03a25b101793fa1472ac3fc696079e607a6f45330ea724845bda288d28d";
+      sha256 = "13fji2ibsia8fbm30lzllq3ycyb0d7yc6aj7l4zpj0di4lxd06yf";
       name = "libkscreen-5.20.4.tar.xz";
     };
   };
@@ -215,7 +215,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/libksysguard-5.20.4.tar.xz";
-      sha256 = "a89968476cb8a888550e1a5138ab8e86eeb49788187192cba71f79abd4aad422";
+      sha256 = "08nlmbaany8zlz5r4w8qi2bv9vl6ismkhl8s1raqia5qdi3ni6d8";
       name = "libksysguard-5.20.4.tar.xz";
     };
   };
@@ -223,7 +223,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/milou-5.20.4.tar.xz";
-      sha256 = "123ac9470a94f2eb6e4212979d2df4160fa15962b1fc18551bfcdfe5aa18a201";
+      sha256 = "00d232mfbpzw3daiiz5ic9cs23qnyhnrv5qj89pfpwll193wjfhj";
       name = "milou-5.20.4.tar.xz";
     };
   };
@@ -231,7 +231,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/oxygen-5.20.4.tar.xz";
-      sha256 = "e58cb6a2e1976a973e24d974556e6306a076ce1295f33a9a1bc56a8715857f67";
+      sha256 = "0rvzhlaqfsn53fd3mwwm2b77d806cdp5ax6r4hz9fslpw6ibd375";
       name = "oxygen-5.20.4.tar.xz";
     };
   };
@@ -239,7 +239,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/plasma-browser-integration-5.20.4.tar.xz";
-      sha256 = "55057e4f15a1e8b2d2f0489d32f95bb89f610ae99184b587ba90f7db0e8292b4";
+      sha256 = "1d4jh87dpxwhpa3vb14ix45637xqbgwk57a8y39b5s512m7pw1am";
       name = "plasma-browser-integration-5.20.4.tar.xz";
     };
   };
@@ -247,7 +247,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/plasma-desktop-5.20.4.tar.xz";
-      sha256 = "3864e80bb9b8da596188162b14cd9bb77e7a8abedfb0fa41c8c72d47139d1355";
+      sha256 = "0m8kkl9lfbf7r10zmc6zps57lzmpkg6i8aqni1hmknmqp45yhr1q";
       name = "plasma-desktop-5.20.4.tar.xz";
     };
   };
@@ -255,7 +255,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/plasma-disks-5.20.4.tar.xz";
-      sha256 = "f0110588b2603905962beedd596cfa6eb6371b7bac2186aa845d22237199d845";
+      sha256 = "0ifqk5qj68jxhjm8c8dcgcdkgdkfz9n5kpgf5fb0afb0na40a4gh";
       name = "plasma-disks-5.20.4.tar.xz";
     };
   };
@@ -263,7 +263,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/plasma-integration-5.20.4.tar.xz";
-      sha256 = "4dbaf6a05d69df02e73c88970be3d7a1efb62a3931edf06c9760cd3bb87e1299";
+      sha256 = "168jgsw3pkb0jxng1v9i74mbdvx1szihp5w87kkh5pv9bnhgdfjd";
       name = "plasma-integration-5.20.4.tar.xz";
     };
   };
@@ -271,7 +271,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/plasma-nano-5.20.4.tar.xz";
-      sha256 = "8e23e0ce53654daf4ab688edd6a7852b5d859bfd86b4e1795a60f570dda409bd";
+      sha256 = "1g89lkfp1xb0b9wy3d46zndqap9bhnkxdvc8nr5aykb5ag7f08wf";
       name = "plasma-nano-5.20.4.tar.xz";
     };
   };
@@ -279,7 +279,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/plasma-nm-5.20.4.tar.xz";
-      sha256 = "7b4d1026f2caa709a9ae284cd18342d1c573276f9b4c356ef47779dadb8b57cf";
+      sha256 = "1kspigdxlybpyip3ak4vdwkp7ifi8a1x2k18mslhk9yay8k10kbv";
       name = "plasma-nm-5.20.4.tar.xz";
     };
   };
@@ -287,7 +287,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/plasma-pa-5.20.4.tar.xz";
-      sha256 = "56fb4809966aa33290c46fed968f2c7186c415663f032c75b3279c57134674f3";
+      sha256 = "1wvl8q9mg717ndsjq0rzcqaw91ki5j7rdvbgqj8358vajq4liysn";
       name = "plasma-pa-5.20.4.tar.xz";
     };
   };
@@ -295,7 +295,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/plasma-phone-components-5.20.4.tar.xz";
-      sha256 = "80053324bfb6431946df67e712638f797c2bcd9cb78766629a0372de7f6f727e";
+      sha256 = "0zkjdxzxwwh3k9i6d1xpkk6jnz3rixii5rv7vx31jhxnpwj361c0";
       name = "plasma-phone-components-5.20.4.tar.xz";
     };
   };
@@ -303,7 +303,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/plasma-sdk-5.20.4.tar.xz";
-      sha256 = "49d29c1c95832c585ea3c0b26f8fb46f5fa0fac726f9f7e9cbf0ab83415a00ea";
+      sha256 = "1sh0b90q7azhrglzgy96qzxa0pvgnj7nzcn0ldg5hb43jlf9rlj9";
       name = "plasma-sdk-5.20.4.tar.xz";
     };
   };
@@ -311,7 +311,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/plasma-tests-5.20.4.tar.xz";
-      sha256 = "35234da922aad986db73ca4d2ca1c0440dbff24e200b98584246b060cc7a2735";
+      sha256 = "0d97gb661c2689c9h2r09vrby3a4q2hjqkfafgdqdnda4alls8rm";
       name = "plasma-tests-5.20.4.tar.xz";
     };
   };
@@ -319,7 +319,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/plasma-thunderbolt-5.20.4.tar.xz";
-      sha256 = "7c37c66815242b5d1e208df3b4dbf4fe0d8542ac9aa352d06c548fc172348429";
+      sha256 = "0ac46irc33sldk8558wsmi18a3gyykdv9wwd40g5sar42mlccdvw";
       name = "plasma-thunderbolt-5.20.4.tar.xz";
     };
   };
@@ -327,7 +327,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/plasma-vault-5.20.4.tar.xz";
-      sha256 = "525226a143e6bb173e8106ed2f2313a529ed380a0a1488b096a60af6d08d881c";
+      sha256 = "0748ip8gc2m6jsq8h50a18wfsad52cijzv86h4z1gfz68fhjcljj";
       name = "plasma-vault-5.20.4.tar.xz";
     };
   };
@@ -335,7 +335,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/plasma-workspace-5.20.4.tar.xz";
-      sha256 = "12bfe6c3f62e4d1d2f7bc02ccb2e2ed5aee2ffe21c310987e42a2205374c30c9";
+      sha256 = "1j9h9hvha8iawj3hjc8wwbzy5bnm5qpcnb60gcpisk9fyv1ydgqj";
       name = "plasma-workspace-5.20.4.tar.xz";
     };
   };
@@ -343,7 +343,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/plasma-workspace-wallpapers-5.20.4.tar.xz";
-      sha256 = "4740d67e85910ed398c048916963f31c6632698d6a4494bc09cc1b0cd14e2808";
+      sha256 = "02189v8hq6yc16y98i3aimlk4rhwydink4a8q2cd63lihmzdch27";
       name = "plasma-workspace-wallpapers-5.20.4.tar.xz";
     };
   };
@@ -351,7 +351,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/plymouth-kcm-5.20.4.tar.xz";
-      sha256 = "0cde268064c92b89c5b2a5f8c033983d372406656d446f52b77611effd67ad77";
+      sha256 = "0xxdczyyy4bnnx96yi3dcl328drxk0rw1y55nb2qjay9cj02dphc";
       name = "plymouth-kcm-5.20.4.tar.xz";
     };
   };
@@ -359,7 +359,7 @@
     version = "1-5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/polkit-kde-agent-1-5.20.4.tar.xz";
-      sha256 = "f01a7b3443553810b0c9e6f25d2ca51eeac7c5e9fd624505852e77183e294b61";
+      sha256 = "0qab54z1hxrfhl2laqpxx72wgshylln5vwp6r6q10f2m8cs7n6ph";
       name = "polkit-kde-agent-1-5.20.4.tar.xz";
     };
   };
@@ -367,7 +367,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/powerdevil-5.20.4.tar.xz";
-      sha256 = "864128ea9178701bc322f728402cf9277b3c6feaa15fe425aa2adf92464bd28d";
+      sha256 = "13fj9d395pram8jy8px1x9pkqyr7z4n40a7p4b1inw3qj7m2hhc6";
       name = "powerdevil-5.20.4.tar.xz";
     };
   };
@@ -375,7 +375,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/sddm-kcm-5.20.4.tar.xz";
-      sha256 = "c61e136c10b98a91e1bd48ca5bbdd2a15b197a38b83d7ad5ccd289200524935e";
+      sha256 = "0plk4h2j12fjrkaplgdq71x1jnx1saympjj8pphr32mr21n167n6";
       name = "sddm-kcm-5.20.4.tar.xz";
     };
   };
@@ -383,7 +383,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/systemsettings-5.20.4.tar.xz";
-      sha256 = "e87eedfb40a0255348cf2a775ca0ea15bbce37687eedd521f2200670315953b9";
+      sha256 = "1fakb4qp01i0y8hxbvbyd0vwxfqmxah5qxrarx4569d083xyszp8";
       name = "systemsettings-5.20.4.tar.xz";
     };
   };
@@ -391,7 +391,7 @@
     version = "5.20.4";
     src = fetchurl {
       url = "${mirror}/stable/plasma/5.20.4/xdg-desktop-portal-kde-5.20.4.tar.xz";
-      sha256 = "cb3d856f7caeae7bd02a3e9e43f12ee3d432aa399df9d40db0636199b7ed4df8";
+      sha256 = "1y2dxnvrjqb3n06x9ycx76m35m735vql77iy5b87pbmfgipqagfb";
       name = "xdg-desktop-portal-kde-5.20.4.tar.xz";
     };
   };
diff --git a/pkgs/development/libraries/kde-frameworks/fetch.sh b/pkgs/development/libraries/kde-frameworks/fetch.sh
index 81b26c4dce26..ea96c27da0e9 100644
--- a/pkgs/development/libraries/kde-frameworks/fetch.sh
+++ b/pkgs/development/libraries/kde-frameworks/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/frameworks/5.77/ )
+WGET_ARGS=( https://download.kde.org/stable/frameworks/5.77/ -A '*.tar.xz' )
diff --git a/pkgs/development/libraries/kde-frameworks/srcs.nix b/pkgs/development/libraries/kde-frameworks/srcs.nix
index c2a20a82f83e..37a527bda3e8 100644
--- a/pkgs/development/libraries/kde-frameworks/srcs.nix
+++ b/pkgs/development/libraries/kde-frameworks/srcs.nix
@@ -7,7 +7,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/attica-5.77.0.tar.xz";
-      sha256 = "035869dd6ee0f0c66972be31c06030f2bb676bb9b85824bf1c8c1540e6313ebd";
+      sha256 = "1g9y67k405cc3jzj8n5qp5mngfzj61hc0cdyf9lwdw70dvfnjn03";
       name = "attica-5.77.0.tar.xz";
     };
   };
@@ -15,7 +15,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/baloo-5.77.0.tar.xz";
-      sha256 = "00cca6a11b48d6e5cf915d56959ed9087fa9264a8bdc771fc5e5aa5a105bc9db";
+      sha256 = "1ny9bc85map5qlgpgp4b98kajzq8v6g9amjxj77ybmj83fhsdk00";
       name = "baloo-5.77.0.tar.xz";
     };
   };
@@ -23,7 +23,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/bluez-qt-5.77.0.tar.xz";
-      sha256 = "fb1d33265cb0beca0192b56b0592065ccdf5651b9d3c76b119f46cd523ec70e3";
+      sha256 = "1qvhxhixav7l36qpcg4x3djzbkaw0s90asxmj80wmgmhbhk367gv";
       name = "bluez-qt-5.77.0.tar.xz";
     };
   };
@@ -31,7 +31,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/breeze-icons-5.77.0.tar.xz";
-      sha256 = "96ad021edd6999e632991bff286f13601b898dc623388e52e82b68b5ac0a0f82";
+      sha256 = "10hg1anbas1bx198wf13qs6qj6v02dpjizqvk4rfd6b9vlg05bcn";
       name = "breeze-icons-5.77.0.tar.xz";
     };
   };
@@ -39,7 +39,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/extra-cmake-modules-5.77.0.tar.xz";
-      sha256 = "42f071f628b192122894026de20097cb0b3de411cb41c6935b48eb86ce992a65";
+      sha256 = "0r9ak778dss8bf9wchfb27j3s2ybjw0f4v82jhl154mi53v73w22";
       name = "extra-cmake-modules-5.77.0.tar.xz";
     };
   };
@@ -47,7 +47,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/frameworkintegration-5.77.0.tar.xz";
-      sha256 = "0637592b489ee1187ffa7af2fa8aff4dac184189abb797ee90fecdb5ff5e0ec5";
+      sha256 = "1i8fbvzvbkgyj3p9gdxbi50iib2dzy5gmwksz9ziiqcy90mmjdq6";
       name = "frameworkintegration-5.77.0.tar.xz";
     };
   };
@@ -55,7 +55,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kactivities-5.77.0.tar.xz";
-      sha256 = "971179beb7b214edb9954cfe38b35a62331a7dad5cacd61b41401778c095dca2";
+      sha256 = "18nwjp07h5s084dxdb2wmmyilcv2barkizjcjnwys55jnyz7j4cp";
       name = "kactivities-5.77.0.tar.xz";
     };
   };
@@ -63,7 +63,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kactivities-stats-5.77.0.tar.xz";
-      sha256 = "42c98f90d70efbb4422eea35ccc2a41e5ebc585b5b51e3f5c7d6ae82af8d6925";
+      sha256 = "09b9inpq5bnnqzsy6lavbdcbqphylk1cqdga5r1b9yqfsy88zja2";
       name = "kactivities-stats-5.77.0.tar.xz";
     };
   };
@@ -71,7 +71,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kapidox-5.77.0.tar.xz";
-      sha256 = "ca75b2c66a90b9f1a8cbec40db9099cedbaf70db1b5f46947b79acc14375642e";
+      sha256 = "0bk4fm1w3b3rgfa4cpqvvdqaznyfk68dnh7crflg3fchdb3b4xfa";
       name = "kapidox-5.77.0.tar.xz";
     };
   };
@@ -79,7 +79,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/karchive-5.77.0.tar.xz";
-      sha256 = "2239af811b9205d9f4486791f4b25ff5ea299b3873021a646e1c8b9d44c2be36";
+      sha256 = "0dmyq929v2qwdrj1l0kk72djkspmbyrg94b793sdj1cj3f0syf92";
       name = "karchive-5.77.0.tar.xz";
     };
   };
@@ -87,7 +87,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kauth-5.77.0.tar.xz";
-      sha256 = "b5a54ec41b1be0a72d710c43b8e00a7e3ac5e982c73da8ae48edf16cbc7c8c1e";
+      sha256 = "07lcgjy6rwgd92pahgf7hblwafky1bhbhhqcf4nsgq0v3g24x9dm";
       name = "kauth-5.77.0.tar.xz";
     };
   };
@@ -95,7 +95,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kbookmarks-5.77.0.tar.xz";
-      sha256 = "20d1afd298227f4d45685a17816d7a41ef97e97a99ef816a7939226f92327923";
+      sha256 = "08vr6a96y8irg5m83vwrgblrgvs1g9nq25ssd12lszr2k39azl90";
       name = "kbookmarks-5.77.0.tar.xz";
     };
   };
@@ -103,7 +103,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kcalendarcore-5.77.0.tar.xz";
-      sha256 = "6d529aab66431daa84d506619a31287b1c628b1bdff919db4e010214675730c7";
+      sha256 = "1irhaxki80h19vdikyfz3f5n473v50qrlq86sn2al7a3csmrllkd";
       name = "kcalendarcore-5.77.0.tar.xz";
     };
   };
@@ -111,7 +111,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kcmutils-5.77.0.tar.xz";
-      sha256 = "85bc905e156a56042572403dfcf53a653bdee3c87c9c367042048f4761f1e684";
+      sha256 = "1176y5hlg3q489q3d73wr3ixwfv57bszqga0f8jh8mka2mg91g45";
       name = "kcmutils-5.77.0.tar.xz";
     };
   };
@@ -119,7 +119,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kcodecs-5.77.0.tar.xz";
-      sha256 = "c1b34aac21f6ab21e91e0e11f620949574678146f4407c853516c0f456e81fc4";
+      sha256 = "1i0zx1bg9h0n6n2pqh7l8s0nfx4mjhhgc48f3vlj3azn46n4mcy1";
       name = "kcodecs-5.77.0.tar.xz";
     };
   };
@@ -127,7 +127,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kcompletion-5.77.0.tar.xz";
-      sha256 = "2ed7c90a575de468fd025688e7aa566b30003f4e43b1d7ed0c5dacafa0abf3d4";
+      sha256 = "1m7kmfhazb2x1knxgca39qzh0c3basmfg22n0bynir2xaw5ckmrf";
       name = "kcompletion-5.77.0.tar.xz";
     };
   };
@@ -135,7 +135,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kconfig-5.77.0.tar.xz";
-      sha256 = "30e81a7d00cc862e9d07d0e6d0fa55b561641850b7aaffcf51d4b390f1eff981";
+      sha256 = "10grxzqr1cyla77zzampa0c68qdmapxd1rnh0yfjx1nc01yims1h";
       name = "kconfig-5.77.0.tar.xz";
     };
   };
@@ -143,7 +143,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kconfigwidgets-5.77.0.tar.xz";
-      sha256 = "5f4a6897ef58992d38e820e8b0112069aec2ef0e7b943eb14265482c4fb22cd1";
+      sha256 = "1l9cn97jqj358aqkx53v1vpw5bk9408v1s10x0w2v6aqxybnhjjz";
       name = "kconfigwidgets-5.77.0.tar.xz";
     };
   };
@@ -151,7 +151,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kcontacts-5.77.0.tar.xz";
-      sha256 = "15200917e7c07fed424de0616ba6e6a31355286e0d3022409f1bb448cd62aaeb";
+      sha256 = "1sxacb6lid0vkx024c0ddql5a4x3wsk6nqg09m1fszy0wwbhj80m";
       name = "kcontacts-5.77.0.tar.xz";
     };
   };
@@ -159,7 +159,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kcoreaddons-5.77.0.tar.xz";
-      sha256 = "238e4cc422a62a2c3cb12915dbb52ad1a04be2ed13f59bfe3d1959266f08471d";
+      sha256 = "07a711pjcn8r7pz9px8kxpi4p86i5asxn599n4y2qam64b24r3i3";
       name = "kcoreaddons-5.77.0.tar.xz";
     };
   };
@@ -167,7 +167,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kcrash-5.77.0.tar.xz";
-      sha256 = "bda5567aca769590fbdd96d82d64ef6200350e3c88029d26c7a3603ce880a84e";
+      sha256 = "0km8h3l3qq53qwk9s0l87h73a032xxj2vn4nvpxr15bnr9x5d9dx";
       name = "kcrash-5.77.0.tar.xz";
     };
   };
@@ -175,7 +175,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kdav-5.77.0.tar.xz";
-      sha256 = "8ec9230d4d6ce15ed4f146e4b22846185c0d3046ada8cf98bbdae9b913dd0da3";
+      sha256 = "18qdvl9vksfspfccza5d8qq0sp0q8qlb5r26y7a5xqbc9l6j7jcf";
       name = "kdav-5.77.0.tar.xz";
     };
   };
@@ -183,7 +183,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kdbusaddons-5.77.0.tar.xz";
-      sha256 = "f9c11ebd460ecc198d65b1c3e00dfd4121b6b2ac63dadb14189fee1f605d78bc";
+      sha256 = "1g3qbmh1zvlz30adpnk3mjrbc8a1zl6y1hxicn6ikk0f8syixhgr";
       name = "kdbusaddons-5.77.0.tar.xz";
     };
   };
@@ -191,7 +191,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kdeclarative-5.77.0.tar.xz";
-      sha256 = "2eaf59a4f73e7578c7b381078ca5ae920a3e8763433932277650707432104cb2";
+      sha256 = "1cjc20r78w2hfqkk4fa3cf3kw2ljmsjqq1w1ng3phx9yyyj5kbrf";
       name = "kdeclarative-5.77.0.tar.xz";
     };
   };
@@ -199,7 +199,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kded-5.77.0.tar.xz";
-      sha256 = "921308b8690ceffcb56abf9503da6c32a824ef0540d15ff619c23ff250fb295e";
+      sha256 = "0pi9zd8g4gy237v5zla00ppj9a1jdkd075dzdaszrvqcd6w0h4wj";
       name = "kded-5.77.0.tar.xz";
     };
   };
@@ -207,7 +207,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/portingAids/kdelibs4support-5.77.0.tar.xz";
-      sha256 = "d62ebe8aaa63218b293bc77b68aa9e6394ca314d525f8b170692a9465a436f7c";
+      sha256 = "0z3g8dd4dacj0qbqnpsj9lqwm533ksm6hyy77clqn8b3ma5bwbnn";
       name = "kdelibs4support-5.77.0.tar.xz";
     };
   };
@@ -215,7 +215,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/portingAids/kdesignerplugin-5.77.0.tar.xz";
-      sha256 = "463fd7997e9177ca5f9b7a6533f8331960e51c6c8b7e88636e12267cd174b823";
+      sha256 = "08xqfk8pq9hjdriqhzlbdhffaq0r6gw36rbskdgwlxwigscxfgs6";
       name = "kdesignerplugin-5.77.0.tar.xz";
     };
   };
@@ -223,7 +223,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kdesu-5.77.0.tar.xz";
-      sha256 = "bca5d64ab4d3f446c8c42f091b1982a83e80d4b810e0c00b1ae135a9751c632f";
+      sha256 = "0bv33issjdg1385w1q0hp3a80gm8h8cin29gqk44dx6kni5dd9dw";
       name = "kdesu-5.77.0.tar.xz";
     };
   };
@@ -231,7 +231,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/portingAids/kdewebkit-5.77.0.tar.xz";
-      sha256 = "91d8cf476f09620424a8e6d4940c2ceaad5d1fbab7cd36b0b14a2451c52067ff";
+      sha256 = "1zv7432m292an6q3dkdpp8gmvbga5h699m76m0j08qh9dx3wzn4i";
       name = "kdewebkit-5.77.0.tar.xz";
     };
   };
@@ -239,7 +239,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kdnssd-5.77.0.tar.xz";
-      sha256 = "9a94cce0d9e5557f83bc76ba6055a77867786c87c6ce723c8a66b6f3a3ecfd56";
+      sha256 = "0mpxxjiz7dk6i8y75kn6hxn7hrvqlxan1fknpj1pymg5v7hcr54s";
       name = "kdnssd-5.77.0.tar.xz";
     };
   };
@@ -247,7 +247,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kdoctools-5.77.0.tar.xz";
-      sha256 = "a78c44534f85824ed8168670d2880d3735083129635109dfe54fc21f16fb6d44";
+      sha256 = "0i3dzcb1zhjgwpghjlb354qhhd9p1n4d4w462vc4x0l59x9l9357";
       name = "kdoctools-5.77.0.tar.xz";
     };
   };
@@ -255,7 +255,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kemoticons-5.77.0.tar.xz";
-      sha256 = "0c87364ca0b7b0d409d4083ef8d086f0e67d5bc30ee8f5c8df722bc12e68a8b4";
+      sha256 = "1d58d0pc2avjvz4gbs0fqddpvrphhv8ghgh8sh4x9c5pl163d1qc";
       name = "kemoticons-5.77.0.tar.xz";
     };
   };
@@ -263,7 +263,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kfilemetadata-5.77.0.tar.xz";
-      sha256 = "b011984183b45ac1f62cfae0bd59e3d91793e26b30998148dcfa9db110267491";
+      sha256 = "14bl4q8b37gsvi48369hdgi965yrwdcvvq7s5kvc2nmlhd0rh4dh";
       name = "kfilemetadata-5.77.0.tar.xz";
     };
   };
@@ -271,7 +271,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kglobalaccel-5.77.0.tar.xz";
-      sha256 = "8b47d95a5a28f64f10b2c9c0b0befde64cdb609bb3d88276ecedf7b3ddfc1457";
+      sha256 = "0mqlzkfv7xzdxiv85n5kkdhdnk76znzb1h69n884zxi8b9ddjiwb";
       name = "kglobalaccel-5.77.0.tar.xz";
     };
   };
@@ -279,7 +279,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kguiaddons-5.77.0.tar.xz";
-      sha256 = "df674a64142d494345daed77cb64ab5b27960ebeda94ae30287bf311acaef63c";
+      sha256 = "0g7nmsn13wvv50qax56spq79c9svmdjcnxzdv92l6j9d2ij4lryz";
       name = "kguiaddons-5.77.0.tar.xz";
     };
   };
@@ -287,7 +287,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kholidays-5.77.0.tar.xz";
-      sha256 = "076862b69b38d9f8bde71f2f3b083da113a38ea419143c20f5186a1065b70552";
+      sha256 = "0lh5nxji0shqylh3q50rlj7a64x17l43nbqzwyyzin9qkfv64s07";
       name = "kholidays-5.77.0.tar.xz";
     };
   };
@@ -295,7 +295,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/portingAids/khtml-5.77.0.tar.xz";
-      sha256 = "36d648c3e50fbc43ee0fcd565e67e531e8029d6f0346c09cb0cb3d693825576e";
+      sha256 = "0vjp4lw6jgfbn2fc0ih3dyfh5s1iwmkmwmnd1zp47g0gwp1limin";
       name = "khtml-5.77.0.tar.xz";
     };
   };
@@ -303,7 +303,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/ki18n-5.77.0.tar.xz";
-      sha256 = "b2e1b74dedc1a3af88f04c470922d1fafb892d5846ea91ad139d421070cff357";
+      sha256 = "0mzkrxq10hlx2fnr3sj6b0nqkyzss4i0jiscy24az8y1xm6vgqdj";
       name = "ki18n-5.77.0.tar.xz";
     };
   };
@@ -311,7 +311,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kiconthemes-5.77.0.tar.xz";
-      sha256 = "735834671bd32f26da075d25f4209faac04fcc6af2f4090f99d055a3a277dc79";
+      sha256 = "0yfwfyia6mfhk47hkx7jdb64zh5akwhg89ax0zd2cbyk3dkk8n3k";
       name = "kiconthemes-5.77.0.tar.xz";
     };
   };
@@ -319,7 +319,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kidletime-5.77.0.tar.xz";
-      sha256 = "84e482e6c3af7fbb534547a87f49084cae1b9a4b6a7f3f26478f2c517d1b937e";
+      sha256 = "0zlk3dym2b4g8wk3yzva9fd1pbjc114pza278m9vnzxgqgk85r44";
       name = "kidletime-5.77.0.tar.xz";
     };
   };
@@ -327,7 +327,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kimageformats-5.77.0.tar.xz";
-      sha256 = "04bb3d02a8d967869c102da04d0c8c9e651c8e54625eb5b126156fefcb1901b0";
+      sha256 = "1c01375yyvqm4sqvapk2aj71qrcyih64v81d22f8cryrm013vfq4";
       name = "kimageformats-5.77.0.tar.xz";
     };
   };
@@ -335,7 +335,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kinit-5.77.0.tar.xz";
-      sha256 = "58cbed51f7566b379726f46b18174f0dd9397bec77adc9face7263475110d56c";
+      sha256 = "0v6m218lfqvjrvxckbbpxixkkn8d9wbihszl4sbkfssnyx8yvjsq";
       name = "kinit-5.77.0.tar.xz";
     };
   };
@@ -343,7 +343,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kio-5.77.0.tar.xz";
-      sha256 = "237c85c9dbcfcd366290512005b0e8498c10f3b300524633bbc9319a8327a14f";
+      sha256 = "0kx14y1rlcf9pcrlclh0ngri1329x2q0a82ij1i3dkfgvg4qaz13";
       name = "kio-5.77.0.tar.xz";
     };
   };
@@ -351,7 +351,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kirigami2-5.77.0.tar.xz";
-      sha256 = "aa4941f63e903ffdb029621739595c67acf02f16a2bca3657693c1fd5e503d96";
+      sha256 = "15ixa1ggvhckfrjs7g522qpz1b37bickj5v256qgsgwh7vv42jda";
       name = "kirigami2-5.77.0.tar.xz";
     };
   };
@@ -359,7 +359,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kitemmodels-5.77.0.tar.xz";
-      sha256 = "decc3f607a0b2e9e6d585188eb6664a2cf06646db50d4d60dce83d96a0456534";
+      sha256 = "0d358nh9cgg8vih4s3dmdmj0dkx2cikfp22ib1nrwbhbg9h3zk6y";
       name = "kitemmodels-5.77.0.tar.xz";
     };
   };
@@ -367,7 +367,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kitemviews-5.77.0.tar.xz";
-      sha256 = "1013c09c47b87c51b21e6cfe5a6ed112ba43ab9b18b8d41fe7ffe2214faf1b23";
+      sha256 = "08qvmx7j3qpzwwgx9f0qkfml7fhjs5p5mzkc3sr52z5q8yfc04qh";
       name = "kitemviews-5.77.0.tar.xz";
     };
   };
@@ -375,7 +375,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kjobwidgets-5.77.0.tar.xz";
-      sha256 = "113fbf6c9e87e8eef727c3578a02845f99256e8ceca2d24640118ceafc7fed2e";
+      sha256 = "0bpdgzyfm30i813d58pciip2b6azhh18lmy34zvyxs47krnbygqi";
       name = "kjobwidgets-5.77.0.tar.xz";
     };
   };
@@ -383,7 +383,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/portingAids/kjs-5.77.0.tar.xz";
-      sha256 = "e8a776f1dae92bfe3c0cf0b60f1556b78ad20eb12f9ef149f1a484e7d29aafca";
+      sha256 = "1jmgkb9fg154y54z37ign47d52mpaqahzdph1hygwaz9vbqpd9z8";
       name = "kjs-5.77.0.tar.xz";
     };
   };
@@ -391,7 +391,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/portingAids/kjsembed-5.77.0.tar.xz";
-      sha256 = "fc7efebc3d7b40066e215ca61cc8e15e0d1e389706277c5f6b972b96020cf229";
+      sha256 = "0agj1h19cawpddgpq9q6jww1w3ayw741r9jw45p0ch3v7nygwzpw";
       name = "kjsembed-5.77.0.tar.xz";
     };
   };
@@ -399,7 +399,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/portingAids/kmediaplayer-5.77.0.tar.xz";
-      sha256 = "cd2c6a33aac3a8fd65e597d7287147f5e1a60cbb8318764a3776ca29b3314bbc";
+      sha256 = "1g2b66rjkjkn6x57c643pc6adqgm8xqjimwpwmjzva63m8rnlb6d";
       name = "kmediaplayer-5.77.0.tar.xz";
     };
   };
@@ -407,7 +407,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/knewstuff-5.77.0.tar.xz";
-      sha256 = "d031fe85c8870d1fd99d7a0252f06169d078be803bd6a70338403b624c7b70bc";
+      sha256 = "1g3hgd664fs0701sgmivh2z7il39c7q540kskpciy3c7r22zwcfh";
       name = "knewstuff-5.77.0.tar.xz";
     };
   };
@@ -415,7 +415,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/knotifications-5.77.0.tar.xz";
-      sha256 = "f288fe163a9297011af9f2d147e6516f07c1ed68ff0546cc0cf65e858bb40265";
+      sha256 = "0r82nj5qappn1k64c1gzd3nw21vga7k4glgjz4d035wj78bgx27j";
       name = "knotifications-5.77.0.tar.xz";
     };
   };
@@ -423,7 +423,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/knotifyconfig-5.77.0.tar.xz";
-      sha256 = "29ba27263e4b33990685cced7bb2d8288cd3370adda1e1df7335e1cd9d1d5d99";
+      sha256 = "16ax3nfwvq9mfggy38fx18vx7318v2r7pvfchl39jcsb7qk2gfi9";
       name = "knotifyconfig-5.77.0.tar.xz";
     };
   };
@@ -431,7 +431,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kpackage-5.77.0.tar.xz";
-      sha256 = "e91f8dd81f4d2f5730ec444eb8acbe7e1891fa31df2fe01886ae0012d9ec2bd3";
+      sha256 = "1lrbxkci405fhqcf0byz67x9263ypsnbhkj4xhq5fbsd3zc8s7z9";
       name = "kpackage-5.77.0.tar.xz";
     };
   };
@@ -439,7 +439,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kparts-5.77.0.tar.xz";
-      sha256 = "3afdf8472d0e1aa991f4395d08bcc6836512c1da0fef9634087bca695df4e77d";
+      sha256 = "0zg7yifnkjkv10s9dvqgvb0i4rc3qsy0hp9ryj8sj6hf5m3ziz9s";
       name = "kparts-5.77.0.tar.xz";
     };
   };
@@ -447,7 +447,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kpeople-5.77.0.tar.xz";
-      sha256 = "c7f40eea87062d585fe70504e5e83d81df3fd71f63ea8bf3b04dd35419348f26";
+      sha256 = "09lg6hcm9lsdn3rqpsk33zbkzpw17plfa105wxgmhb86hzm0xx67";
       name = "kpeople-5.77.0.tar.xz";
     };
   };
@@ -455,7 +455,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kplotting-5.77.0.tar.xz";
-      sha256 = "32226573989c105d84a324174d31a1ed4c7cbf57a75341873cd8fe5692d7a2e8";
+      sha256 = "1s52sy95dznq7j3l2lx7ayzpqk7dl4qls5r4lf25s44wk1rna8ij";
       name = "kplotting-5.77.0.tar.xz";
     };
   };
@@ -463,7 +463,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kpty-5.77.0.tar.xz";
-      sha256 = "904bf61cda153f092fc5e2d089a00d73152c2dca6f7a0035f3978d9a7322f1e1";
+      sha256 = "1qgi49rrm3cpycsh0ykgr8njq5bk1nh8kl72qlphjgqmv8fgcjwh";
       name = "kpty-5.77.0.tar.xz";
     };
   };
@@ -471,7 +471,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kquickcharts-5.77.0.tar.xz";
-      sha256 = "267b7d53a49f9e15d2d3e144f1d352ccc5eacb00286539294e0e8537206fd59b";
+      sha256 = "16ymdwh3g18f9qlkjr98035ymifcab9z2i71sg91b7lzli9psyr6";
       name = "kquickcharts-5.77.0.tar.xz";
     };
   };
@@ -479,7 +479,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/portingAids/kross-5.77.0.tar.xz";
-      sha256 = "7e48494f1383f91b2bf448692db2f3bafc123275daaf4a5b37d7dfd141380d31";
+      sha256 = "0c8d710x3pyp6xdlmbysflr15z5syfr2ssa8yhmipyc32d7ljj3y";
       name = "kross-5.77.0.tar.xz";
     };
   };
@@ -487,7 +487,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/krunner-5.77.0.tar.xz";
-      sha256 = "5381bf1d4eb68eb448d2e5b92e4e86edb2727acdea44c31ffc499862417ed5b4";
+      sha256 = "1d6mgr0n5629zhgw6i7armx75cpdhr72xfg5s94b93mn9qfvz0ak";
       name = "krunner-5.77.0.tar.xz";
     };
   };
@@ -495,7 +495,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kservice-5.77.0.tar.xz";
-      sha256 = "942f50329be3a6dc727fe7c01dc8e61aede65c4050798388e6bedb60c21ab8aa";
+      sha256 = "1amq3b161nxyws486yah81ffdv8swv41vh77gxrdr9p3kcr50bwl";
       name = "kservice-5.77.0.tar.xz";
     };
   };
@@ -503,7 +503,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/ktexteditor-5.77.0.tar.xz";
-      sha256 = "ccc5ea0c2bcbef3babbef727fc604361b1f7ddcf68829353846f315576e84033";
+      sha256 = "0cs0x1v5acbghi9r70k8rzfzgcb18dhgq9zppsmkpvyb5c6fmifc";
       name = "ktexteditor-5.77.0.tar.xz";
     };
   };
@@ -511,7 +511,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/ktextwidgets-5.77.0.tar.xz";
-      sha256 = "8371accab994192f1505b3bb4805badd751fabd4e8a8ca66cadbc039a253f0f2";
+      sha256 = "1wphafi3kh6vr9kcma78sjmiyxfxp82lifxk0lajy6clp75aqwc3";
       name = "ktextwidgets-5.77.0.tar.xz";
     };
   };
@@ -519,7 +519,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kunitconversion-5.77.0.tar.xz";
-      sha256 = "0c2e206a3ee7c13944cf4d293f71a27944df8bd9d7acf14ca7ff946e225ed2d5";
+      sha256 = "1mfjbqi6x57zlx6g3b6pv65xyi3rl9qkyaadrx23khg77rm20bhc";
       name = "kunitconversion-5.77.0.tar.xz";
     };
   };
@@ -527,7 +527,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kwallet-5.77.0.tar.xz";
-      sha256 = "e33272fedd9d8b1c008e35e2bae3963355e4f8b5ddfab8d6d06c63ddbddad8a0";
+      sha256 = "186qvayxsqvcs3bbiynxnpwf8m9kjvivmqimiq01r2wxvpz74cp3";
       name = "kwallet-5.77.0.tar.xz";
     };
   };
@@ -535,7 +535,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kwayland-5.77.0.tar.xz";
-      sha256 = "a88f2e98c74ed5c3d4c9c54b6321d79deaa72c339bfad96ad74e5442029d7b0a";
+      sha256 = "02kvkl144m2fsxmdkylv6cnagslxswhn6jy5r7ac7mafqyc2x3x8";
       name = "kwayland-5.77.0.tar.xz";
     };
   };
@@ -543,7 +543,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kwidgetsaddons-5.77.0.tar.xz";
-      sha256 = "c72094fdad6740280513ff27477003839f20555071817337d3bf5c95761d7ae4";
+      sha256 = "1r3s3mv9ap5zscvp70bia1aj17w30dq4f9zz2c2jhh37mpyr8867";
       name = "kwidgetsaddons-5.77.0.tar.xz";
     };
   };
@@ -551,7 +551,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kwindowsystem-5.77.0.tar.xz";
-      sha256 = "064d31310a8568fb1900c19b955176e245d96f0b42061c15c20bc2e2a7ab4f82";
+      sha256 = "10jgmfky5hhbq8aiq1j21dpxjig2fr8rb6y100czns4518qk2k86";
       name = "kwindowsystem-5.77.0.tar.xz";
     };
   };
@@ -559,7 +559,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/kxmlgui-5.77.0.tar.xz";
-      sha256 = "ae6df2146464ea403d33e8b0e4b69579428bf76c1e13f5fffb8634a65da930f1";
+      sha256 = "1w9hm5fscd46zgzza4qydkvqnhkrjnvf9c786cyl1sk4chag4vdf";
       name = "kxmlgui-5.77.0.tar.xz";
     };
   };
@@ -567,7 +567,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/portingAids/kxmlrpcclient-5.77.0.tar.xz";
-      sha256 = "c90d1add0252915f1c94c4f22360f73b779a8c5c30e04a8155f103317e841f89";
+      sha256 = "128zhiz320zian0lmq1hbj69lxrvyxh27wn4jhf5z4aj0bfil3f9";
       name = "kxmlrpcclient-5.77.0.tar.xz";
     };
   };
@@ -575,7 +575,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/modemmanager-qt-5.77.0.tar.xz";
-      sha256 = "259d860b5f914802e26cd0354afc3da32fa0a631735b463a4445e70777b40ca7";
+      sha256 = "19qcnivhgrs58hx4cnvk66ka0bx37py4ldfhdki04j4ibw5qd795";
       name = "modemmanager-qt-5.77.0.tar.xz";
     };
   };
@@ -583,7 +583,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/networkmanager-qt-5.77.0.tar.xz";
-      sha256 = "9f8e4937565e4bc9e29aa316aef5e1a4efcc53860c313f12eb24dab54194d3dd";
+      sha256 = "1pfkji0vbni4xc93yc8chr9wrvx4w7ssw5m3kbicjjsyaqvlk3lz";
       name = "networkmanager-qt-5.77.0.tar.xz";
     };
   };
@@ -591,7 +591,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/oxygen-icons5-5.77.0.tar.xz";
-      sha256 = "3caf812346adc7c5b91769fc77a6b4e91ccf764c755b84146a88f2fc46be538e";
+      sha256 = "13jkpr3grwl8d8a88nvm9ivcy779njk7gz392ywwbixd8qiq3brw";
       name = "oxygen-icons5-5.77.0.tar.xz";
     };
   };
@@ -599,7 +599,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/plasma-framework-5.77.0.tar.xz";
-      sha256 = "11678e5274d10a4ca3730a2441c8b555eb527d2a66606bd35fa1f15f667ae985";
+      sha256 = "11g9g9k5zwd1bz9nnq3659ym5ssmnp44290affilq2nifi98wrqi";
       name = "plasma-framework-5.77.0.tar.xz";
     };
   };
@@ -607,7 +607,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/prison-5.77.0.tar.xz";
-      sha256 = "d2dd8566de361ff469ba0f03eb3a21ac9ffae13781f866d34e5ce7e44ef19c65";
+      sha256 = "0rcwy57f9rsw9v9ndy416zhzm7xc44xfn0qgp9lz87rnvrk8bpfj";
       name = "prison-5.77.0.tar.xz";
     };
   };
@@ -615,7 +615,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/purpose-5.77.0.tar.xz";
-      sha256 = "bc48dbaa200336dafb5519ff63adf01c6bd22737a8c8423103e9c2d305f0f674";
+      sha256 = "0x7ny02x7hp90cql5j586wkx4sqwy2nn7zqrapxxldh342mdnj5w";
       name = "purpose-5.77.0.tar.xz";
     };
   };
@@ -623,7 +623,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/qqc2-desktop-style-5.77.0.tar.xz";
-      sha256 = "bb9736691e19ec72138035f46cb7e1d760b07ee9f8946c421c3b611c3ffe028d";
+      sha256 = "1382zqziqq9v3i16r57qx5zb0q6pw6vnrx1mh09p5v0r3rlkd5xv";
       name = "qqc2-desktop-style-5.77.0.tar.xz";
     };
   };
@@ -631,7 +631,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/solid-5.77.0.tar.xz";
-      sha256 = "67d066bcaadffa98960346639e8adacf7a3253fdc10d085d32b9c43fba59d921";
+      sha256 = "08frb6x3zi5r69fhh3f1zm9k4yngva59wqs60fb9iynzmay6dl37";
       name = "solid-5.77.0.tar.xz";
     };
   };
@@ -639,7 +639,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/sonnet-5.77.0.tar.xz";
-      sha256 = "d092461a6a86811ab749459cc2079903616d4f839e73762b60019b5454db9068";
+      sha256 = "0s4hvda596q1c0mpcwwyhd7nsq83k43w572596vim0c6d8d4d4nh";
       name = "sonnet-5.77.0.tar.xz";
     };
   };
@@ -647,7 +647,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/syndication-5.77.0.tar.xz";
-      sha256 = "e3eaacfe43e07b8d25a188cfbe31c59ad57b2f942871b33d924f800abe91d6f8";
+      sha256 = "1y6nj6z0m02gj8yv6w98jhpppmcsqlqvxkw8l4jqsyz08gzarsp3";
       name = "syndication-5.77.0.tar.xz";
     };
   };
@@ -655,7 +655,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/syntax-highlighting-5.77.0.tar.xz";
-      sha256 = "36898baf86dce80ff125a6b2ae33afee497a61e06711aaa7ef7e0bec390bb6a4";
+      sha256 = "195n1cwyq2vyxyksl4b7w1hpljgfmwrsxcm64pqhzs6whspqp29n";
       name = "syntax-highlighting-5.77.0.tar.xz";
     };
   };
@@ -663,7 +663,7 @@
     version = "5.77.0";
     src = fetchurl {
       url = "${mirror}/stable/frameworks/5.77/threadweaver-5.77.0.tar.xz";
-      sha256 = "4f898107074943f103fd9d4ee2b82cddcb705382424bd47fcca21b11c167d8f2";
+      sha256 = "1wnqcz0i26x2rizx8js2h99p1jyx5jwf4klxzl1z2hs90w3q32ag";
       name = "threadweaver-5.77.0.tar.xz";
     };
   };
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs.nix b/pkgs/development/libraries/qt-5/5.15/srcs.nix
index 70e9c3a80225..61845d23060e 100644
--- a/pkgs/development/libraries/qt-5/5.15/srcs.nix
+++ b/pkgs/development/libraries/qt-5/5.15/srcs.nix
@@ -1,5 +1,5 @@
 # DO NOT EDIT! This file is generated automatically.
-# Command: ./maintainers/scripts/fetch-kde-qt.sh pkgs/development/libraries/qt-5/5.15
+# Command: ./maintainers/scripts/fetch-kde-qt.sh pkgs/development/libraries/qt-5/5.15/
 { fetchurl, mirror }:
 
 {
@@ -7,7 +7,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qt3d-everywhere-src-5.15.2.tar.xz";
-      sha256 = "03ed6a48c813c75296c19f5d721184ab168280b69d2656cf16f877d3d4c55c1d";
+      sha256 = "07awqpad6xzq2v7mc9lxns0845mbhh8p4pczq6b55iqkr146mv83";
       name = "qt3d-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -15,7 +15,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtactiveqt-everywhere-src-5.15.2.tar.xz";
-      sha256 = "868161fee0876d17079cd5bed58d1667bf19ffd0018cbe515129f11510ad2a5c";
+      sha256 = "0p1aml81bw99a58vx301s3zikgv72s6xbgnmkh3ifvc7w3z630c6";
       name = "qtactiveqt-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -23,7 +23,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtandroidextras-everywhere-src-5.15.2.tar.xz";
-      sha256 = "5813278690d89a9c232eccf697fc280034de6f9f02a7c40d95ad5fcf8ac8dabd";
+      sha256 = "1gfsr25cypxdjl6w99q2kxpxwd0053y9gxnc5qirr6nqj232f4sq";
       name = "qtandroidextras-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -31,7 +31,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtbase-everywhere-src-5.15.2.tar.xz";
-      sha256 = "909fad2591ee367993a75d7e2ea50ad4db332f05e1c38dd7a5a274e156a4e0f8";
+      sha256 = "1y70libf2x52lpbqvhz10lpk7nyl1ajjwzjxly9pjdpfj4jsv7wh";
       name = "qtbase-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -39,7 +39,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtcharts-everywhere-src-5.15.2.tar.xz";
-      sha256 = "e0750e4195bd8a8b9758ab4d98d437edbe273cd3d289dd6a8f325df6d13f3d11";
+      sha256 = "049x7z8zcp9jixmdv2fjscy2ggpd6za9hkdbb2bqp2mxjm0hwxg0";
       name = "qtcharts-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -47,7 +47,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtconnectivity-everywhere-src-5.15.2.tar.xz";
-      sha256 = "0380327871f76103e5b8c2a305988d76d352b6a982b3e7b3bc3cdc184c64bfa0";
+      sha256 = "185zci61ip1wpjrygcw2m6v55lvninc0b8y2p3jh6qgpf5w35003";
       name = "qtconnectivity-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -55,7 +55,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtdatavis3d-everywhere-src-5.15.2.tar.xz";
-      sha256 = "226a6575d573ad78aca459709722c496c23aee526aa0c38eb7c93b0bea1eb6fd";
+      sha256 = "1zdn3vm0nfy9ny7c783aabp3mhlnqhi9fw2rljn7ibbksmsnasi2";
       name = "qtdatavis3d-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -63,7 +63,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtdeclarative-everywhere-src-5.15.2.tar.xz";
-      sha256 = "c600d09716940f75d684f61c5bdaced797f623a86db1627da599027f6c635651";
+      sha256 = "0lancdn7y0lrlmyn5cbdm0izd5yprvd5n77nhkb7a3wl2sbx0066";
       name = "qtdeclarative-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -71,7 +71,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtdoc-everywhere-src-5.15.2.tar.xz";
-      sha256 = "a47809f00f1bd690ca4e699cb32ffe7717d43da84e0167d1f562210da7714ce4";
+      sha256 = "1r2cf6khs8b2yp8nf0afm0yx85vpzqpv77399v591mhv1zq0jy54";
       name = "qtdoc-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -79,7 +79,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtgamepad-everywhere-src-5.15.2.tar.xz";
-      sha256 = "c77611f7898326d69176ad67a9b886f617cdedc368ec29f223d63537d25b075c";
+      sha256 = "0p07bg93fdfn4gr2kv38qgnws5znhswajrxdfs8xc9l3i7vi2xn7";
       name = "qtgamepad-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -87,7 +87,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtgraphicaleffects-everywhere-src-5.15.2.tar.xz";
-      sha256 = "ec8d67f64967d5046410490b549c576f9b9e8b47ec68594ae84aa8870173dfe4";
+      sha256 = "1r6zfc0qga2ax155js7c8y5rx6vgayf582s921j09mb797v6g3gc";
       name = "qtgraphicaleffects-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -95,7 +95,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtimageformats-everywhere-src-5.15.2.tar.xz";
-      sha256 = "bf8285c7ce04284527ab823ddc7cf48a1bb79131db3a7127342167f4814253d7";
+      sha256 = "1msk8a0z8rr16hkp2fnv668vf6wayiydqgc2mcklaa04rv3qb0mz";
       name = "qtimageformats-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -103,7 +103,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtlocation-everywhere-src-5.15.2.tar.xz";
-      sha256 = "984fcb09e108df49a8dac35d5ce6dffc49caafd2acb1c2f8a5173a6a21f392a0";
+      sha256 = "184jychnlfhplpwc5cdcsapwljgwvzk5qpf3val4kpq8w44wnkwq";
       name = "qtlocation-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -111,7 +111,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtlottie-everywhere-src-5.15.2.tar.xz";
-      sha256 = "cec6095ab8f714e609d2ad3ea8c4fd819461ce8793adc42abe37d0f6dc432517";
+      sha256 = "05r58gfgdl1ppqmc9bckhz763541zp2ahgmds84yc57pp1d0kinf";
       name = "qtlottie-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -119,7 +119,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtmacextras-everywhere-src-5.15.2.tar.xz";
-      sha256 = "6959b0f2cec71cd66800f36cab797430860e55fa33c9c23698d6a08fc2b8776e";
+      sha256 = "0vkpp318z86nk0vc5j9kz9ahx1ihfiwsnv7k01ldc767rvrb0nb9";
       name = "qtmacextras-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -127,7 +127,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtmultimedia-everywhere-src-5.15.2.tar.xz";
-      sha256 = "0c3758810e5131aabcf76e4965e4c18b8911af54d9edd9305d2a8278d8346df5";
+      sha256 = "1xbd6kc7i0iablqdkvfrajpi32cbq7j6ajbfyyyalcai1s0mhdqc";
       name = "qtmultimedia-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -135,7 +135,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtnetworkauth-everywhere-src-5.15.2.tar.xz";
-      sha256 = "fcc2ec42faa68561efa8f00cd72e662fbc06563ebc6de1dc42d96bb2997acd85";
+      sha256 = "11fdgacv4syr8bff2vdw7rb0dg1gcqpdf37hm3pn31d6z91frhpw";
       name = "qtnetworkauth-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -143,7 +143,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtpurchasing-everywhere-src-5.15.2.tar.xz";
-      sha256 = "87120d319ff2f8106e78971f7296d72a66dfe91e763d213199aea55046e93227";
+      sha256 = "09rjx53519dfk4qj2gbn3vlxyriasyb747wpg1p11y7jkwqhs4l7";
       name = "qtpurchasing-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -151,7 +151,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtquick3d-everywhere-src-5.15.2.tar.xz";
-      sha256 = "5b0546323365ce34e4716f22f305ebb4902e222c1a0910b65ee448443c2f94bb";
+      sha256 = "1fwl5wy48j74bsv1028s5hi2x45lxc2z68kgf7j39kk56cr4c1av";
       name = "qtquick3d-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -159,7 +159,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtquickcontrols-everywhere-src-5.15.2.tar.xz";
-      sha256 = "c393fb7384b1f047f10e91a6832cf3e6a4c2a41408b8cb2d05af2283e8549fb5";
+      sha256 = "1dczakl868mg0lnwpf082jjc5976ycn879li1vqlgw5ihirzp4y3";
       name = "qtquickcontrols-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -167,7 +167,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtquickcontrols2-everywhere-src-5.15.2.tar.xz";
-      sha256 = "671b6ce5f4b8ecc94db622d5d5fb29ef4ff92819be08e5ea55bfcab579de8919";
+      sha256 = "06c9vrwvbjmzapmfa25y34lgjkzg57xxbm92nr6wkv5qykjnq6v7";
       name = "qtquickcontrols2-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -175,7 +175,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtquicktimeline-everywhere-src-5.15.2.tar.xz";
-      sha256 = "b9c247227607437acec7c7dd18ad46179d20369c9d22bdb1e9fc128dfb832a28";
+      sha256 = "0a1ahgxqs4pwx6qvs8lxkhv2178p8sniipf7qz77lhq7fqi4ghmr";
       name = "qtquicktimeline-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -183,7 +183,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtremoteobjects-everywhere-src-5.15.2.tar.xz";
-      sha256 = "6781b6bc90888254ea77ce812736dac00c67fa4eeb3095f5cd65e4b9c15dcfc2";
+      sha256 = "1hngbp0vkr35rpsrac7b9vx6f360v8v2g0fffzm590l8j2ybd0b7";
       name = "qtremoteobjects-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -191,7 +191,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtscript-everywhere-src-5.15.2.tar.xz";
-      sha256 = "a299715369afbd1caa4d7fa2875d442eab91adcaacafce54a36922442624673e";
+      sha256 = "0gk74hk488k9ldacxbxcranr3arf8ifqg8kz9nm1rgdgd59p36d2";
       name = "qtscript-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -199,7 +199,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtscxml-everywhere-src-5.15.2.tar.xz";
-      sha256 = "60b9590b9a41c60cee7b8a8c8410ee4625f0389c1ff8d79883ec5a985638a7dc";
+      sha256 = "1p5771b9hnpchfcdgy0zkhwg09a6xq88934aggp0rij1k85mkfb0";
       name = "qtscxml-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -207,7 +207,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtsensors-everywhere-src-5.15.2.tar.xz";
-      sha256 = "3f0011f9e9942cad119146b54d960438f4568a22a274cdad4fae06bb4e0e4839";
+      sha256 = "0fa81r7bn1mf9ynwsx524a55dx1q0jb4vda6j48ssb4lx7wi201z";
       name = "qtsensors-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -215,7 +215,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtserialbus-everywhere-src-5.15.2.tar.xz";
-      sha256 = "aeeb7e5c0d3f8503215b22e1a84c0002ca67cf63862f6e3c6ef44a67ca31bd88";
+      sha256 = "125x6756fjpldqy6wbw6cg7ngjh2016aiq92bchh719z1mf7xsxf";
       name = "qtserialbus-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -223,7 +223,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtserialport-everywhere-src-5.15.2.tar.xz";
-      sha256 = "59c559d748417306bc1b2cf2315c1e63eed011ace38ad92946af71f23e2ef79d";
+      sha256 = "17gp5qzg4wdg8qlxk2p3mh8x1vk33rf33wic3fy0cws193bmkiar";
       name = "qtserialport-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -231,7 +231,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtspeech-everywhere-src-5.15.2.tar.xz";
-      sha256 = "c810fb9eecb08026434422a32e79269627f3bc2941be199e86ec410bdfe883f5";
+      sha256 = "1xc3x3ghnhgchsg1kgj156yg69wn4rwjx8r28i1jd05hxjggn468";
       name = "qtspeech-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -239,7 +239,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtsvg-everywhere-src-5.15.2.tar.xz";
-      sha256 = "8bc3c2c1bc2671e9c67d4205589a8309b57903721ad14c60ea21a5d06acb585e";
+      sha256 = "0pjqrdmd1991x9h4rl8sf81pkd89hfd5h1a2gp3fjw96pk0w5hwb";
       name = "qtsvg-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -247,7 +247,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qttools-everywhere-src-5.15.2.tar.xz";
-      sha256 = "c189d0ce1ff7c739db9a3ace52ac3e24cb8fd6dbf234e49f075249b38f43c1cc";
+      sha256 = "1k618f7v6jaj0ygy8d7jvgb8zjr47sn55kiskbdkkizp3z7d12f1";
       name = "qttools-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -255,7 +255,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qttranslations-everywhere-src-5.15.2.tar.xz";
-      sha256 = "d5788e86257b21d5323f1efd94376a213e091d1e5e03b45a95dd052b5f570db8";
+      sha256 = "1f0daxgjn1fxjmdb80sy3qfhjgi1d8vr9z8y7wrda8bv4n38wy6m";
       name = "qttranslations-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -263,7 +263,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtvirtualkeyboard-everywhere-src-5.15.2.tar.xz";
-      sha256 = "9a3193913be30f09a896e3b8c2f9696d2e9b3f88a63ae9ca8c97a2786b68cf55";
+      sha256 = "0mfgd1mpi8lpik5fjfm6i0zrnbkdd7ww5f73jsl0j3z37f8r6ccs";
       name = "qtvirtualkeyboard-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -271,7 +271,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtwayland-everywhere-src-5.15.2.tar.xz";
-      sha256 = "193732229ff816f3aaab9a5e2f6bed71ddddbf1988ce003fe8dd84a92ce9aeb5";
+      sha256 = "1ddfx4nak16xx0zh1kl836zxvpbixmmjyplsmfmg65pqkwi34dqr";
       name = "qtwayland-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -279,7 +279,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtwebchannel-everywhere-src-5.15.2.tar.xz";
-      sha256 = "127fe79c43b386713f151ed7d411cd81e45e29f9c955584f29736f78c9303ec1";
+      sha256 = "1h9y634phvvk557mhmf9z4lmxr41rl8x9mqy2lzp31mk8ffffzqj";
       name = "qtwebchannel-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -287,7 +287,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtwebengine-everywhere-src-5.15.2.tar.xz";
-      sha256 = "c8afca0e43d84f7bd595436fbe4d13a5bbdb81ec5104d605085d07545b6f91e0";
+      sha256 = "1q4idxdm81sx102xc12ixj0xpfx52d6vwvs3jpapnkyq8c7cmby8";
       name = "qtwebengine-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -295,7 +295,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtwebglplugin-everywhere-src-5.15.2.tar.xz";
-      sha256 = "81e782b517ed29e10bea1aa90c9f59274c98a910f2c8b105fa78368a36b41446";
+      sha256 = "0ihlnhv8ldkqz82v3j7j22lrhk17b6ghra8sx85y2agd2ysq5rw1";
       name = "qtwebglplugin-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -303,7 +303,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtwebsockets-everywhere-src-5.15.2.tar.xz";
-      sha256 = "a0b42d85dd34ff6e2d23400e02f83d8b85bcd80e60efd1521d12d9625d4a233f";
+      sha256 = "0gr399fn5n8j3m9d3vv01vcbr1cb7pw043j04cnnxzrlvn2jvd50";
       name = "qtwebsockets-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -311,7 +311,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtwebview-everywhere-src-5.15.2.tar.xz";
-      sha256 = "be9f46167e4977ead5ef5ecf883fdb812a4120f2436383583792f65557e481e7";
+      sha256 = "1rw1wibmbxlj6xc86qs3y8h42al1vczqiksyxzaylxs9gqb4d7xy";
       name = "qtwebview-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -319,7 +319,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtwinextras-everywhere-src-5.15.2.tar.xz";
-      sha256 = "65b8272005dec00791ab7d81ab266d1e3313a3bbd8e54e546d984cf4c4ab550e";
+      sha256 = "03jmmg2g8k4qdma4xrfqpfii6cqydlkap0bxmf8hgh6y0lh2gf35";
       name = "qtwinextras-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -327,7 +327,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtx11extras-everywhere-src-5.15.2.tar.xz";
-      sha256 = "7014702ee9a644a5a93da70848ac47c18851d4f8ed622b29a72eed9282fc6e3e";
+      sha256 = "0gkfzj195v9flwljnqpdz3a532618yn4h2577nlsai56x4p7053h";
       name = "qtx11extras-everywhere-src-5.15.2.tar.xz";
     };
   };
@@ -335,7 +335,7 @@
     version = "5.15.2";
     src = fetchurl {
       url = "${mirror}/official_releases/qt/5.15/5.15.2/submodules/qtxmlpatterns-everywhere-src-5.15.2.tar.xz";
-      sha256 = "76ea2162a7c349188d7e7e4f6c77b78e8a205494c90fee3cea3487a1ae2cf2fa";
+      sha256 = "1ypj5jpa31rlx8yfw3y9jia212lfnxvnqkvygs6ihjf3lxi23skn";
       name = "qtxmlpatterns-everywhere-src-5.15.2.tar.xz";
     };
   };
