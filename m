From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/22] plasma5: 5.21.5 -> 5.22.0
Date: Fri, 18 Jun 2021 18:43:32 +0000
Message-ID: <127389.patch.2125714e4724@nixpkgs.nixlore.dev>
In-Reply-To: <127389@nixpkgs.nixlore.dev>
References: <127389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127389/commits/2125714e47245426e9828f3041ea144a762d9cb1
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Yaroslav Bolyukin <iam@lach.pw>
---
 pkgs/desktops/plasma-5/fetch.sh |   2 +-
 pkgs/desktops/plasma-5/srcs.nix | 426 ++++++++++++++++----------------
 2 files changed, 218 insertions(+), 210 deletions(-)

diff --git a/pkgs/desktops/plasma-5/fetch.sh b/pkgs/desktops/plasma-5/fetch.sh
index f281e11544d2..8877cceddbcd 100644
--- a/pkgs/desktops/plasma-5/fetch.sh
+++ b/pkgs/desktops/plasma-5/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/plasma/5.21.5/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/plasma/5.22.0/ -A '*.tar.xz' )
diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
index 90d70bb8a708..1fd19d103340 100644
--- a/pkgs/desktops/plasma-5/srcs.nix
+++ b/pkgs/desktops/plasma-5/srcs.nix
@@ -4,419 +4,427 @@
 
 {
   bluedevil = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/bluedevil-5.21.5.tar.xz";
-      sha256 = "12b23xr919lb9hjy0rd9hbcz0x0im2i879affdyjxz4px53kgc16";
-      name = "bluedevil-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/bluedevil-5.22.0.tar.xz";
+      sha256 = "0fnza3scslhr4y7fi6bmhqjvmqblds9svcm4x9p9d4n2ncy5lxyc";
+      name = "bluedevil-5.22.0.tar.xz";
     };
   };
   breeze = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/breeze-5.21.5.tar.xz";
-      sha256 = "034qfnqfhmvszjd4rc41av61qfk60bh5hlzq2r8w8lbxvaawcx4p";
-      name = "breeze-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/breeze-5.22.0.tar.xz";
+      sha256 = "1vwn5w7syi69f6v5nhvc1kh54yj4i76hj22ldzxprzmspw02sg8v";
+      name = "breeze-5.22.0.tar.xz";
     };
   };
   breeze-grub = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/breeze-grub-5.21.5.tar.xz";
-      sha256 = "1vqdq2kxzyrdy31c2xjp200b40892mvgzmlp7ndc9yp3zj6cj9z7";
-      name = "breeze-grub-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/breeze-grub-5.22.0.tar.xz";
+      sha256 = "1hzdhn3ylsp2gn9z7dlf6prsxrzwf3fqirm8cwr2vq82siwa4402";
+      name = "breeze-grub-5.22.0.tar.xz";
     };
   };
   breeze-gtk = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/breeze-gtk-5.21.5.tar.xz";
-      sha256 = "06f7y19xrn9lr7ra5fszhs69dkpdna7sn0apwl6xyivl4cphbaqg";
-      name = "breeze-gtk-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/breeze-gtk-5.22.0.tar.xz";
+      sha256 = "03v159m7wz7dmcwdwxfbwyqg24kl3zy39synk95nz15kghnzkq9c";
+      name = "breeze-gtk-5.22.0.tar.xz";
     };
   };
   breeze-plymouth = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/breeze-plymouth-5.21.5.tar.xz";
-      sha256 = "0rjbbvmngy4m073z9dyy59cdcvkjbxlqg55n19k8m0f6k0r2ibgk";
-      name = "breeze-plymouth-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/breeze-plymouth-5.22.0.tar.xz";
+      sha256 = "18cx829hpnpyb03j7a82jigh78pxjky7zz1rf71p85lz8cn3pvpi";
+      name = "breeze-plymouth-5.22.0.tar.xz";
     };
   };
   discover = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/discover-5.21.5.tar.xz";
