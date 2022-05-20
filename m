From: "Andreas" <hamburger1984@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] plasma: 5.24.90 -> 5.25.0
Date: Fri, 20 May 2022 18:22:54 +0000
Message-ID: <173794.patch.30e437eedc26@nixpkgs.nixlore.dev>
In-Reply-To: <173794@nixpkgs.nixlore.dev>
References: <173794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173794/commits/30e437eedc268c4e5030fe67afe65996e93b438b
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/fetch.sh |   2 +-
 pkgs/desktops/plasma-5/srcs.nix | 432 ++++++++++++++++----------------
 2 files changed, 213 insertions(+), 221 deletions(-)

diff --git a/pkgs/desktops/plasma-5/fetch.sh b/pkgs/desktops/plasma-5/fetch.sh
index a3a56881f60d..57d42b3016e8 100644
--- a/pkgs/desktops/plasma-5/fetch.sh
+++ b/pkgs/desktops/plasma-5/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/unstable/plasma/5.24.90/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/plasma/5.25.0/ -A '*.tar.xz' )
diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
index ed949b4c1bb3..0b570c9dda81 100644
--- a/pkgs/desktops/plasma-5/srcs.nix
+++ b/pkgs/desktops/plasma-5/srcs.nix
@@ -4,435 +4,427 @@
 
 {
   bluedevil = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/bluedevil-5.24.90.tar.xz";
-      sha256 = "0lya38l50rai683ir4dqhyyhvwg79kdfxvwnmjk7n83vcsrccbjc";
-      name = "bluedevil-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/bluedevil-5.25.0.tar.xz";
+      sha256 = "18iaxyfjgs7zk972aajxww372sj6azqx5flnxbs7m9zmrg687d2v";
+      name = "bluedevil-5.25.0.tar.xz";
     };
   };
   breeze = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/breeze-5.24.90.tar.xz";
-      sha256 = "0nsh8ygz51js07rfllww53jii255y5c7flpm7sazrkxl54c7v0iq";
-      name = "breeze-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/breeze-5.25.0.tar.xz";
+      sha256 = "0kph45sasp0zvccp4sblglg9b851a8jxi8zsjbj2vpfrwrmyyv4l";
+      name = "breeze-5.25.0.tar.xz";
     };
   };
   breeze-grub = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/breeze-grub-5.24.90.tar.xz";
-      sha256 = "1wxp1vl9j4zfhy6ldkcs93v6zdbil88qq7d29irvgzc81qzfbcdx";
-      name = "breeze-grub-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/breeze-grub-5.25.0.tar.xz";
+      sha256 = "1i5a32spn0kdrdnbd3za3fjchk006l46ybn41h2fbrzq908yh44w";
+      name = "breeze-grub-5.25.0.tar.xz";
     };
   };
   breeze-gtk = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/breeze-gtk-5.24.90.tar.xz";
-      sha256 = "1615mvz95s2lq0ilnfrfiqxvysngxk1752r0frgiwliz3s2yqc14";
-      name = "breeze-gtk-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/breeze-gtk-5.25.0.tar.xz";
+      sha256 = "0hnyslgngqsywaqbfx845wfdpdvqymizvjyryi10sbki80fmdbmc";
+      name = "breeze-gtk-5.25.0.tar.xz";
     };
   };
   breeze-plymouth = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/breeze-plymouth-5.24.90.tar.xz";
-      sha256 = "0g96sgmxxcxiwrbzb5fp8sr589bywmxwyjky2db7m5yrda63639s";
-      name = "breeze-plymouth-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/breeze-plymouth-5.25.0.tar.xz";
+      sha256 = "1b3qlw99d2rqpay47188bc0yqzp95s8g6skx7znxq8cxgg7ck24j";
+      name = "breeze-plymouth-5.25.0.tar.xz";
     };
   };
   discover = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/discover-5.24.90.tar.xz";
-      sha256 = "08qvigcx6q5iqcya2zzkp9fmbsbrfl6bnsgs18bi0j6ci0hprgi8";
-      name = "discover-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/discover-5.25.0.tar.xz";
+      sha256 = "0ws0hvxnbf3mwy5lsyv56b73vjdswhy8lh01sx33xmgpbnyykqni";
+      name = "discover-5.25.0.tar.xz";
     };
   };
   drkonqi = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/drkonqi-5.24.90.tar.xz";
