From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] plasma5: 5.20.5 -> 5.20.90
Date: Fri, 22 Jan 2021 20:40:00 +0000
Message-ID: <110536.patch.5208d8953df1@nixpkgs.nixlore.dev>
In-Reply-To: <110536@nixpkgs.nixlore.dev>
References: <110536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110536/commits/5208d8953df1984041c45da2bbbcde617dbbbdb5
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Yaroslav Bolyukin <iam@lach.pw>
---
 pkgs/desktops/plasma-5/fetch.sh |   2 +-
 pkgs/desktops/plasma-5/srcs.nix | 416 +++++++++++++++++---------------
 2 files changed, 221 insertions(+), 197 deletions(-)

diff --git a/pkgs/desktops/plasma-5/fetch.sh b/pkgs/desktops/plasma-5/fetch.sh
index 43ea2d692818..e6f0d185fc86 100644
--- a/pkgs/desktops/plasma-5/fetch.sh
+++ b/pkgs/desktops/plasma-5/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/plasma/5.20.5/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/unstable/plasma/5.20.90/ -A '*.tar.xz' )
diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
index cfd7e5733993..6aa0b4a6dfe0 100644
--- a/pkgs/desktops/plasma-5/srcs.nix
+++ b/pkgs/desktops/plasma-5/srcs.nix
@@ -4,395 +4,419 @@
 
 {
   bluedevil = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/bluedevil-5.20.5.tar.xz";
-      sha256 = "0bpbvfd6m3ddax484p33a1chvf9mf2mi61cli0vacsan7j84xpmk";
-      name = "bluedevil-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/bluedevil-5.20.90.tar.xz";
+      sha256 = "0fqnwkg666kqai9wb8rprjbpf4fd2rirl9p14249z635y37nxigx";
+      name = "bluedevil-5.20.90.tar.xz";
     };
   };
   breeze = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/breeze-5.20.5.tar.xz";
-      sha256 = "01zm5hcal6flihd89wn70zi363cmcglfvnc2q6x97lq89silaf6l";
-      name = "breeze-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/breeze-5.20.90.tar.xz";
+      sha256 = "1f14kl70yzpcirgcc9absp15hkkcs1md49hj8zd8cyqfy2va9ppp";
+      name = "breeze-5.20.90.tar.xz";
     };
   };
   breeze-grub = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/breeze-grub-5.20.5.tar.xz";
-      sha256 = "17g2jac96sj6pfacmyi6vvn74lfi9yhmigprcm2pwqg9z093n1m2";
-      name = "breeze-grub-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/breeze-grub-5.20.90.tar.xz";
+      sha256 = "1sy4245bhsr0gvdj75d1v7gahsmiz6p5jviai77m4c2vshh8s1g8";
+      name = "breeze-grub-5.20.90.tar.xz";
     };
   };
   breeze-gtk = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/breeze-gtk-5.20.5.tar.xz";
-      sha256 = "1jknfswjcd4abbf249i3gclip4m4v8bp9b5x050zafyjkdcwxd5l";
-      name = "breeze-gtk-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/breeze-gtk-5.20.90.tar.xz";
+      sha256 = "14khgqgp7j14y1l1pxpmp6n39jzzyn5ma76m8xn901hqv9638c63";
+      name = "breeze-gtk-5.20.90.tar.xz";
     };
   };
   breeze-plymouth = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/breeze-plymouth-5.20.5.tar.xz";
-      sha256 = "0yiqqwms0qrnbxqb8nwmgssrp1f92jwjg8rfzapaq5jxdycl1d9m";
-      name = "breeze-plymouth-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/breeze-plymouth-5.20.90.tar.xz";
+      sha256 = "0r5yvlmwm3dxz140npk93b45rmy4vhhip1sy7xcm89q03v4y1j8r";
+      name = "breeze-plymouth-5.20.90.tar.xz";
     };
   };
   discover = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/discover-5.20.5.tar.xz";