-      sha256 = "112g5xigfpazkh5m8pvd8dhiq44g1vnx7md4789pp6axl88dbf19";
-      name = "discover-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/discover-5.22.0.tar.xz";
+      sha256 = "04m8hrqz40cijqjhlqdk00n32a48gjzm8rm3m56n0p7ksbwx61d6";
+      name = "discover-5.22.0.tar.xz";
     };
   };
   drkonqi = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/drkonqi-5.21.5.tar.xz";
-      sha256 = "1bn69i964467k3967934wkkypkzchdmnkxk5nqxs6md835sfb5a0";
-      name = "drkonqi-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/drkonqi-5.22.0.tar.xz";
+      sha256 = "10r805k7lzd8hds3fls8x3qcic3gfjqmwmz2s2l7l2p5gk1fb8mk";
+      name = "drkonqi-5.22.0.tar.xz";
     };
   };
   kactivitymanagerd = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/kactivitymanagerd-5.21.5.tar.xz";
-      sha256 = "1j7hkqlbhiq3hc2yb250x7zdidi4wndpnbm0x9aqrmi7mr63kdbp";
-      name = "kactivitymanagerd-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/kactivitymanagerd-5.22.0.tar.xz";
+      sha256 = "0l19zhnwc63kk499h4c4mykhh3jcvxxl2c0i39z4psc641wjp25q";
+      name = "kactivitymanagerd-5.22.0.tar.xz";
     };
   };
   kde-cli-tools = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/kde-cli-tools-5.21.5.tar.xz";
-      sha256 = "0j8yv814qbyl5d5iyzcw5q6w08gkwhsvbdc19nmlbk9zldvy37rn";
-      name = "kde-cli-tools-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/kde-cli-tools-5.22.0.tar.xz";
+      sha256 = "1r27p8bslbsfb3i71xaz6nmz2ka5l3aryadp8p0818caimcwpgi8";
+      name = "kde-cli-tools-5.22.0.tar.xz";
     };
   };
   kdecoration = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/kdecoration-5.21.5.tar.xz";
-      sha256 = "0k6mhwkv4r5q57bm7jc9wf51gdk8h8zwafmkfqp7ddg5zmxhnmdw";
-      name = "kdecoration-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/kdecoration-5.22.0.tar.xz";
+      sha256 = "1d6mar9kxasdrlq6wqdmjb6m3p2i6r4x6yvgc11fg6fq49mk49sy";
+      name = "kdecoration-5.22.0.tar.xz";
     };
   };
   kde-gtk-config = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/kde-gtk-config-5.21.5.tar.xz";
-      sha256 = "07gc8rydqnvsyrjvgy99ggl5imklzzrmhc36q7kdkp5zkjm7i4gk";
-      name = "kde-gtk-config-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/kde-gtk-config-5.22.0.tar.xz";
+      sha256 = "0zmigwj2rsa40pxmvk6yq90w8b7pbkqhmz21laic0ps2sfyvll0z";
+      name = "kde-gtk-config-5.22.0.tar.xz";
     };
   };
   kdeplasma-addons = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/kdeplasma-addons-5.21.5.tar.xz";
-      sha256 = "0zbxc58z4v3hl2m9p8gc035k4bmimwv1k0y6gsdviclvdhkdfv9w";
-      name = "kdeplasma-addons-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/kdeplasma-addons-5.22.0.tar.xz";
+      sha256 = "1v436mrnf5hbqy6fyaljkcv4k2ihx0n5881fmbqrx5sg5cs9kqs2";
+      name = "kdeplasma-addons-5.22.0.tar.xz";
     };
   };
   kgamma5 = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/kgamma5-5.21.5.tar.xz";
-      sha256 = "1qaqcns4xnlxw6pjn7h3gdmwly8w94p9l03bnar7gb75ir342jz6";
-      name = "kgamma5-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/kgamma5-5.22.0.tar.xz";
+      sha256 = "0b4k2k4fabpcs80xxai7s2byckfdnq48hpix8pxp6x2bj587cvir";
+      name = "kgamma5-5.22.0.tar.xz";
     };
   };
   khotkeys = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/khotkeys-5.21.5.tar.xz";