-      sha256 = "0dfsw3x79cw7r1k5kls7kr2b4k6fazy2jrnrlkdvbplx7jamldvl";
-      name = "drkonqi-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/drkonqi-5.25.0.tar.xz";
+      sha256 = "123snx7hfk9m7ds1vk047g3q5lkfmn00w5668xvpqr7yqw9w78fh";
+      name = "drkonqi-5.25.0.tar.xz";
     };
   };
   kactivitymanagerd = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/kactivitymanagerd-5.24.90.tar.xz";
-      sha256 = "0fdk8jhhgnjpafbf207c39c0pfb0sblqkmma4zl6zhpjg7g1fl6m";
-      name = "kactivitymanagerd-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/kactivitymanagerd-5.25.0.tar.xz";
+      sha256 = "1iwrjf090s47mwl6rlk3fjk96bkrz56mvbk6d474b1f2n2ymqibm";
+      name = "kactivitymanagerd-5.25.0.tar.xz";
     };
   };
   kde-cli-tools = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/kde-cli-tools-5.24.90.tar.xz";
-      sha256 = "0z3s72fixy5bk2f0ar8djr28i3bmyldxwfxnlhi4n0fq4nn3sy0v";
-      name = "kde-cli-tools-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/kde-cli-tools-5.25.0.tar.xz";
+      sha256 = "0j3cib7yzmixsq2v2kymdz9sip8qxgq1x3ns86xlcwcl4fh77mqy";
+      name = "kde-cli-tools-5.25.0.tar.xz";
     };
   };
   kdecoration = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/kdecoration-5.24.90.tar.xz";
-      sha256 = "03ji8qfw5fr1xzh1vxxgmia2wm6mv2q6kz9y1f6418747751isss";
-      name = "kdecoration-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/kdecoration-5.25.0.tar.xz";
+      sha256 = "1g7l8vbcbrh20nq4s4ac1a0bmf0kb4r0b4mzqcndn6yjwab4z7c8";
+      name = "kdecoration-5.25.0.tar.xz";
     };
   };
   kde-gtk-config = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/kde-gtk-config-5.24.90.tar.xz";
-      sha256 = "0jai3v9rzwrpi939syflhhgadhd3vpfzz6m7drzvirw5ayrhxv6l";
-      name = "kde-gtk-config-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/kde-gtk-config-5.25.0.tar.xz";
+      sha256 = "1dg45brjwh7v83d9pm21vhn27mx0lsnbp7ry9f1mkzy509v461fb";
+      name = "kde-gtk-config-5.25.0.tar.xz";
     };
   };
   kdeplasma-addons = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/kdeplasma-addons-5.24.90.tar.xz";
-      sha256 = "0jb478sgi71l3rjdn60mvndp1q765c0k8iqnb8vr58hckws8mdz1";
-      name = "kdeplasma-addons-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/kdeplasma-addons-5.25.0.tar.xz";
+      sha256 = "0i5pxg95v7dr3in7mswnx53zkg5c05q3ijb1yqdlj4a3k6ln26nr";
+      name = "kdeplasma-addons-5.25.0.tar.xz";
     };
   };
   kgamma5 = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/kgamma5-5.24.90.tar.xz";
-      sha256 = "1x8i05dgkhqqpl52fdf8gsk5rzf3dazm2ihi351xi0m5rhn8v909";
-      name = "kgamma5-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/kgamma5-5.25.0.tar.xz";
+      sha256 = "0rzlf8dr6zj7bcbgdga0d6h9k7aw7d2ra7awzvyq7w2rx8i40ra0";
+      name = "kgamma5-5.25.0.tar.xz";
     };
   };
   khotkeys = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/khotkeys-5.24.90.tar.xz";
-      sha256 = "16gbcj8c4cpzdkfjwnd5z0j3qk96ib1kgajh2wwdsg8ww9dan5px";
-      name = "khotkeys-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/khotkeys-5.25.0.tar.xz";
+      sha256 = "0m2fr3mfqqaprcqd0b31ilz4r0d2mlvc4jwn6ax1fww4inzfa261";
+      name = "khotkeys-5.25.0.tar.xz";
     };
   };
   kinfocenter = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/kinfocenter-5.24.90.tar.xz";