-      sha256 = "08dmc8rvbfi1zyk9if588h6948xqcqm9jxdp26q84mzq517x9fn5";
-      name = "discover-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/discover-5.20.90.tar.xz";
+      sha256 = "01apxnlkk6hzwx23k334jj6qnpdywp7bymrmh55pf61hn7rj7n25";
+      name = "discover-5.20.90.tar.xz";
     };
   };
   drkonqi = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/drkonqi-5.20.5.tar.xz";
-      sha256 = "1rl212qmmikbnkyryibpp6gxh4jpklynhgr45ym5gcn3903i3vh9";
-      name = "drkonqi-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/drkonqi-5.20.90.tar.xz";
+      sha256 = "0ksz1z6p3axq70z252gkwa70kvg200hyw6sn18mha2h6g9hw46gw";
+      name = "drkonqi-5.20.90.tar.xz";
     };
   };
   kactivitymanagerd = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/kactivitymanagerd-5.20.5.tar.xz";
-      sha256 = "1jzss3waq8jjzbs3rrxxk9dmr974pj5ryw4rdj8bpkc451wc4068";
-      name = "kactivitymanagerd-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/kactivitymanagerd-5.20.90.tar.xz";
+      sha256 = "00d7m71z5jgbbmsgyhawsqp8fzsqa062z1dmhvx0jjkdvrgvc04s";
+      name = "kactivitymanagerd-5.20.90.tar.xz";
     };
   };
   kde-cli-tools = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/kde-cli-tools-5.20.5.tar.xz";
-      sha256 = "0z32fwc9l8c3xfy1l7v0i26ay8icnxqwrnxz6h8qgjlv6p8b4h04";
-      name = "kde-cli-tools-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/kde-cli-tools-5.20.90.tar.xz";
+      sha256 = "1syq034ikyhc3bhqx946jw71j7bngkppg3i9swlr7w19pb68g4nv";
+      name = "kde-cli-tools-5.20.90.tar.xz";
     };
   };
   kdecoration = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/kdecoration-5.20.5.tar.xz";
-      sha256 = "1kc166f2gqgspsnvxyk8k3k3mmd1ndhgr1dyjzknqdys32dkm5vf";
-      name = "kdecoration-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/kdecoration-5.20.90.tar.xz";
+      sha256 = "144wby86zbz3npbk7m3zf18aap05spxv79wn2vddb6n1d7722ryb";
+      name = "kdecoration-5.20.90.tar.xz";
     };
   };
   kde-gtk-config = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/kde-gtk-config-5.20.5.tar.xz";
-      sha256 = "1f3fvr201wr7jdh1hg8ff7yis7hnv7653hvx0531hx1x2hfdva1r";
-      name = "kde-gtk-config-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/kde-gtk-config-5.20.90.tar.xz";
+      sha256 = "1qan8d9ird6svp8c8l7x01ssx76ckmyq5wdwvlsp94kbm8590gsj";
+      name = "kde-gtk-config-5.20.90.tar.xz";
     };
   };
   kdeplasma-addons = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/kdeplasma-addons-5.20.5.tar.xz";
-      sha256 = "1sypmn72fp6l57px3pq9ivzj2r2l3k9vy5006idnfgblzahvpi2n";
-      name = "kdeplasma-addons-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/kdeplasma-addons-5.20.90.tar.xz";
+      sha256 = "0vjw0750fkigvzrdbzl4zdjbyvrb0q5lxzywkhz38qwrs60k3hyi";
+      name = "kdeplasma-addons-5.20.90.tar.xz";
     };
   };
   kgamma5 = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/kgamma5-5.20.5.tar.xz";
-      sha256 = "1gy0pgsk3xi129y8h78lcif60ajs3y5fxzj1pl7mn6g72f7mwxld";
-      name = "kgamma5-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/kgamma5-5.20.90.tar.xz";
+      sha256 = "0060g40lxzycww1kh18qncygbxgf66vva10yqr1ibhkip806jcm8";
+      name = "kgamma5-5.20.90.tar.xz";
     };
   };
   khotkeys = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/khotkeys-5.20.5.tar.xz";