-      sha256 = "04wwz6ji4pna4jd8ps14i9r1s86fdmm7dh8qfy3qz4jzf2gjjn1d";
-      name = "khotkeys-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/khotkeys-5.22.0.tar.xz";
+      sha256 = "169nvlqyk02jwk7pfl3bzvgb69bw4ylsrfshyrdmjg7kbmh9m6k8";
+      name = "khotkeys-5.22.0.tar.xz";
     };
   };
   kinfocenter = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/kinfocenter-5.21.5.tar.xz";
-      sha256 = "177llrwhk54s91f69ny5v17w1kvqizap55h40kc1a5bndlgqfnki";
-      name = "kinfocenter-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/kinfocenter-5.22.0.tar.xz";
+      sha256 = "08lsaps5654d1gc2am4z5hr31j31m0hj77yhc7lv9d6s9a33r18z";
+      name = "kinfocenter-5.22.0.tar.xz";
     };
   };
   kmenuedit = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/kmenuedit-5.21.5.tar.xz";
-      sha256 = "0yzdx80jgjiaw7nk897m151pg67q11qyww2j8r8rx22bz06rfi70";
-      name = "kmenuedit-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/kmenuedit-5.22.0.tar.xz";
+      sha256 = "0gwz5p3qk2n5a0d4a28ixl5jjnyc3hjpij0za8gwci8vcqszq3l1";
+      name = "kmenuedit-5.22.0.tar.xz";
     };
   };
   kscreen = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/kscreen-5.21.5.tar.xz";
-      sha256 = "1nl43888jib16z0djzy3mck6h9rahdwwdwk76y1hp3nhbbaqnsa6";
-      name = "kscreen-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/kscreen-5.22.0.tar.xz";
+      sha256 = "17si6l1rimxlyczkkmqgxg9kn5wvkkj85xfjm7vw37r67f6mx02z";
+      name = "kscreen-5.22.0.tar.xz";
     };
   };
   kscreenlocker = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/kscreenlocker-5.21.5.tar.xz";
-      sha256 = "0drnj3xdza9cbw8124ja2bic8y37k8q1p7mwfxvhgqciqyvpdb8x";
-      name = "kscreenlocker-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/kscreenlocker-5.22.0.tar.xz";
+      sha256 = "0xfw1yrv3razj7yin5jk5i7pa9rrfafk63mvwqwx0jxn8yjczslz";
+      name = "kscreenlocker-5.22.0.tar.xz";
     };
   };
   ksshaskpass = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/ksshaskpass-5.21.5.tar.xz";
-      sha256 = "06gi254yq4cr8f5rl83aprsvvham9h5q4jk6cfd67ghwk6ln7yd2";
-      name = "ksshaskpass-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/ksshaskpass-5.22.0.tar.xz";
+      sha256 = "15zldgdkfqyciw2r94rnj8iq6vyfnrfrxcaz52rpzprk71hmdy31";
+      name = "ksshaskpass-5.22.0.tar.xz";
     };
   };
-  ksysguard = {
-    version = "5.21.5";
+  ksystemstats = {
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/ksysguard-5.21.5.tar.xz";
-      sha256 = "1c0vr85j3b1pshyd4w12w9i57bg21gkpvdh1rgqimsnj7yw38fqh";
-      name = "ksysguard-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/ksystemstats-5.22.0.tar.xz";
+      sha256 = "01whxn1jckc20m9mpkazlx2ncd5swh28hbqlbyvyd0s98qd2ywp0";
+      name = "ksystemstats-5.22.0.tar.xz";
     };
   };
   kwallet-pam = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/kwallet-pam-5.21.5.tar.xz";
-      sha256 = "0svf0iabgfm0sizgar1cbxn2577r04nxh91fznq7jp5zj3lk0gxz";
-      name = "kwallet-pam-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/kwallet-pam-5.22.0.tar.xz";
+      sha256 = "0mfn2ib3vx0d7aflyl80xbgci252fyvfk64nhci44lqx5yxh2726";
+      name = "kwallet-pam-5.22.0.tar.xz";
     };
   };
   kwayland-integration = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/kwayland-integration-5.21.5.tar.xz";