-      sha256 = "0mmbhbp1bp1fzvfgqqb2varm7vqacs85f77x2v135campfx3imsa";
-      name = "kinfocenter-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/kinfocenter-5.25.0.tar.xz";
+      sha256 = "1wzl0qbpj4zkhv56l86fqf7agp29jf7ljxn0na6x1sd7wqqj2hp6";
+      name = "kinfocenter-5.25.0.tar.xz";
     };
   };
   kmenuedit = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/kmenuedit-5.24.90.tar.xz";
-      sha256 = "1zah568vbbd5l0a3dz6mvj6g4z9s7gkgpwinv3ld0g6sybx74ahb";
-      name = "kmenuedit-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/kmenuedit-5.25.0.tar.xz";
+      sha256 = "080mffhym2yxpk2jdaynz7gzhr0s2ca0qhg8xhilzvf4r3qlmv1j";
+      name = "kmenuedit-5.25.0.tar.xz";
     };
   };
   kscreen = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/kscreen-5.24.90.tar.xz";
-      sha256 = "11v13bwmflxlq4l26zfwas9fkwpirm3fd3vbzcy26hqcfxv6ag29";
-      name = "kscreen-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/kscreen-5.25.0.tar.xz";
+      sha256 = "0cna20n9yizkm60wrr03bd048gd7q0wznn1h5sz5y3m4svvxm2qb";
+      name = "kscreen-5.25.0.tar.xz";
     };
   };
   kscreenlocker = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/kscreenlocker-5.24.90.tar.xz";
-      sha256 = "1lpka7vgihq8xmmzn9rxxc5wsa9mifg85cprwy0jbv492lhq84mw";
-      name = "kscreenlocker-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/kscreenlocker-5.25.0.tar.xz";
+      sha256 = "0hi077325694dqxikvsf3vrhabk6bja02n3fy9jxv5znaaf6a0hf";
+      name = "kscreenlocker-5.25.0.tar.xz";
     };
   };
   ksshaskpass = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/ksshaskpass-5.24.90.tar.xz";
-      sha256 = "0qizc4ni9px7rmpl1h51absfwb4mqhq6fwmp5bcmxwckx72s69pl";
-      name = "ksshaskpass-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/ksshaskpass-5.25.0.tar.xz";
+      sha256 = "0bkngywr50sd0vzw73zzbwlnzv2fwpni7w7c8m6xfl64vb8629bh";
+      name = "ksshaskpass-5.25.0.tar.xz";
     };
   };
   ksystemstats = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/ksystemstats-5.24.90.tar.xz";
-      sha256 = "0iysyvswdzkdx8c23g00281c7026nwd5j1m0xk9dmbx4pm3nasvr";
-      name = "ksystemstats-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/ksystemstats-5.25.0.tar.xz";
+      sha256 = "0dcx198iamdh6llqk9z5mzc76cgra93m4w669jwrzgwnib8is8ji";
+      name = "ksystemstats-5.25.0.tar.xz";
     };
   };
   kwallet-pam = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/kwallet-pam-5.24.90.tar.xz";
-      sha256 = "0j4k1ji9rs3gi6z9r09dcgljfdc1cky619f272lhsn917l01xsfl";
-      name = "kwallet-pam-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/kwallet-pam-5.25.0.tar.xz";
+      sha256 = "19lxih5ywrvk76wir4xa4zp0adp7am412g02wya8zw21pabni2zi";
+      name = "kwallet-pam-5.25.0.tar.xz";
     };
   };
   kwayland-integration = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/kwayland-integration-5.24.90.tar.xz";
-      sha256 = "191v9ar0sn1181z7drvg5skwfq1xh5nmx8b8mj9sa7iq088dyqdn";
-      name = "kwayland-integration-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/kwayland-integration-5.25.0.tar.xz";
+      sha256 = "0lgnlfm48jm5rbmdwipkmagy0r1x9v1y10vidpcd26ldaql2lixk";
+      name = "kwayland-integration-5.25.0.tar.xz";
     };
   };
   kwin = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/kwin-5.24.90.tar.xz";
