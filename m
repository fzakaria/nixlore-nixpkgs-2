From: "Andreas" <hamburger1984@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] plasma: 5.24.5 -> 5.24.90 (5.25 beta)
Date: Fri, 20 May 2022 18:22:49 +0000
Message-ID: <173794.patch.572eb53d11b1@nixpkgs.nixlore.dev>
In-Reply-To: <173794@nixpkgs.nixlore.dev>
References: <173794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173794/commits/572eb53d11b1aadae714fb0a2d9294e6b5212b7e
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/fetch.sh |   2 +-
 pkgs/desktops/plasma-5/srcs.nix | 444 ++++++++++++++++----------------
 2 files changed, 227 insertions(+), 219 deletions(-)

diff --git a/pkgs/desktops/plasma-5/fetch.sh b/pkgs/desktops/plasma-5/fetch.sh
index 77129d343076..a3a56881f60d 100644
--- a/pkgs/desktops/plasma-5/fetch.sh
+++ b/pkgs/desktops/plasma-5/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/plasma/5.24.5/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/unstable/plasma/5.24.90/ -A '*.tar.xz' )
diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
index d4369a907355..ed949b4c1bb3 100644
--- a/pkgs/desktops/plasma-5/srcs.nix
+++ b/pkgs/desktops/plasma-5/srcs.nix
@@ -4,427 +4,435 @@
 
 {
   bluedevil = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/bluedevil-5.24.5.tar.xz";
-      sha256 = "1yhynfpgm2cwvimh63hihg5dm0hzjp20364bvjyyh108830rjsf9";
-      name = "bluedevil-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/bluedevil-5.24.90.tar.xz";
+      sha256 = "0lya38l50rai683ir4dqhyyhvwg79kdfxvwnmjk7n83vcsrccbjc";
+      name = "bluedevil-5.24.90.tar.xz";
     };
   };
   breeze = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/breeze-5.24.5.tar.xz";
-      sha256 = "18zhm9my0vhwiq95v3p48z8s5m4a5c7kw8n144ykqlm51nssc9c5";
-      name = "breeze-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/breeze-5.24.90.tar.xz";
+      sha256 = "0nsh8ygz51js07rfllww53jii255y5c7flpm7sazrkxl54c7v0iq";
+      name = "breeze-5.24.90.tar.xz";
     };
   };
   breeze-grub = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/breeze-grub-5.24.5.tar.xz";
-      sha256 = "02lcv23l3zr0g6nggmrxz4pgq852fir9yramhaxmcg634pxiacni";
-      name = "breeze-grub-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/breeze-grub-5.24.90.tar.xz";
+      sha256 = "1wxp1vl9j4zfhy6ldkcs93v6zdbil88qq7d29irvgzc81qzfbcdx";
+      name = "breeze-grub-5.24.90.tar.xz";
     };
   };
   breeze-gtk = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/breeze-gtk-5.24.5.tar.xz";
-      sha256 = "0c25z69lyjczm05jraqk2f09sipkhpsz5zirwzqdq3apip06qw93";
-      name = "breeze-gtk-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/breeze-gtk-5.24.90.tar.xz";
+      sha256 = "1615mvz95s2lq0ilnfrfiqxvysngxk1752r0frgiwliz3s2yqc14";
+      name = "breeze-gtk-5.24.90.tar.xz";
     };
   };
   breeze-plymouth = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/breeze-plymouth-5.24.5.tar.xz";
-      sha256 = "044sbffr4sqvgkfbraa4rvlsih7zz9b300hipp33mwhpzyjjcpdc";
-      name = "breeze-plymouth-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/breeze-plymouth-5.24.90.tar.xz";
+      sha256 = "0g96sgmxxcxiwrbzb5fp8sr589bywmxwyjky2db7m5yrda63639s";
+      name = "breeze-plymouth-5.24.90.tar.xz";
     };
   };
   discover = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/discover-5.24.5.tar.xz";
-      sha256 = "18a8z9ifyyjmmc620dsh491vb1q3q9bxd8gfjf5k87mgwmg1wmwk";
-      name = "discover-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/discover-5.24.90.tar.xz";
+      sha256 = "08qvigcx6q5iqcya2zzkp9fmbsbrfl6bnsgs18bi0j6ci0hprgi8";
+      name = "discover-5.24.90.tar.xz";
     };
   };
   drkonqi = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/drkonqi-5.24.5.tar.xz";