-      sha256 = "1wh44hy1mmrn4kg8jppqvxk9zzfrbiyqzc2i6lfnzic4llz7275x";
-      name = "kwayland-integration-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/kwayland-integration-5.22.0.tar.xz";
+      sha256 = "0jb9a6nn9yykp2i8hw59jvwrlcrkbzrhgvbi9l4qxcqaa8z56j13";
+      name = "kwayland-integration-5.22.0.tar.xz";
     };
   };
   kwayland-server = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/kwayland-server-5.21.5.tar.xz";
-      sha256 = "1j91iqzrip5ady4cz5ipiirs0dhvib05wwa8h7dqa7ysidpc3krg";
-      name = "kwayland-server-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/kwayland-server-5.22.0.tar.xz";
+      sha256 = "150nxf6y4xz0pr9847rgpg84zlfszhmsha178rh50zkzqiqphqc4";
+      name = "kwayland-server-5.22.0.tar.xz";
     };
   };
   kwin = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/kwin-5.21.5.tar.xz";
-      sha256 = "0cc3h1n6g902ff50aj3w631cmg6gjaqfvqsfa5jkbxrvl7xfv1m2";
-      name = "kwin-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/kwin-5.22.0.tar.xz";
+      sha256 = "008frh2kkhn4686pmmzjw8wvlqycx22c8nhccph1wns47piczrjn";
+      name = "kwin-5.22.0.tar.xz";
     };
   };
   kwrited = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/kwrited-5.21.5.tar.xz";
-      sha256 = "0ki9j44ccgrnm7nh8ddwwkv0144yn2ygfijf0yjyyzb5p5391rz1";
-      name = "kwrited-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/kwrited-5.22.0.tar.xz";
+      sha256 = "0683k1361jkg12fg1hvnn27rl29906c4vy94hm5kz8n8v1syp7h6";
+      name = "kwrited-5.22.0.tar.xz";
+    };
+  };
+  layer-shell-qt = {
+    version = "5.22.0";
+    src = fetchurl {
+      url = "${mirror}/stable/plasma/5.22.0/layer-shell-qt-5.22.0.tar.xz";
+      sha256 = "1xyamll4r3mfh2b8m4mj0x5yxy8y8hlzn6rg7wxa8nl82sbz623y";
+      name = "layer-shell-qt-5.22.0.tar.xz";
     };
   };
   libkscreen = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/libkscreen-5.21.5.tar.xz";
-      sha256 = "1fkw3rykpj4vvc1iw19kcjhvdbbll6bag91icaxznpir3bvry18k";
-      name = "libkscreen-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/libkscreen-5.22.0.tar.xz";
+      sha256 = "1sws54375yfzjp8dx40q5118dzc2rgr3z32h9nkppz0xzwfwlc06";
+      name = "libkscreen-5.22.0.tar.xz";
     };
   };
   libksysguard = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/libksysguard-5.21.5.tar.xz";
-      sha256 = "1s7b336ljvnyjsqfn6f6jqbr7k9l4afh2b5rqj7d4ifjm63wdy2z";
-      name = "libksysguard-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/libksysguard-5.22.0.tar.xz";
+      sha256 = "1a874rbdvy14i15xyldqqskfkm1x3343winxnqf4lp3xmwx9glx2";
+      name = "libksysguard-5.22.0.tar.xz";
     };
   };
   milou = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/milou-5.21.5.tar.xz";
-      sha256 = "061vd1slk1h0m4l22sxzkzliag4f8bmrv6cbfhdhhk5a90xxph1i";
-      name = "milou-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/milou-5.22.0.tar.xz";
+      sha256 = "1zag6nbvg2ylf4k4k4b4v3094k6891ay2828hy890p8fyrz4cf7f";
+      name = "milou-5.22.0.tar.xz";
     };
   };
   oxygen = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/oxygen-5.21.5.tar.xz";
-      sha256 = "0j9nv00fxy7l62w7486410ivn8hyfnv736740dqqpl1q4jvd62mc";
-      name = "oxygen-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/oxygen-5.22.0.tar.xz";
+      sha256 = "0id7smj7i4m84zzn7mcig8m2239sp56nly1c5056sphfsxnh37hs";
+      name = "oxygen-5.22.0.tar.xz";
     };
   };
   plasma-browser-integration = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/plasma-browser-integration-5.21.5.tar.xz";