-      sha256 = "1iw8rxdl9q45jqsnmqdm1lkymzkyxkrfgch51kxfj34vd4mi66h8";
-      name = "khotkeys-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/khotkeys-5.20.90.tar.xz";
+      sha256 = "1clbbzrj0ixz8xzjnd2agmjmxvs6r61kgykfk9ihagnv6varbffq";
+      name = "khotkeys-5.20.90.tar.xz";
     };
   };
   kinfocenter = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/kinfocenter-5.20.5.tar.xz";
-      sha256 = "0k3vvfwrfwmmicw8p81fpqljvmj3n8342avavc49ajmnygls7ssm";
-      name = "kinfocenter-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/kinfocenter-5.20.90.tar.xz";
+      sha256 = "1k4r8aia60g5mki2490c9xrlnqgvibdnyk1lpcmin8r474yg2b15";
+      name = "kinfocenter-5.20.90.tar.xz";
     };
   };
   kmenuedit = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/kmenuedit-5.20.5.tar.xz";
-      sha256 = "0apmhglw74ppps52fhspjdsiy19b219lf68aj8jlpiiqcn80mggf";
-      name = "kmenuedit-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/kmenuedit-5.20.90.tar.xz";
+      sha256 = "0jq9hjjmpg47ca675rnss3sagvxgxwpr525nngp8ivc7aa154wmf";
+      name = "kmenuedit-5.20.90.tar.xz";
     };
   };
   kscreen = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/kscreen-5.20.5.tar.xz";
-      sha256 = "1njjkrdgdd6g8avf7ik9fd7j9g4zdbjghli7svcfz2z8h6na626y";
-      name = "kscreen-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/kscreen-5.20.90.tar.xz";
+      sha256 = "1rlvgxyly3s2g1iplqqz5irj9987y4gd6jbngrap1mc47kdbvr3a";
+      name = "kscreen-5.20.90.tar.xz";
     };
   };
   kscreenlocker = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/kscreenlocker-5.20.5.tar.xz";
-      sha256 = "07y0lhwh4pc5rsdfr5yqb645v37ya97vh3dmy2riw9908hiyybw0";
-      name = "kscreenlocker-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/kscreenlocker-5.20.90.tar.xz";
+      sha256 = "1hxllh1fg87gq6wa8lwawvakwxvbhlj2lmk9mlqg41hwh48g24ah";
+      name = "kscreenlocker-5.20.90.tar.xz";
     };
   };
   ksshaskpass = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/ksshaskpass-5.20.5.tar.xz";
-      sha256 = "1xk55ampbrz56pl739m6r150qcsjq0nw2sxxkpqykgwjh275y4ry";
-      name = "ksshaskpass-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/ksshaskpass-5.20.90.tar.xz";
+      sha256 = "1zia38ji2mcrv79l4wda38d3cvhipnsnj12j2s1c1l3bmz93n2q1";
+      name = "ksshaskpass-5.20.90.tar.xz";
     };
   };
   ksysguard = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/ksysguard-5.20.5.tar.xz";
-      sha256 = "0ddb3m6rygjisv31bc722vxzyb2q14940szfzijcv48z5ixj5x9j";
-      name = "ksysguard-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/ksysguard-5.20.90.tar.xz";
+      sha256 = "07xsiqfqa5fbkf6x4bwrj2rmd3n7qfp1zf6gq1is05gi43zdki8q";
+      name = "ksysguard-5.20.90.tar.xz";
     };
   };
   kwallet-pam = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/kwallet-pam-5.20.5.tar.xz";
-      sha256 = "1wn1zm8bfxxsjvx4rbds60v9ckizj55znpq477vnzrh2xfx13rjk";
-      name = "kwallet-pam-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/kwallet-pam-5.20.90.tar.xz";
+      sha256 = "1zccrj4c8ay78r251v454zd10a7zg0lbxrpl47g4fcvclby29d2k";
+      name = "kwallet-pam-5.20.90.tar.xz";
     };
   };
   kwayland-integration = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/kwayland-integration-5.20.5.tar.xz";