-      sha256 = "1ps1p8pvp51rswynbv337qr3qj2z7r7kd9qpxgcrha9pql01h5gy";
-      name = "drkonqi-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/drkonqi-5.24.90.tar.xz";
+      sha256 = "0dfsw3x79cw7r1k5kls7kr2b4k6fazy2jrnrlkdvbplx7jamldvl";
+      name = "drkonqi-5.24.90.tar.xz";
     };
   };
   kactivitymanagerd = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/kactivitymanagerd-5.24.5.tar.xz";
-      sha256 = "0j6d50cjry4j3vzxb6hd4w95y2h3l0yfhyrhl693njr64aq7d4pa";
-      name = "kactivitymanagerd-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/kactivitymanagerd-5.24.90.tar.xz";
+      sha256 = "0fdk8jhhgnjpafbf207c39c0pfb0sblqkmma4zl6zhpjg7g1fl6m";
+      name = "kactivitymanagerd-5.24.90.tar.xz";
     };
   };
   kde-cli-tools = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/kde-cli-tools-5.24.5.tar.xz";
-      sha256 = "0afksrxd6mq9rcvh3g8y05kl0la4wmn1yksif8p1bcxpd4sdvw77";
-      name = "kde-cli-tools-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/kde-cli-tools-5.24.90.tar.xz";
+      sha256 = "0z3s72fixy5bk2f0ar8djr28i3bmyldxwfxnlhi4n0fq4nn3sy0v";
+      name = "kde-cli-tools-5.24.90.tar.xz";
     };
   };
-  kde-gtk-config = {
-    version = "5.24.5";
+  kdecoration = {
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/kde-gtk-config-5.24.5.tar.xz";
-      sha256 = "0sg8kqlkklvjhj69z5wzhvi0hddxa192j4vc4wc9hmfl1wirr8cq";
-      name = "kde-gtk-config-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/kdecoration-5.24.90.tar.xz";
+      sha256 = "03ji8qfw5fr1xzh1vxxgmia2wm6mv2q6kz9y1f6418747751isss";
+      name = "kdecoration-5.24.90.tar.xz";
     };
   };
-  kdecoration = {
-    version = "5.24.5";
+  kde-gtk-config = {
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/kdecoration-5.24.5.tar.xz";
-      sha256 = "1hjjl6k09zi8n9nblbcm69c3br6d4dhzaw55xyygglaz6kb8fc17";
-      name = "kdecoration-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/kde-gtk-config-5.24.90.tar.xz";
+      sha256 = "0jai3v9rzwrpi939syflhhgadhd3vpfzz6m7drzvirw5ayrhxv6l";
+      name = "kde-gtk-config-5.24.90.tar.xz";
     };
   };
   kdeplasma-addons = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/kdeplasma-addons-5.24.5.tar.xz";
-      sha256 = "03p8wmsb5nl7j6kwl6j8nwlf6v7snh933jyglgp2vnclqp1jpd9x";
-      name = "kdeplasma-addons-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/kdeplasma-addons-5.24.90.tar.xz";
+      sha256 = "0jb478sgi71l3rjdn60mvndp1q765c0k8iqnb8vr58hckws8mdz1";
+      name = "kdeplasma-addons-5.24.90.tar.xz";
     };
   };
   kgamma5 = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/kgamma5-5.24.5.tar.xz";
-      sha256 = "1i7i3dc5qfb3v9hz9w9hszr8jbbdbfq0b59a4bh1p6xakxx8k1l0";
-      name = "kgamma5-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/kgamma5-5.24.90.tar.xz";
+      sha256 = "1x8i05dgkhqqpl52fdf8gsk5rzf3dazm2ihi351xi0m5rhn8v909";
+      name = "kgamma5-5.24.90.tar.xz";
     };
   };
   khotkeys = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/khotkeys-5.24.5.tar.xz";
-      sha256 = "06m7yrs75arwdfrkpkn9b5kiz2xlrsxlpsjr18j1pjhxras0f8vs";
-      name = "khotkeys-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/khotkeys-5.24.90.tar.xz";
+      sha256 = "16gbcj8c4cpzdkfjwnd5z0j3qk96ib1kgajh2wwdsg8ww9dan5px";
+      name = "khotkeys-5.24.90.tar.xz";
     };
   };
   kinfocenter = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/kinfocenter-5.24.5.tar.xz";