-      sha256 = "16v43m5nd48if8j2rbrkklk3w1rg6icggx9hdcw6765q0h1251ab";
-      name = "plasma-browser-integration-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/plasma-browser-integration-5.22.0.tar.xz";
+      sha256 = "1lkg76l5y1dd34r9wkkvi39adhhldgwhdgs8dcw9n9vasfh31i88";
+      name = "plasma-browser-integration-5.22.0.tar.xz";
     };
   };
   plasma-desktop = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/plasma-desktop-5.21.5.tar.xz";
-      sha256 = "09qsnc7dck4j54aj19g94jrd2ifgs7gbxql1ccidj8c0bhq7wl6y";
-      name = "plasma-desktop-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/plasma-desktop-5.22.0.tar.xz";
+      sha256 = "1afqq30vlbdiy4fiqhgf11a4ap6lpf4g309ilnmq8zhm6q09iy7l";
+      name = "plasma-desktop-5.22.0.tar.xz";
     };
   };
   plasma-disks = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/plasma-disks-5.21.5.tar.xz";
-      sha256 = "1850ms6nmff4mlfshdbbjlf77siv9h6isldhxk36n555mrrq4791";
-      name = "plasma-disks-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/plasma-disks-5.22.0.tar.xz";
+      sha256 = "0q7b7y9llk9mbnpnwyac73bddg6s85ha9frd94r2aqkzal61yncb";
+      name = "plasma-disks-5.22.0.tar.xz";
     };
   };
   plasma-firewall = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/plasma-firewall-5.21.5.tar.xz";
-      sha256 = "1wal8izrwhm20jkjiqf55y6pk2l3ljk16racb8isr73m568ii6ak";
-      name = "plasma-firewall-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/plasma-firewall-5.22.0.tar.xz";
+      sha256 = "05fnncdnl9qgikj4bscc9k68mmwqgcl4li5wyc4k23hh98cb0byb";
+      name = "plasma-firewall-5.22.0.tar.xz";
     };
   };
   plasma-integration = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/plasma-integration-5.21.5.tar.xz";
-      sha256 = "0x8chc6r3ibv4xxmgi27c0mkr5ym9imw8zzxl596llm4r5q5ax0y";
-      name = "plasma-integration-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/plasma-integration-5.22.0.tar.xz";
+      sha256 = "13ih5riybd1vw4zz1x22dw5hj70sp8cs35v27nlvnb48dcz8gxs8";
+      name = "plasma-integration-5.22.0.tar.xz";
     };
   };
   plasma-nano = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/plasma-nano-5.21.5.tar.xz";
-      sha256 = "04irqa41y6j4582035inkgwy1q27w0fq7fckfj7pbbjz4p9wqx26";
-      name = "plasma-nano-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/plasma-nano-5.22.0.tar.xz";
+      sha256 = "0srg6fw8rhqg379qdnc63xz4q1v8496snc2bpyca4i7y561hkwir";
+      name = "plasma-nano-5.22.0.tar.xz";
     };
   };
   plasma-nm = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/plasma-nm-5.21.5.tar.xz";
-      sha256 = "18qbf2n08qcdw6pshhipnpr7sab8nmhj7bfr3qb23s4ildhfd64h";
-      name = "plasma-nm-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/plasma-nm-5.22.0.tar.xz";
+      sha256 = "0xd96z37a03x5lxijghngydvs066rkgy3nwvjx1s5jlmsnlz010v";
+      name = "plasma-nm-5.22.0.tar.xz";
     };
   };
   plasma-pa = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/plasma-pa-5.21.5.tar.xz";
-      sha256 = "00lhr8j5aj1xhyfsdzvm67d1bhqihrp3ki4zl0bqgvy89fi1xvzn";
-      name = "plasma-pa-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/plasma-pa-5.22.0.tar.xz";
+      sha256 = "0ha7kpny7iwdszai1azm00d6a880w54cdhy8l87n8vrw62i3nvvd";
+      name = "plasma-pa-5.22.0.tar.xz";
     };
   };
   plasma-phone-components = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/plasma-phone-components-5.21.5.tar.xz";