-      sha256 = "0rqzq851apw1p4c7salk7rcygjdw7ra0x95xw57vh68w19kn9wrk";
-      name = "kwayland-integration-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/kwayland-integration-5.20.90.tar.xz";
+      sha256 = "0nl50i5wvz1rigfmzhladzjdskvs1snmx1hzhxb83ab8yn35jhsf";
+      name = "kwayland-integration-5.20.90.tar.xz";
     };
   };
   kwayland-server = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/kwayland-server-5.20.5.tar.xz";
-      sha256 = "0ajxjj2cbrg6rpry3r48q3zhxxkr09498j5in0v1jwijp83n9wz0";
-      name = "kwayland-server-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/kwayland-server-5.20.90.tar.xz";
+      sha256 = "0fmrcm35cnqk2hxs03smmp4gk3a7xa1ldizj34897lxdp10rbvrq";
+      name = "kwayland-server-5.20.90.tar.xz";
     };
   };
   kwin = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/kwin-5.20.5.tar.xz";
-      sha256 = "0kiq46gdvfv2811125kw1ncnk1pmpnqkvrz7p3lry72sjd1ja57c";
-      name = "kwin-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/kwin-5.20.90.tar.xz";
+      sha256 = "0py0xz1j8npq8iwcf3lks8xj16lj8kib7r1cij3q7ayx7l58inka";
+      name = "kwin-5.20.90.tar.xz";
     };
   };
   kwrited = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/kwrited-5.20.5.tar.xz";
-      sha256 = "1h0vbb0bz4r26g4yf88jfzkbi8xbyf44c2y9nmlrmr5lws4bpcmz";
-      name = "kwrited-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/kwrited-5.20.90.tar.xz";
+      sha256 = "0s952ib7j8pq5rhvwsxqz5yvizvfvihb45xn0rrd2x7nv7zi70qp";
+      name = "kwrited-5.20.90.tar.xz";
     };
   };
   libkscreen = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/libkscreen-5.20.5.tar.xz";
-      sha256 = "0641kk7s4xy5y94rn6xzjnrp4sbl7yn9w9qzlw4925858pgrr9qv";
-      name = "libkscreen-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/libkscreen-5.20.90.tar.xz";
+      sha256 = "06pfcaa5lylbsrdr7k14z0cf4idn90xwvqwglyq2m5gvhiqjv346";
+      name = "libkscreen-5.20.90.tar.xz";
     };
   };
   libksysguard = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/libksysguard-5.20.5.tar.xz";
-      sha256 = "0v2x7sl5gg8a9i1cwx8prv03pcls4q3wfxxs5qs6g5ami1f679d8";
-      name = "libksysguard-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/libksysguard-5.20.90.tar.xz";
+      sha256 = "0dmbr138jjpliasrglcs6kjalaix5q60m9jm23q046cgqb928d6l";
+      name = "libksysguard-5.20.90.tar.xz";
     };
   };
   milou = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/milou-5.20.5.tar.xz";
-      sha256 = "1hmpdj2zi6nidm6058a6kjgzij8qy9xihv20hi2dhk0f8ys42k3h";
-      name = "milou-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/milou-5.20.90.tar.xz";
+      sha256 = "1msjy4315503q0vsbfbj2x9raqxsg0sq2iy7zshsnbg6i8bnqvjh";
+      name = "milou-5.20.90.tar.xz";
     };
   };
   oxygen = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/oxygen-5.20.5.tar.xz";
-      sha256 = "166jk8ix0dnv92svymaxjwbc08k6q8nag9xr2dc033x5lr2l59qr";
-      name = "oxygen-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/oxygen-5.20.90.tar.xz";
+      sha256 = "12vnjdv14065p737plzly0921sww53lj5haa2bvd53nnxwf06ikc";
+      name = "oxygen-5.20.90.tar.xz";
     };
   };
   plasma-browser-integration = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/plasma-browser-integration-5.20.5.tar.xz";