-      sha256 = "0c2bq7m8c9r17s8qalp4cdz1qimzwnvh9wrba4rqcmxwbv043ln1";
-      name = "kinfocenter-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/kinfocenter-5.24.90.tar.xz";
+      sha256 = "0mmbhbp1bp1fzvfgqqb2varm7vqacs85f77x2v135campfx3imsa";
+      name = "kinfocenter-5.24.90.tar.xz";
     };
   };
   kmenuedit = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/kmenuedit-5.24.5.tar.xz";
-      sha256 = "02il6bhayjni0jsx1d1cnmxv5yc7r0d02s2v6cs87fbdrnl7d9vq";
-      name = "kmenuedit-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/kmenuedit-5.24.90.tar.xz";
+      sha256 = "1zah568vbbd5l0a3dz6mvj6g4z9s7gkgpwinv3ld0g6sybx74ahb";
+      name = "kmenuedit-5.24.90.tar.xz";
     };
   };
   kscreen = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/kscreen-5.24.5.tar.xz";
-      sha256 = "1g5mlc78giq8zrpyq6d2jhqgyj6yh2nhbqv6wjm9cdbq4nnm3hyr";
-      name = "kscreen-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/kscreen-5.24.90.tar.xz";
+      sha256 = "11v13bwmflxlq4l26zfwas9fkwpirm3fd3vbzcy26hqcfxv6ag29";
+      name = "kscreen-5.24.90.tar.xz";
     };
   };
   kscreenlocker = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/kscreenlocker-5.24.5.tar.xz";
-      sha256 = "13prkdwxd200ps4cy6rf2n4g9ll6fp1f93dk1njr9ilzbj2a2w1j";
-      name = "kscreenlocker-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/kscreenlocker-5.24.90.tar.xz";
+      sha256 = "1lpka7vgihq8xmmzn9rxxc5wsa9mifg85cprwy0jbv492lhq84mw";
+      name = "kscreenlocker-5.24.90.tar.xz";
     };
   };
   ksshaskpass = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/ksshaskpass-5.24.5.tar.xz";
-      sha256 = "1jw3hfnlplqsss1h49p5f3722qc22ln22sahs5ypsxszmqihpqiz";
-      name = "ksshaskpass-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/ksshaskpass-5.24.90.tar.xz";
+      sha256 = "0qizc4ni9px7rmpl1h51absfwb4mqhq6fwmp5bcmxwckx72s69pl";
+      name = "ksshaskpass-5.24.90.tar.xz";
     };
   };
   ksystemstats = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/ksystemstats-5.24.5.tar.xz";
-      sha256 = "1xsrlwm1hhagwjyjm240bfmri24z88v95m9pz95dpbcllkwdib0b";
-      name = "ksystemstats-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/ksystemstats-5.24.90.tar.xz";
+      sha256 = "0iysyvswdzkdx8c23g00281c7026nwd5j1m0xk9dmbx4pm3nasvr";
+      name = "ksystemstats-5.24.90.tar.xz";
     };
   };
   kwallet-pam = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/kwallet-pam-5.24.5.tar.xz";
-      sha256 = "1smclklxcfbxxxi3lgw2p6wmvj50fg40323j1b8p5z731ywdk3i3";
-      name = "kwallet-pam-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/kwallet-pam-5.24.90.tar.xz";
+      sha256 = "0j4k1ji9rs3gi6z9r09dcgljfdc1cky619f272lhsn917l01xsfl";
+      name = "kwallet-pam-5.24.90.tar.xz";
     };
   };
   kwayland-integration = {
-    version = "5.24.5";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/kwayland-integration-5.24.5.tar.xz";
-      sha256 = "1v12631xdjdp2wkjvyls8g0sv18amy7g4mddrh45pybhpc3rcsl0";
-      name = "kwayland-integration-5.24.5.tar.xz";
-    };
-  };
-  kwayland-server = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/kwayland-server-5.24.5.tar.xz";
-      sha256 = "0ydj6p489psqblqd88lk04q62qn1spa1m0zdjq8d32a4g4lvxnid";
-      name = "kwayland-server-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/kwayland-integration-5.24.90.tar.xz";
+      sha256 = "191v9ar0sn1181z7drvg5skwfq1xh5nmx8b8mj9sa7iq088dyqdn";
+      name = "kwayland-integration-5.24.90.tar.xz";
     };
   };
   kwin = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/kwin-5.24.5.tar.xz";