-      sha256 = "0sg78n5fr38n629h0mf66d61hh43hq2r1ag69krb5g0cdycdj6w1";
-      name = "plasma-phone-components-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/plasma-phone-components-5.22.0.tar.xz";
+      sha256 = "1bz1pgvn72y704wcb993jblgzghrnjkx80pn7dsyhix6l5jw29li";
+      name = "plasma-phone-components-5.22.0.tar.xz";
     };
   };
   plasma-sdk = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/plasma-sdk-5.21.5.tar.xz";
-      sha256 = "15ay8jiyyg2h25w4lnvxjnl606bqjk5j3asgnzjkz3n9ny9c1ah1";
-      name = "plasma-sdk-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/plasma-sdk-5.22.0.tar.xz";
+      sha256 = "0lkmnzm7zm2vs8a0z955p1sf50zzqqf6z1gkk609rqch00clqdlh";
+      name = "plasma-sdk-5.22.0.tar.xz";
     };
   };
   plasma-systemmonitor = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/plasma-systemmonitor-5.21.5.tar.xz";
-      sha256 = "1kwfk3b0y2ssj90qwv3diazl5bpf75aigxy7wvp6izbjsjn7yk9w";
-      name = "plasma-systemmonitor-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/plasma-systemmonitor-5.22.0.tar.xz";
+      sha256 = "1jkmwg7h64nh9aggmn9lvfc7a89mbs6kjhvxmgjprxal0wpw583g";
+      name = "plasma-systemmonitor-5.22.0.tar.xz";
     };
   };
   plasma-tests = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/plasma-tests-5.21.5.tar.xz";
-      sha256 = "107a0rq220mjhd2g77xaxgs9k29iyzfg5s64rbxrqs8kjzb0h90k";
-      name = "plasma-tests-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/plasma-tests-5.22.0.tar.xz";
+      sha256 = "09mc7zlxypwx6igamjgd3jzn5zxscxqqk3yyrgiv25qji33dklf5";
+      name = "plasma-tests-5.22.0.tar.xz";
     };
   };
   plasma-thunderbolt = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/plasma-thunderbolt-5.21.5.tar.xz";
-      sha256 = "161c94haajs7vnbb0lk94h4mb9kd0by7jai1f8lj0zksk6g5vf51";
-      name = "plasma-thunderbolt-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/plasma-thunderbolt-5.22.0.tar.xz";
+      sha256 = "1y1dp591qpqk4m3agka4qyyjdk8vi3h9pwnkg2cpdlkbcsklg47s";
+      name = "plasma-thunderbolt-5.22.0.tar.xz";
     };
   };
   plasma-vault = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/plasma-vault-5.21.5.tar.xz";
-      sha256 = "16wpv37jvcbl0p3s3jh15rsjf81bblpc4vxn508mg7z543dba6bm";
-      name = "plasma-vault-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/plasma-vault-5.22.0.tar.xz";
+      sha256 = "1awn5rhvlvg95bn2kyanyzxclq0ki07h55384y2qxf19bsyblfqz";
+      name = "plasma-vault-5.22.0.tar.xz";
     };
   };
   plasma-workspace = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/plasma-workspace-5.21.5.tar.xz";
-      sha256 = "02p931b0iz7gak8i7bhig3j9p7xs6fam7k6hhb5f1bd9pks6xccw";
-      name = "plasma-workspace-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/plasma-workspace-5.22.0.tar.xz";
+      sha256 = "0z5ppf5sq7hp6zslwqgaazdga25k9vl0xyilcxcgg1wd40q1mm0y";
+      name = "plasma-workspace-5.22.0.tar.xz";
     };
   };
   plasma-workspace-wallpapers = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/plasma-workspace-wallpapers-5.21.5.tar.xz";
-      sha256 = "0jj0092mhnf45qk84zbisqbndvwg0c160dnra73p5qp1dldwv6km";
-      name = "plasma-workspace-wallpapers-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/plasma-workspace-wallpapers-5.22.0.tar.xz";
+      sha256 = "056g8924sqqp3zk99xlc00n5gd1fvdg7pqyg5sgzagi9vqw7s18x";
+      name = "plasma-workspace-wallpapers-5.22.0.tar.xz";
     };
   };
   plymouth-kcm = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/plymouth-kcm-5.21.5.tar.xz";