-      sha256 = "03zzmzdlc5a3nrx6izb66s7l3cmangkfjda2mf17g2097rrnb9n2";
-      name = "plasma-browser-integration-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/plasma-browser-integration-5.20.90.tar.xz";
+      sha256 = "0l8dh06b83b98hprs0lw6n71649v0lnmgid4kdxmng415g4jizd1";
+      name = "plasma-browser-integration-5.20.90.tar.xz";
     };
   };
   plasma-desktop = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/plasma-desktop-5.20.5.tar.xz";
-      sha256 = "1fc74zgxkp65pj8p58prd5rq7nqspjfcgr70say2imagyj9nwrdx";
-      name = "plasma-desktop-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/plasma-desktop-5.20.90.tar.xz";
+      sha256 = "1a53z21k544zrn68n2m8rfdh32zpnbk1sb51a92i90z6mplmcg31";
+      name = "plasma-desktop-5.20.90.tar.xz";
     };
   };
   plasma-disks = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/plasma-disks-5.20.5.tar.xz";
-      sha256 = "0bcwf3g2vy2gf0igg0dyl9x5qc0xx0d5z05n4mi7asg5acl596r1";
-      name = "plasma-disks-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/plasma-disks-5.20.90.tar.xz";
+      sha256 = "0lklfwqg1iiya3zdn6i5ffqww1gpydygnvvlq3r6nlyfgk7zkv5a";
+      name = "plasma-disks-5.20.90.tar.xz";
+    };
+  };
+  plasma-firewall = {
+    version = "5.20.90";
+    src = fetchurl {
+      url = "${mirror}/unstable/plasma/5.20.90/plasma-firewall-5.20.90.tar.xz";
+      sha256 = "09z5fapd6azikh3zw361rgy77dlbvzhiq48b8rfx7bg05krgmjmk";
+      name = "plasma-firewall-5.20.90.tar.xz";
     };
   };
   plasma-integration = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/plasma-integration-5.20.5.tar.xz";
-      sha256 = "1wydjnmryf2kvfgg6m9kafa5waimccqr531qrq3nisdjc5p1w9x8";
-      name = "plasma-integration-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/plasma-integration-5.20.90.tar.xz";
+      sha256 = "1x58z1kify5m7j6y2xx409qdla7gi5bhj3dw6nphijc0cqi61msx";
+      name = "plasma-integration-5.20.90.tar.xz";
     };
   };
   plasma-nano = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/plasma-nano-5.20.5.tar.xz";
-      sha256 = "0h276i1dxbiziw258wf6az9mnysp3xxfh7nlxv0g2w1vfnhm23v5";
-      name = "plasma-nano-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/plasma-nano-5.20.90.tar.xz";
+      sha256 = "148jrhrf2zw4328i8rdbhpvjiivfcqwgkw6217h7sfpp6jz30y81";
+      name = "plasma-nano-5.20.90.tar.xz";
     };
   };
   plasma-nm = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/plasma-nm-5.20.5.tar.xz";
-      sha256 = "060f32adr0wlv2bs9swjyxcil7n74cnk48j8b8984wwhk6zz53a6";
-      name = "plasma-nm-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/plasma-nm-5.20.90.tar.xz";
+      sha256 = "0mgjahczf7g6xxba2c3h0h6p4121pa0mvb8xyq4d85y39gp8ljz7";
+      name = "plasma-nm-5.20.90.tar.xz";
     };
   };
   plasma-pa = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/plasma-pa-5.20.5.tar.xz";
-      sha256 = "0xvkbrz3290xxfvv1rqqv7w57j3gdng8m2jyjj1j6dmaackl512d";
-      name = "plasma-pa-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/plasma-pa-5.20.90.tar.xz";
+      sha256 = "04pcssh569yb2j3af9jgnaipwr1bggy407v5x2xc4ax8n61cpzal";
+      name = "plasma-pa-5.20.90.tar.xz";
     };
   };
   plasma-phone-components = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/plasma-phone-components-5.20.5.tar.xz";