-      sha256 = "10mgbs1mbhjzbwx07q77wdzhj11yc156j75fbvy8mszb9hjiappk";
-      name = "kwin-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/kwin-5.24.90.tar.xz";
+      sha256 = "07wzvvlfnp3c3gxygsdfsjc7nnr0pbyg0w2by31cp1h96270x5h5";
+      name = "kwin-5.24.90.tar.xz";
     };
   };
   kwrited = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/kwrited-5.24.5.tar.xz";
-      sha256 = "0gfjvj8wnfgb3s2daz7xpg9flc8xv6hk12z6ckbchq71w4gs6132";
-      name = "kwrited-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/kwrited-5.24.90.tar.xz";
+      sha256 = "0sncvd6gq4k36aylhgipysggnmns8vssp1qjsq51q7xnvwvjgcd8";
+      name = "kwrited-5.24.90.tar.xz";
     };
   };
   layer-shell-qt = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/layer-shell-qt-5.24.5.tar.xz";
-      sha256 = "0ydjfxrkmpi052gfhkccsp9m5az3z6qiggb5wx6cjz39q06614gm";
-      name = "layer-shell-qt-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/layer-shell-qt-5.24.90.tar.xz";
+      sha256 = "1kjamy18i4xjfb08zwg3y26ww57g6gk36ci6slk99xmc44wj6wil";
+      name = "layer-shell-qt-5.24.90.tar.xz";
     };
   };
   libkscreen = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/libkscreen-5.24.5.tar.xz";
-      sha256 = "1jbgq1ddl0q5y8cx4m7k5q38gl0kxv929wxr3hn3vr906fpiiwbz";
-      name = "libkscreen-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/libkscreen-5.24.90.tar.xz";
+      sha256 = "09f7lh5ycszwx93zwjnkrwmw2v3dbr3wwc17a3w1crb5hvb6jb39";
+      name = "libkscreen-5.24.90.tar.xz";
     };
   };
   libksysguard = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/libksysguard-5.24.5.tar.xz";
-      sha256 = "1v21xckvwx6xkiqihv3pc2ps5mmc4ahp5vadxm3lrh0pdqxb6v5h";
-      name = "libksysguard-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/libksysguard-5.24.90.tar.xz";
+      sha256 = "1xa0sfm2rfs3vna8yqkjph120qn5rwsans8xya5cjm6qmacyky13";
+      name = "libksysguard-5.24.90.tar.xz";
     };
   };
   milou = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/milou-5.24.5.tar.xz";
-      sha256 = "1rh5zy1x427cv07zmikmh0rmviz7vcvnz2pyravyfzaxay5lwnf1";
-      name = "milou-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/milou-5.24.90.tar.xz";
+      sha256 = "0g9lc6zjc6vqk6qar8jzc12z5fcf649ll6c3zr04p6b0l3isxvm3";
+      name = "milou-5.24.90.tar.xz";
     };
   };
   oxygen = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/oxygen-5.24.5.tar.xz";
-      sha256 = "1gh06wwm6gdjpsbjlxnrrlgsfd5w7lb0pddcml9l2w0dvlgfyn1v";
-      name = "oxygen-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/oxygen-5.24.90.tar.xz";
+      sha256 = "10cww85v0wa3zyh1h818lyh8gxsl97r8gnynaf4zk32pjr3g4sj6";
+      name = "oxygen-5.24.90.tar.xz";
+    };
+  };
+  oxygen-sounds = {
+    version = "5.24.90";
+    src = fetchurl {
+      url = "${mirror}/unstable/plasma/5.24.90/oxygen-sounds-5.24.90.tar.xz";
+      sha256 = "0prjxps2lfmfqp7crhyja63vvzx5mnfb8aq9yxabnwfv5yai2kyn";
+      name = "oxygen-sounds-5.24.90.tar.xz";
     };
   };
   plasma-browser-integration = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/plasma-browser-integration-5.24.5.tar.xz";