-      sha256 = "07wzvvlfnp3c3gxygsdfsjc7nnr0pbyg0w2by31cp1h96270x5h5";
-      name = "kwin-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/kwin-5.25.0.tar.xz";
+      sha256 = "03r8zmwjc74hc506kzasx9a3cbygnacdw1mjmkk39wl4599w4xai";
+      name = "kwin-5.25.0.tar.xz";
     };
   };
   kwrited = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/kwrited-5.24.90.tar.xz";
-      sha256 = "0sncvd6gq4k36aylhgipysggnmns8vssp1qjsq51q7xnvwvjgcd8";
-      name = "kwrited-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/kwrited-5.25.0.tar.xz";
+      sha256 = "1cxfgf26kdbp84wk190s6j4hi62gp928nvyiclgxja1ha4f3yzsb";
+      name = "kwrited-5.25.0.tar.xz";
     };
   };
   layer-shell-qt = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/layer-shell-qt-5.24.90.tar.xz";
-      sha256 = "1kjamy18i4xjfb08zwg3y26ww57g6gk36ci6slk99xmc44wj6wil";
-      name = "layer-shell-qt-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/layer-shell-qt-5.25.0.tar.xz";
+      sha256 = "1wyijkk45mzrd2glsilv0748vi5vcdyhkbfm367v9rbyszwhsv9j";
+      name = "layer-shell-qt-5.25.0.tar.xz";
     };
   };
   libkscreen = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/libkscreen-5.24.90.tar.xz";
-      sha256 = "09f7lh5ycszwx93zwjnkrwmw2v3dbr3wwc17a3w1crb5hvb6jb39";
-      name = "libkscreen-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/libkscreen-5.25.0.tar.xz";
+      sha256 = "0b6qsni1nls29apdkhavxy980mxk46wrp9fizarsvvsgkahl5m8v";
+      name = "libkscreen-5.25.0.tar.xz";
     };
   };
   libksysguard = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/libksysguard-5.24.90.tar.xz";
-      sha256 = "1xa0sfm2rfs3vna8yqkjph120qn5rwsans8xya5cjm6qmacyky13";
-      name = "libksysguard-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/libksysguard-5.25.0.tar.xz";
+      sha256 = "1z210jv0354midbqbcipdirilrhpcmhy5s5cy7jvgmmivarr0mrl";
+      name = "libksysguard-5.25.0.tar.xz";
     };
   };
   milou = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/milou-5.24.90.tar.xz";
-      sha256 = "0g9lc6zjc6vqk6qar8jzc12z5fcf649ll6c3zr04p6b0l3isxvm3";
-      name = "milou-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/milou-5.25.0.tar.xz";
+      sha256 = "166m0w8yn6dz00g6h40zyjklr6zf0yrskg6q48593l8f35kmqzdl";
+      name = "milou-5.25.0.tar.xz";
     };
   };
   oxygen = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/oxygen-5.24.90.tar.xz";
-      sha256 = "10cww85v0wa3zyh1h818lyh8gxsl97r8gnynaf4zk32pjr3g4sj6";
-      name = "oxygen-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/oxygen-5.25.0.tar.xz";
+      sha256 = "0kq8h3zi07h0j0y6n0q6nkbf3sa2pxvyvy7hyxbbvl4b8s4h3asf";
+      name = "oxygen-5.25.0.tar.xz";
     };
   };
   oxygen-sounds = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/oxygen-sounds-5.24.90.tar.xz";
-      sha256 = "0prjxps2lfmfqp7crhyja63vvzx5mnfb8aq9yxabnwfv5yai2kyn";
-      name = "oxygen-sounds-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/oxygen-sounds-5.25.0.tar.xz";
+      sha256 = "1qk4ff5knjpznj5zbpvzd3wjbpbzmijaxrwqsr7q663i0rjx82b4";
+      name = "oxygen-sounds-5.25.0.tar.xz";
     };
   };
   plasma-browser-integration = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/plasma-browser-integration-5.24.90.tar.xz";