-      sha256 = "14h790b2jfs2j2lvv3dwqm20v3nlvah2909g4mhm9kwfdsmgnjms";
-      name = "plasma-phone-components-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/plasma-phone-components-5.20.90.tar.xz";
+      sha256 = "0nnbyvsrmnmgsbryap38c3vz5xb93pc9mdbyxjv08h07x433k2as";
+      name = "plasma-phone-components-5.20.90.tar.xz";
     };
   };
   plasma-sdk = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/plasma-sdk-5.20.5.tar.xz";
-      sha256 = "13cqn700nadqgmn54sy8qbf7waqkgvhzndh73jvmhb0z699z4s6y";
-      name = "plasma-sdk-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/plasma-sdk-5.20.90.tar.xz";
+      sha256 = "1j2i1krk4w392skx29hsm2jccqnfrvjx5mnax42066bbjs4gnz10";
+      name = "plasma-sdk-5.20.90.tar.xz";
+    };
+  };
+  plasma-systemmonitor = {
+    version = "5.20.90";
+    src = fetchurl {
+      url = "${mirror}/unstable/plasma/5.20.90/plasma-systemmonitor-5.20.90.tar.xz";
+      sha256 = "10vlmakpbwx1vcgdnb0dfhjladizr047dr9jbryj7nwc21j5ljn3";
+      name = "plasma-systemmonitor-5.20.90.tar.xz";
     };
   };
   plasma-tests = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/plasma-tests-5.20.5.tar.xz";
-      sha256 = "0h6wccqp46s3i8dqc6rrh68l8fk662yvz0fdscqv295g1zwhb45j";
-      name = "plasma-tests-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/plasma-tests-5.20.90.tar.xz";
+      sha256 = "1p07h5qbb4hrk770kg4n9zpx2yxml5xbk3a0r2zw13awjwrnphzz";
+      name = "plasma-tests-5.20.90.tar.xz";
     };
   };
   plasma-thunderbolt = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/plasma-thunderbolt-5.20.5.tar.xz";
-      sha256 = "06l5zpgn5zmid0rkp8lx228nw72nd991s2cg29yg2h51zyvff4v0";
-      name = "plasma-thunderbolt-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/plasma-thunderbolt-5.20.90.tar.xz";
+      sha256 = "0jybgq2k45azni0csg2qijxz4zagv5j66vvwslncy2rwwapcdzs1";
+      name = "plasma-thunderbolt-5.20.90.tar.xz";
     };
   };
   plasma-vault = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/plasma-vault-5.20.5.tar.xz";
-      sha256 = "0b9jnzx5040sgzqsnzjz61sxnlsmbqfsk8mvqclgqphgiqsbcnm2";
-      name = "plasma-vault-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/plasma-vault-5.20.90.tar.xz";
+      sha256 = "0y7czrfpwja5px4lmvrjh1p5xngwbavhpk4g6h2vb4gzshz338kq";
+      name = "plasma-vault-5.20.90.tar.xz";
     };
   };
   plasma-workspace = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/plasma-workspace-5.20.5.tar.xz";
-      sha256 = "0966nqyqs7hb7fp3a3jxhm64iqwbafd29sbagigx9d7gj8qg8zim";
-      name = "plasma-workspace-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/plasma-workspace-5.20.90.tar.xz";
+      sha256 = "064qlf1jvrw9svh7sjab06vlip9x6vzv8a4rh40b09d235ci2ihb";
+      name = "plasma-workspace-5.20.90.tar.xz";
     };
   };
   plasma-workspace-wallpapers = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/plasma-workspace-wallpapers-5.20.5.tar.xz";
-      sha256 = "03z7pcba8kkmb70dn7gsqldxgb8lky6qw040p5ik1j07516xm6z3";
-      name = "plasma-workspace-wallpapers-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/plasma-workspace-wallpapers-5.20.90.tar.xz";
+      sha256 = "171jcdlr1zpnagqghix1m08r9jwq738mcxlzh9c4fxh122x34hk4";
+      name = "plasma-workspace-wallpapers-5.20.90.tar.xz";
     };
   };
   plymouth-kcm = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/plymouth-kcm-5.20.5.tar.xz";