-      sha256 = "1xybyn6vsahr5j0g57bsfxmz78w35ibzavcax1inrdlnb7sblrqv";
-      name = "plasma-browser-integration-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/plasma-browser-integration-5.24.90.tar.xz";
+      sha256 = "124q3scn24niz80gmlc3fi6h3b81gw0ga9mfd98bmzp90sk76x1g";
+      name = "plasma-browser-integration-5.24.90.tar.xz";
     };
   };
   plasma-desktop = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/plasma-desktop-5.24.5.tar.xz";
-      sha256 = "0iic01iwg4bkp8sfp4mbm5lvbj98wjcyi0k79jfr1sx78dn7jn5g";
-      name = "plasma-desktop-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/plasma-desktop-5.24.90.tar.xz";
+      sha256 = "1xr9ps0f6b6narkq8ybw6qha6q1ww2p48n314kw4r36zpv91ii0h";
+      name = "plasma-desktop-5.24.90.tar.xz";
     };
   };
   plasma-disks = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/plasma-disks-5.24.5.tar.xz";
-      sha256 = "1x3lm5cnwa51i8kcmp7pq29fpa9za3ypsmmldf2jbisawjnrb50k";
-      name = "plasma-disks-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/plasma-disks-5.24.90.tar.xz";
+      sha256 = "082hpspniqw7z5r4q8nszjfn0r597fcjah6l4sp1fjm6jpyhrkyb";
+      name = "plasma-disks-5.24.90.tar.xz";
     };
   };
   plasma-firewall = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/plasma-firewall-5.24.5.tar.xz";
-      sha256 = "0mk9plb1rwng77qy55c7y7ga4fkafan89bf4vqsc4i9nfn49d944";
-      name = "plasma-firewall-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/plasma-firewall-5.24.90.tar.xz";
+      sha256 = "1g7qwwvsd72drbbgdqy38zn4r19r34qw8j38vhhc8lk0bs1ffp68";
+      name = "plasma-firewall-5.24.90.tar.xz";
     };
   };
   plasma-integration = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/plasma-integration-5.24.5.tar.xz";
-      sha256 = "0ynzx99jn4fqzbrv9mav0sw06rzf7mm1rv17g17vsxijwbhr0i6d";
-      name = "plasma-integration-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/plasma-integration-5.24.90.tar.xz";
+      sha256 = "1bnr20rfrp41hwgxs236jjl17hc1bipwzb5sfvwg10z07lbp5841";
+      name = "plasma-integration-5.24.90.tar.xz";
     };
   };
   plasma-mobile = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/plasma-mobile-5.24.5.tar.xz";
-      sha256 = "0400rwx4pbz4kfy06f2vxchlf9vr6dx71wsi6vir3vdmvl43yazd";
-      name = "plasma-mobile-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/plasma-mobile-5.24.90.tar.xz";
+      sha256 = "0d6c7y7h6h8s28z0n640ln261mx22yh2kg9f0k70na7q8rgjmi8m";
+      name = "plasma-mobile-5.24.90.tar.xz";
     };
   };
   plasma-nano = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/plasma-nano-5.24.5.tar.xz";
-      sha256 = "0zxvqzg1p6ci6581bh4nhsq2p6pq66pmvs93zlj89ml4am176213";
-      name = "plasma-nano-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/plasma-nano-5.24.90.tar.xz";
+      sha256 = "0gbwsqrkb663pyi5bi2z2g35fg6zpc55ppr91bnbg05236wsalq7";
+      name = "plasma-nano-5.24.90.tar.xz";
     };
   };
   plasma-nm = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/plasma-nm-5.24.5.tar.xz";