-      sha256 = "124q3scn24niz80gmlc3fi6h3b81gw0ga9mfd98bmzp90sk76x1g";
-      name = "plasma-browser-integration-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/plasma-browser-integration-5.25.0.tar.xz";
+      sha256 = "1qcaxchwlqsjs9fwksc185n3pr7c8wp74m0abbbv1g0qkwwkfww5";
+      name = "plasma-browser-integration-5.25.0.tar.xz";
     };
   };
   plasma-desktop = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/plasma-desktop-5.24.90.tar.xz";
-      sha256 = "1xr9ps0f6b6narkq8ybw6qha6q1ww2p48n314kw4r36zpv91ii0h";
-      name = "plasma-desktop-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/plasma-desktop-5.25.0.tar.xz";
+      sha256 = "1ib8j6pv720ky3v7pcyjzdn4cyi0201kcrpxj4adv2hsj3qc3lv3";
+      name = "plasma-desktop-5.25.0.tar.xz";
     };
   };
   plasma-disks = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/plasma-disks-5.24.90.tar.xz";
-      sha256 = "082hpspniqw7z5r4q8nszjfn0r597fcjah6l4sp1fjm6jpyhrkyb";
-      name = "plasma-disks-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/plasma-disks-5.25.0.tar.xz";
+      sha256 = "10fz7biz0p7ipdxjllwjcja8d3mf7wf4af0gi0yh0pwr5yj8yn68";
+      name = "plasma-disks-5.25.0.tar.xz";
     };
   };
   plasma-firewall = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/plasma-firewall-5.24.90.tar.xz";
-      sha256 = "1g7qwwvsd72drbbgdqy38zn4r19r34qw8j38vhhc8lk0bs1ffp68";
-      name = "plasma-firewall-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/plasma-firewall-5.25.0.tar.xz";
+      sha256 = "0m8lh6lfr7a9w33wcj4li01b82vfw7smv5l1sigri5zx0ahpkqdc";
+      name = "plasma-firewall-5.25.0.tar.xz";
     };
   };
   plasma-integration = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/plasma-integration-5.24.90.tar.xz";
-      sha256 = "1bnr20rfrp41hwgxs236jjl17hc1bipwzb5sfvwg10z07lbp5841";
-      name = "plasma-integration-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/plasma-integration-5.25.0.tar.xz";
+      sha256 = "1a069wcjfxw1rvb285lln19yg18f1k0003snmrmfbisbv5f7475q";
+      name = "plasma-integration-5.25.0.tar.xz";
     };
   };
   plasma-mobile = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/plasma-mobile-5.24.90.tar.xz";
-      sha256 = "0d6c7y7h6h8s28z0n640ln261mx22yh2kg9f0k70na7q8rgjmi8m";
-      name = "plasma-mobile-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/plasma-mobile-5.25.0.tar.xz";
+      sha256 = "00d63zb8n3iza8q2a1pgk0v63bzzq3yky71ij3bmm08a405w2ad8";
+      name = "plasma-mobile-5.25.0.tar.xz";
     };
   };
   plasma-nano = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/plasma-nano-5.24.90.tar.xz";
-      sha256 = "0gbwsqrkb663pyi5bi2z2g35fg6zpc55ppr91bnbg05236wsalq7";
-      name = "plasma-nano-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/plasma-nano-5.25.0.tar.xz";
+      sha256 = "0hcki7qz1xldnm70x5qwrp7knqzyq3kzwjasiqpbz9vc5l4rxxyz";
+      name = "plasma-nano-5.25.0.tar.xz";
     };
   };
   plasma-nm = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/plasma-nm-5.24.90.tar.xz";
-      sha256 = "00508z67lgqpvqnxxqa3hsz9hdygm01ivslgvwnn509liqpgs2i9";
-      name = "plasma-nm-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/plasma-nm-5.25.0.tar.xz";
+      sha256 = "10350qnsap1m1jcmga331pis8076lpk9kkg9141xrlsy8kbf36ad";
+      name = "plasma-nm-5.25.0.tar.xz";
     };
   };
   plasma-pa = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/plasma-pa-5.24.90.tar.xz";