-      sha256 = "0lwir088h3mjdxc6zzbd74g7alfnsrhf7m0p7ma6prncdj25pcyz";
-      name = "plymouth-kcm-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/plymouth-kcm-5.20.90.tar.xz";
+      sha256 = "1aj7w2k1m5901c7m6jsbsr041ydwgl6k630gxhva1s3p7g94mp9n";
+      name = "plymouth-kcm-5.20.90.tar.xz";
     };
   };
   polkit-kde-agent = {
-    version = "1-5.20.5";
+    version = "1-5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/polkit-kde-agent-1-5.20.5.tar.xz";
-      sha256 = "1rkvnci93xvxga6cvw99aaivkn8897kyqdw7p9hmk09qvg2qb92v";
-      name = "polkit-kde-agent-1-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/polkit-kde-agent-1-5.20.90.tar.xz";
+      sha256 = "0q4gy13gan68kv9fw81pv4k3x9cwx1zl8d0szrdcsjf99fc00y9d";
+      name = "polkit-kde-agent-1-5.20.90.tar.xz";
     };
   };
   powerdevil = {
-    version = "5.20.5";
+    version = "5.20.90";
+    src = fetchurl {
+      url = "${mirror}/unstable/plasma/5.20.90/powerdevil-5.20.90.tar.xz";
+      sha256 = "0dihcn6qyzclywnm38wj57mbwsr8cp861nj676lzwi7ijdw34y4q";
+      name = "powerdevil-5.20.90.tar.xz";
+    };
+  };
+  qqc2-breeze-style = {
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/powerdevil-5.20.5.tar.xz";
-      sha256 = "1w3figagjxmrbc7hs81bllfkpq6f9mn4mwj7zjzxjf7d5fkmryrj";
-      name = "powerdevil-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/qqc2-breeze-style-5.20.90.tar.xz";
+      sha256 = "0zm9cmw5hh47f3l0kv77zqcph610irh80ayqpj4was0jmng2v47n";
+      name = "qqc2-breeze-style-5.20.90.tar.xz";
     };
   };
   sddm-kcm = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/sddm-kcm-5.20.5.tar.xz";
-      sha256 = "1zw9y6knrx848f529m45iszr0xplr9lnck242ddmzj3x7qz0x1az";
-      name = "sddm-kcm-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/sddm-kcm-5.20.90.tar.xz";
+      sha256 = "04cm6kaww8nmbvbj6xgfhbv076kjf8hy0acwhn4dbr20d3j8sixr";
+      name = "sddm-kcm-5.20.90.tar.xz";
     };
   };
   systemsettings = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/systemsettings-5.20.5.tar.xz";
-      sha256 = "1b1j9hl9nzd4qqs255yd3svsb492w8i6l6ccihllwzqwkb1kpq5j";
-      name = "systemsettings-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/systemsettings-5.20.90.tar.xz";
+      sha256 = "1hjs4adrh6kpc4d537268fln27ah47gp9ksbaivppnx9qy884hr7";
+      name = "systemsettings-5.20.90.tar.xz";
     };
   };
   xdg-desktop-portal-kde = {
-    version = "5.20.5";
+    version = "5.20.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.20.5/xdg-desktop-portal-kde-5.20.5.tar.xz";
-      sha256 = "07g70517p89araa305if2xgwpfd7sdbknl880hqn2mqaqd9m83gl";
-      name = "xdg-desktop-portal-kde-5.20.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.20.90/xdg-desktop-portal-kde-5.20.90.tar.xz";
+      sha256 = "1l1vphw5crysr912fp4nf6g1jmzbyvdkv04b4735lr0i4chk1ja0";
+      name = "xdg-desktop-portal-kde-5.20.90.tar.xz";
     };
   };
 }