-      sha256 = "0adl5wfrz16hc7j64830cx1ga0bh9zd8bff95a30zdiggp7jc45f";
-      name = "plasma-nm-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/plasma-nm-5.24.90.tar.xz";
+      sha256 = "00508z67lgqpvqnxxqa3hsz9hdygm01ivslgvwnn509liqpgs2i9";
+      name = "plasma-nm-5.24.90.tar.xz";
     };
   };
   plasma-pa = {
-    version = "5.24.5";
+    version = "5.24.90";
+    src = fetchurl {
+      url = "${mirror}/unstable/plasma/5.24.90/plasma-pa-5.24.90.tar.xz";
+      sha256 = "03dp1vlk9ili6ys0bbj5hbm79jrv2930qy1qyy075f5cjhcny4gd";
+      name = "plasma-pa-5.24.90.tar.xz";
+    };
+  };
+  plasma-remotecontrollers = {
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/plasma-pa-5.24.5.tar.xz";
-      sha256 = "1lgq2lydl65bh01043ji7kkignrb5lfcvbhy0g4g7lw778whv3q6";
-      name = "plasma-pa-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/plasma-remotecontrollers-5.24.90.tar.xz";
+      sha256 = "1k5qzmw2233v1kim6clclf70xxvpy19wrajrfnkv7j5vpgpi47ci";
+      name = "plasma-remotecontrollers-5.24.90.tar.xz";
     };
   };
   plasma-sdk = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/plasma-sdk-5.24.5.tar.xz";
-      sha256 = "0d35sckjvi77b3475pfh1ixdsdx0m7b0hbsx5rbjgj4b05cdpm0w";
-      name = "plasma-sdk-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/plasma-sdk-5.24.90.tar.xz";
+      sha256 = "195jqww4nxvv20gfp2d7amrnb8l0dfwvkqyllrraswjk8dr051vb";
+      name = "plasma-sdk-5.24.90.tar.xz";
     };
   };
   plasma-systemmonitor = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/plasma-systemmonitor-5.24.5.tar.xz";
-      sha256 = "1vx0w5kmnp3chhydas7ijy8h1xf6dggd1ryhbr3k9qz2qihxfsqm";
-      name = "plasma-systemmonitor-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/plasma-systemmonitor-5.24.90.tar.xz";
+      sha256 = "1iy0sz53fqpzmdxf58yz2kd0ba4sxlxbl72kk9qwsm57dj04zl9a";
+      name = "plasma-systemmonitor-5.24.90.tar.xz";
     };
   };
   plasma-tests = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/plasma-tests-5.24.5.tar.xz";
-      sha256 = "1aqmmix0ds9vg4cjj8dagaya10ainhcciixamdylz1p7vgzpsrkx";
-      name = "plasma-tests-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/plasma-tests-5.24.90.tar.xz";
+      sha256 = "0s1h7dyhyrsc8aipvhpgmbsn3dkk0d36cxhapnxv7cmr6wkfdal2";
+      name = "plasma-tests-5.24.90.tar.xz";
     };
   };
   plasma-thunderbolt = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/plasma-thunderbolt-5.24.5.tar.xz";
-      sha256 = "1q0r9l2b06qkbyxa25lvqdwz0rgcjvp48gwkw0xhhaf6fyaai1cl";
-      name = "plasma-thunderbolt-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/plasma-thunderbolt-5.24.90.tar.xz";
+      sha256 = "0kz0mx3c3q3g89znn60s7b9834k6ihk96nyxs7d5fv6p5z6433qp";
+      name = "plasma-thunderbolt-5.24.90.tar.xz";
     };
   };
   plasma-vault = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/plasma-vault-5.24.5.tar.xz";
-      sha256 = "16cyzyfzwqwqsg7hhg576acvxvbd12b7mznvicrrqnyf4wvw68l1";
-      name = "plasma-vault-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/plasma-vault-5.24.90.tar.xz";
+      sha256 = "0qxnk0hgbmpiz3x0qcyx9zhmyjggnk2y7bjlknlwchig2fla735j";
+      name = "plasma-vault-5.24.90.tar.xz";
     };
   };
   plasma-workspace = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/plasma-workspace-5.24.5.tar.xz";
-      sha256 = "1xk4424az7sgb0kyysr1s2x756vj4km50xxzkn1s1kxyw28jd4dr";
-      name = "plasma-workspace-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/plasma-workspace-5.24.90.tar.xz";
+      sha256 = "1na60bn4xkjh2pa5yr6qgl5lgv73vvkf585kxbng0s07q9k17wki";
+      name = "plasma-workspace-5.24.90.tar.xz";
     };
   };
   plasma-workspace-wallpapers = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/plasma-workspace-wallpapers-5.24.5.tar.xz";