-      sha256 = "03dp1vlk9ili6ys0bbj5hbm79jrv2930qy1qyy075f5cjhcny4gd";
-      name = "plasma-pa-5.24.90.tar.xz";
-    };
-  };
-  plasma-remotecontrollers = {
-    version = "5.24.90";
-    src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/plasma-remotecontrollers-5.24.90.tar.xz";
-      sha256 = "1k5qzmw2233v1kim6clclf70xxvpy19wrajrfnkv7j5vpgpi47ci";
-      name = "plasma-remotecontrollers-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/plasma-pa-5.25.0.tar.xz";
+      sha256 = "0shp4y08ry8ql02akdmwzzn7yaiddbhsp3h2jqmh401q14n374m8";
+      name = "plasma-pa-5.25.0.tar.xz";
     };
   };
   plasma-sdk = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/plasma-sdk-5.24.90.tar.xz";
-      sha256 = "195jqww4nxvv20gfp2d7amrnb8l0dfwvkqyllrraswjk8dr051vb";
-      name = "plasma-sdk-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/plasma-sdk-5.25.0.tar.xz";
+      sha256 = "0z72gyxp5ddcn9ilyflp781a60vgpck3l91prxaphhgn3js0al9r";
+      name = "plasma-sdk-5.25.0.tar.xz";
     };
   };
   plasma-systemmonitor = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/plasma-systemmonitor-5.24.90.tar.xz";
-      sha256 = "1iy0sz53fqpzmdxf58yz2kd0ba4sxlxbl72kk9qwsm57dj04zl9a";
-      name = "plasma-systemmonitor-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/plasma-systemmonitor-5.25.0.tar.xz";
+      sha256 = "131hzqhhc4a0531p2xjabcbjp9cgkzir2sxvx8mb7xa5i213qjfr";
+      name = "plasma-systemmonitor-5.25.0.tar.xz";
     };
   };
   plasma-tests = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/plasma-tests-5.24.90.tar.xz";
-      sha256 = "0s1h7dyhyrsc8aipvhpgmbsn3dkk0d36cxhapnxv7cmr6wkfdal2";
-      name = "plasma-tests-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/plasma-tests-5.25.0.tar.xz";
+      sha256 = "1cgkfg1psnl74h2v5napv4fzxa7d997d8zzkkpy5sg89isxidcjq";
+      name = "plasma-tests-5.25.0.tar.xz";
     };
   };
   plasma-thunderbolt = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/plasma-thunderbolt-5.24.90.tar.xz";
-      sha256 = "0kz0mx3c3q3g89znn60s7b9834k6ihk96nyxs7d5fv6p5z6433qp";
-      name = "plasma-thunderbolt-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/plasma-thunderbolt-5.25.0.tar.xz";
+      sha256 = "04h1rmc4ha62sgljs1gy4kafip611rd54sx6siagz5wicjq0fahi";
+      name = "plasma-thunderbolt-5.25.0.tar.xz";
     };
   };
   plasma-vault = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/plasma-vault-5.24.90.tar.xz";
-      sha256 = "0qxnk0hgbmpiz3x0qcyx9zhmyjggnk2y7bjlknlwchig2fla735j";
-      name = "plasma-vault-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/plasma-vault-5.25.0.tar.xz";
+      sha256 = "1afqvnfbznazbyik8m1sj04a2qfihvhjn7pv1kbpzj83yca00zvq";
+      name = "plasma-vault-5.25.0.tar.xz";
     };
   };
   plasma-workspace = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/plasma-workspace-5.24.90.tar.xz";
-      sha256 = "1na60bn4xkjh2pa5yr6qgl5lgv73vvkf585kxbng0s07q9k17wki";
-      name = "plasma-workspace-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/plasma-workspace-5.25.0.tar.xz";
+      sha256 = "1hbv0w6vkqdrr3dr3cndg8c049x9fpxg9siw2ggbxz30kvc64m2n";
+      name = "plasma-workspace-5.25.0.tar.xz";
     };
   };
   plasma-workspace-wallpapers = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/plasma-workspace-wallpapers-5.24.90.tar.xz";