-      sha256 = "1janrgz8934pzz83npk02p63vxasbmr3dy39x36qr4qmk9b8qzv0";
-      name = "plymouth-kcm-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/plymouth-kcm-5.22.0.tar.xz";
+      sha256 = "03nxl6k2s3w4k50dvda09f7wm7ybar7qx0ayhdhfx9f96j2dg1mr";
+      name = "plymouth-kcm-5.22.0.tar.xz";
     };
   };
   polkit-kde-agent = {
-    version = "1-5.21.5";
+    version = "1-5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/polkit-kde-agent-1-5.21.5.tar.xz";
-      sha256 = "1bc9sqg77xywly7yllzrr81agny96hj5as7gi8n0ji4i9l4av2z6";
-      name = "polkit-kde-agent-1-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/polkit-kde-agent-1-5.22.0.tar.xz";
+      sha256 = "0h6jyc6yrbf7jc7vr2a4ly7wa63fyrak8lix2r9bmsz260sg5jl3";
+      name = "polkit-kde-agent-1-5.22.0.tar.xz";
     };
   };
   powerdevil = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/powerdevil-5.21.5.tar.xz";
-      sha256 = "18yxs115qk9mgq0mi2ycaqs43c2m9rha7wz245yz2ib3axdk1c7x";
-      name = "powerdevil-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/powerdevil-5.22.0.tar.xz";
+      sha256 = "1h9vfs0adgharcmb66kr54myshzikp7ahbhdqv05rv6jrahc3and";
+      name = "powerdevil-5.22.0.tar.xz";
     };
   };
   qqc2-breeze-style = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/qqc2-breeze-style-5.21.5.tar.xz";
-      sha256 = "01z91xr2m9j2ch2d3g10vqy60lflvzp8x9wa7p0nsjm5h3fd9jiy";
-      name = "qqc2-breeze-style-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/qqc2-breeze-style-5.22.0.tar.xz";
+      sha256 = "0vq2n0nd3ppmg3z8f0s3xyrlcav5bfahjazjd301v19fakxj74p6";
+      name = "qqc2-breeze-style-5.22.0.tar.xz";
     };
   };
   sddm-kcm = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/sddm-kcm-5.21.5.tar.xz";
-      sha256 = "0v9drq9dlgrv5lkxj3sr2a7ky2h2cqghkq2csh43h8v7a7kwi02j";
-      name = "sddm-kcm-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/sddm-kcm-5.22.0.tar.xz";
+      sha256 = "0kcd717byx4791z17sirp88vwzfx4lbar1i2696q6nciv49w3zn1";
+      name = "sddm-kcm-5.22.0.tar.xz";
     };
   };
   systemsettings = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/systemsettings-5.21.5.tar.xz";
-      sha256 = "1kbsk37fmin0afw5wrn70504bn0cd5pm7i0bppmpi5y81mplwy4m";
-      name = "systemsettings-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/systemsettings-5.22.0.tar.xz";
+      sha256 = "1vyrp6pln3j9vwd4q0wd77d6qsc1rhrl4v3r7qywhzazrkp6k3k6";
+      name = "systemsettings-5.22.0.tar.xz";
     };
   };
   xdg-desktop-portal-kde = {
-    version = "5.21.5";
+    version = "5.22.0";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.5/xdg-desktop-portal-kde-5.21.5.tar.xz";
-      sha256 = "11c2ndmb432j4gwnvmyliycmd0fqyxj76ywki9hi66cv1lifm9xh";
-      name = "xdg-desktop-portal-kde-5.21.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.0/xdg-desktop-portal-kde-5.22.0.tar.xz";
+      sha256 = "1j6s8jg7viqlmclz6c7wg428qrwiy0c19h38drrrrbalxxl0z4sv";
+      name = "xdg-desktop-portal-kde-5.22.0.tar.xz";
     };
   };
 }