-      sha256 = "0aabmd4zswmzdy958y1yq0yp1v9i8kzl959d6r4pwi0lmhr6g6qi";
-      name = "plasma-workspace-wallpapers-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/plasma-workspace-wallpapers-5.24.90.tar.xz";
+      sha256 = "1grphcv2d5qp2k6bqd5b5ihmbkvzsi31b9dpxqvkf24hj0axkvbf";
+      name = "plasma-workspace-wallpapers-5.24.90.tar.xz";
     };
   };
   plymouth-kcm = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/plymouth-kcm-5.24.5.tar.xz";
-      sha256 = "04m4129hxgq4g9v8gvi8q0hzhqzd866j3j1ffxs5vfd27r155wcr";
-      name = "plymouth-kcm-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/plymouth-kcm-5.24.90.tar.xz";
+      sha256 = "1sgz4n6f2p3qg9dk8virznx0p2ksb6ryp9l0zx6yma1msxpkwfbc";
+      name = "plymouth-kcm-5.24.90.tar.xz";
     };
   };
   polkit-kde-agent = {
-    version = "1-5.24.5";
+    version = "1-5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/polkit-kde-agent-1-5.24.5.tar.xz";
-      sha256 = "0w78c59nm71xnd5prm035z94r5bzlqr0fyri43a8vrfyyb21r9l9";
-      name = "polkit-kde-agent-1-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/polkit-kde-agent-1-5.24.90.tar.xz";
+      sha256 = "0i9h600yd5p2myhm3mqjvg9xgh2j733rdhh2z8p914fah97y4j6a";
+      name = "polkit-kde-agent-1-5.24.90.tar.xz";
     };
   };
   powerdevil = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/powerdevil-5.24.5.tar.xz";
-      sha256 = "1wr3rk318j93rnyh24icl4yxdj40zasymlddc71ram80fswa2k4n";
-      name = "powerdevil-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/powerdevil-5.24.90.tar.xz";
+      sha256 = "1g4b0b047yayri7s3dyc4mxnz14ijy3r3wp94rp17z0hqqcyhj18";
+      name = "powerdevil-5.24.90.tar.xz";
     };
   };
   qqc2-breeze-style = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/qqc2-breeze-style-5.24.5.tar.xz";
-      sha256 = "1m0xnx46zkv1dlwkgns1ibgsl934jbcfz35jlm4p8l6n1y2jcjyg";
-      name = "qqc2-breeze-style-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/qqc2-breeze-style-5.24.90.tar.xz";
+      sha256 = "0i203am7z5ldg90011q794s5mvkz6d82klrs3xdzn4vlxr4jf2h7";
+      name = "qqc2-breeze-style-5.24.90.tar.xz";
     };
   };
   sddm-kcm = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/sddm-kcm-5.24.5.tar.xz";
-      sha256 = "15z5hfpczi73vqjfj9z2ai2r4187fyrvfnikcfb18g2bdh1n54ng";
-      name = "sddm-kcm-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/sddm-kcm-5.24.90.tar.xz";
+      sha256 = "1qs55yg19l2y7yw0kcpvbvv7l2n3a10rc4nki1h7r7j31pmsy3gq";
+      name = "sddm-kcm-5.24.90.tar.xz";
     };
   };
   systemsettings = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/systemsettings-5.24.5.tar.xz";
-      sha256 = "1rg9zx7fhrg91nlarv0cz384agbik47sccj7hhshnxnq1czvawjv";
-      name = "systemsettings-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/systemsettings-5.24.90.tar.xz";
+      sha256 = "17k37x3xzq5l54bd0r1khd8rc7qlrgqkvvqmxjhir9c3pyh5vi83";
+      name = "systemsettings-5.24.90.tar.xz";
     };
   };
   xdg-desktop-portal-kde = {
-    version = "5.24.5";
+    version = "5.24.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.24.5/xdg-desktop-portal-kde-5.24.5.tar.xz";
-      sha256 = "1zn6wln8pccj1x3labms7xippn6xgv4aamwpmzk2rvwss9jwz75m";
-      name = "xdg-desktop-portal-kde-5.24.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.24.90/xdg-desktop-portal-kde-5.24.90.tar.xz";
+      sha256 = "1ivwdgpcxzcns901jp4kkgm2rl32zh9wsrfm4czcwbwykhizkijg";
+      name = "xdg-desktop-portal-kde-5.24.90.tar.xz";
     };
   };
 }