-      sha256 = "1grphcv2d5qp2k6bqd5b5ihmbkvzsi31b9dpxqvkf24hj0axkvbf";
-      name = "plasma-workspace-wallpapers-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/plasma-workspace-wallpapers-5.25.0.tar.xz";
+      sha256 = "0lvqf53a4cy3vzm2kmxwnjlrvhfdb7s9vqq1x3cmagaq9d6zkb70";
+      name = "plasma-workspace-wallpapers-5.25.0.tar.xz";
     };
   };
   plymouth-kcm = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/plymouth-kcm-5.24.90.tar.xz";
-      sha256 = "1sgz4n6f2p3qg9dk8virznx0p2ksb6ryp9l0zx6yma1msxpkwfbc";
-      name = "plymouth-kcm-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/plymouth-kcm-5.25.0.tar.xz";
+      sha256 = "0h6qrqz2mvb0b1x5z74a8knh7dr8g5lwz8dzwypbsa7ahfj877x5";
+      name = "plymouth-kcm-5.25.0.tar.xz";
     };
   };
   polkit-kde-agent = {
-    version = "1-5.24.90";
+    version = "1-5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/polkit-kde-agent-1-5.24.90.tar.xz";
-      sha256 = "0i9h600yd5p2myhm3mqjvg9xgh2j733rdhh2z8p914fah97y4j6a";
-      name = "polkit-kde-agent-1-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/polkit-kde-agent-1-5.25.0.tar.xz";
+      sha256 = "0ph3i46xn2273anhbszxjn51rkngsmy588ayhjqx0a19wmfw7qk9";
+      name = "polkit-kde-agent-1-5.25.0.tar.xz";
     };
   };
   powerdevil = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/powerdevil-5.24.90.tar.xz";
-      sha256 = "1g4b0b047yayri7s3dyc4mxnz14ijy3r3wp94rp17z0hqqcyhj18";
-      name = "powerdevil-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/powerdevil-5.25.0.tar.xz";
+      sha256 = "1fqgnc5l2vxf310i41l4ggcjwjq1jp8c4wngfb8jl3nn6lqkmdki";
+      name = "powerdevil-5.25.0.tar.xz";
     };
   };
   qqc2-breeze-style = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/qqc2-breeze-style-5.24.90.tar.xz";
-      sha256 = "0i203am7z5ldg90011q794s5mvkz6d82klrs3xdzn4vlxr4jf2h7";
-      name = "qqc2-breeze-style-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/qqc2-breeze-style-5.25.0.tar.xz";
+      sha256 = "0jw2zk9rrfdb3g983c85c4q539277p0cl2y165zb63p2hrcy44cz";
+      name = "qqc2-breeze-style-5.25.0.tar.xz";
     };
   };
   sddm-kcm = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/sddm-kcm-5.24.90.tar.xz";
-      sha256 = "1qs55yg19l2y7yw0kcpvbvv7l2n3a10rc4nki1h7r7j31pmsy3gq";
-      name = "sddm-kcm-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/sddm-kcm-5.25.0.tar.xz";
+      sha256 = "0mj101qsmp3405ir6qnkfc8gm6f3vzy0gdg6zv465mh8fs8yvcf4";
+      name = "sddm-kcm-5.25.0.tar.xz";
     };
   };
   systemsettings = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/systemsettings-5.24.90.tar.xz";
-      sha256 = "17k37x3xzq5l54bd0r1khd8rc7qlrgqkvvqmxjhir9c3pyh5vi83";
-      name = "systemsettings-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/systemsettings-5.25.0.tar.xz";
+      sha256 = "1a3x0gig7ixk52hqa7jr85l7xypj8rjaashk8xnq9zmvxlk6idng";
+      name = "systemsettings-5.25.0.tar.xz";
     };
   };
   xdg-desktop-portal-kde = {
-    version = "5.24.90";
+    version = "5.25.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.24.90/xdg-desktop-portal-kde-5.24.90.tar.xz";
-      sha256 = "1ivwdgpcxzcns901jp4kkgm2rl32zh9wsrfm4czcwbwykhizkijg";
-      name = "xdg-desktop-portal-kde-5.24.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.0/xdg-desktop-portal-kde-5.25.0.tar.xz";
+      sha256 = "1632pglnz8yv86sgrmmr8zv3h38mw8bk21cshw63bbcfvxmvl88m";
+      name = "xdg-desktop-portal-kde-5.25.0.tar.xz";
     };
   };
 }
