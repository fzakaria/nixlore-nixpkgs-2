From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma: 5.27.3 -> 5.27.4(.1)
Date: Tue, 04 Apr 2023 14:17:57 +0000
Message-ID: <224659.patch.3f1bafb68690@nixpkgs.nixlore.dev>
In-Reply-To: <224659@nixpkgs.nixlore.dev>
References: <224659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224659/commits/3f1bafb686905c1e97a7762c13ebd925d0c03b74
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/fetch.sh |   2 +-
 pkgs/desktops/plasma-5/srcs.nix | 480 ++++++++++++++++----------------
 2 files changed, 237 insertions(+), 245 deletions(-)

diff --git a/pkgs/desktops/plasma-5/fetch.sh b/pkgs/desktops/plasma-5/fetch.sh
index 9040a5d3bf76..df8ab23740ad 100644
--- a/pkgs/desktops/plasma-5/fetch.sh
+++ b/pkgs/desktops/plasma-5/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/plasma/5.27.3/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/plasma/5.27.4/ -A '*.tar.xz' )
diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
index b056b1766739..221239f0235d 100644
--- a/pkgs/desktops/plasma-5/srcs.nix
+++ b/pkgs/desktops/plasma-5/srcs.nix
@@ -4,483 +4,475 @@
 
 {
   aura-browser = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/aura-browser-5.27.3.tar.xz";
-      sha256 = "00ysfwf4r9x5csyxws7c7fazvcpr6240f8wshrg9dqsp5bwd86bl";
-      name = "aura-browser-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/aura-browser-5.27.4.tar.xz";
+      sha256 = "0m69p3pnb4kwpibqi8p4kg15sd47298hbhxgkj6ijpbd0422p4c9";
+      name = "aura-browser-5.27.4.tar.xz";
     };
   };
   bluedevil = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/bluedevil-5.27.3.tar.xz";
-      sha256 = "1n8v2vdjp3mby2p9dpf53rjzsjwgw5z63s4lhm17090a152jwc1b";
-      name = "bluedevil-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/bluedevil-5.27.4.tar.xz";
+      sha256 = "18wnr31rdpk70g7l3ig03kw99ss6qkfjmhqysrkyd6m1dpsp260h";
+      name = "bluedevil-5.27.4.tar.xz";
     };
   };
   breeze = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/breeze-5.27.3.tar.xz";
-      sha256 = "12krg073i08dly13zhy8jxpw6asdl7cc1dvafp48gr4irsygar3p";
-      name = "breeze-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/breeze-5.27.4.tar.xz";
+      sha256 = "008rdgyn10wdm393hgxvshfcqrxg6y5yr6xi0nzj4y0cd6yhxn32";
+      name = "breeze-5.27.4.tar.xz";
     };
   };
   breeze-grub = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/breeze-grub-5.27.3.tar.xz";
-      sha256 = "0mpjvll5ca0rg4nxsplqynrnc6bmlwg9m2xdvgbljpa7yiwymw06";
-      name = "breeze-grub-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/breeze-grub-5.27.4.tar.xz";
+      sha256 = "0ymivw0pwia1vbf45pr04f825r8w6gsgn450s5x35144vg6lqkqb";
+      name = "breeze-grub-5.27.4.tar.xz";
     };
   };
   breeze-gtk = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/breeze-gtk-5.27.3.tar.xz";
-      sha256 = "0ydz7xrmjfwq4nmdrazhyzm8n0jlqi3p8srydk2ivcjaq24v3f9p";
-      name = "breeze-gtk-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/breeze-gtk-5.27.4.tar.xz";
+      sha256 = "17wr4ri1jxsfx8pcm41mp0fsszlf6wi80gxlkixghrc04p6pv5nb";
+      name = "breeze-gtk-5.27.4.tar.xz";
     };
   };
   breeze-plymouth = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/breeze-plymouth-5.27.3.tar.xz";
-      sha256 = "0kqls4ss7m0dxzhqm747b2wig4nfbwcj1fi7qdwqy4lf1fw3r4sm";
-      name = "breeze-plymouth-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/breeze-plymouth-5.27.4.tar.xz";
+      sha256 = "1fzidj0dqmr5baphffr5fyxww7v6bigfvbj1hndhk5silm28krkv";
+      name = "breeze-plymouth-5.27.4.tar.xz";
     };
   };
   discover = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/discover-5.27.3.tar.xz";
-      sha256 = "1nqav8zh6290c5jxjs1vfgxxbq5szzln7skhqvx0v0mkd1889i48";
-      name = "discover-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/discover-5.27.4.tar.xz";
+      sha256 = "0rpr0c87nlm3fanv5fxs930rp5mrw357cfar6d81mwacmp86d7yw";
+      name = "discover-5.27.4.tar.xz";
     };
   };
   drkonqi = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/drkonqi-5.27.3.tar.xz";
-      sha256 = "1p1mv0qbnbpj640sv4w965jry4w9179w0mvq1avv2hkpj6mx7jy3";
-      name = "drkonqi-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/drkonqi-5.27.4.tar.xz";
+      sha256 = "1lcidwcsm216acr6ybhyma64gl37n1pn7y8ilkh2iilwm1fwwfnn";
+      name = "drkonqi-5.27.4.tar.xz";
     };
   };
   flatpak-kcm = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/flatpak-kcm-5.27.3.tar.xz";
-      sha256 = "1zjv7p8r3bic9jkla629n9a1g347d7mv22w0znpiah4xcdzci49n";
-      name = "flatpak-kcm-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/flatpak-kcm-5.27.4.tar.xz";
+      sha256 = "0i917li4cm8p0qq28m4jfasy5lph58spf9bfsbp3ka1x7i25cqdd";
+      name = "flatpak-kcm-5.27.4.tar.xz";
     };
   };
   kactivitymanagerd = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/kactivitymanagerd-5.27.3.tar.xz";
-      sha256 = "097fx3rqilqihgs4miylgx7vwgmrrwac7c1g9l7ydc20ihx4l434";
-      name = "kactivitymanagerd-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/kactivitymanagerd-5.27.4.tar.xz";
+      sha256 = "0wnsj5mbzjc3bylzyhgj8bw0qsf5c9jcyxmfr0h7w4hj414zvqfr";
+      name = "kactivitymanagerd-5.27.4.tar.xz";
     };
   };
   kde-cli-tools = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/kde-cli-tools-5.27.3.tar.xz";
-      sha256 = "191sz7v39fzhhpf81hjdxhw08p45fx83s1mfyyd3w39bfmv038m1";
-      name = "kde-cli-tools-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/kde-cli-tools-5.27.4.tar.xz";
+      sha256 = "06dl811mwssjylgkn74wjhxi98q1qacf5c2m0jfyny7hbphgv565";
+      name = "kde-cli-tools-5.27.4.tar.xz";
     };
   };
   kde-gtk-config = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/kde-gtk-config-5.27.3.tar.xz";
-      sha256 = "04bix5d6n480qwfkhihss3nqpra3kcp939ppa4kws5ry1s759b5a";
-      name = "kde-gtk-config-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/kde-gtk-config-5.27.4.tar.xz";
+      sha256 = "1qi0cbx9yilbxs19nbh8iplj5hi19mllk63ldyah2vn5bgwavxcq";
+      name = "kde-gtk-config-5.27.4.tar.xz";
     };
   };
   kdecoration = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/kdecoration-5.27.3.tar.xz";
-      sha256 = "1nzym6qf7pqsk03qs3583lisf9vzcy13mwwhcjpri0bng57ih3h7";
-      name = "kdecoration-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/kdecoration-5.27.4.tar.xz";
+      sha256 = "0vpshfjb2m1m4lx4sh1mhfpx70wvy6laaids9q1cip3k22i24ps1";
+      name = "kdecoration-5.27.4.tar.xz";
     };
   };
   kdeplasma-addons = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/kdeplasma-addons-5.27.3.tar.xz";
-      sha256 = "17rvsxg1fsbm5vyrm4sq4q0x720wj2y89i9n5w4v41fygarbia8w";
-      name = "kdeplasma-addons-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/kdeplasma-addons-5.27.4.tar.xz";
+      sha256 = "128zjkbvxkibh1d5d1m5xsg3f6hrkgs1f0k371bk8dpki1wsb0ka";
+      name = "kdeplasma-addons-5.27.4.tar.xz";
     };
   };
   kgamma5 = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/kgamma5-5.27.3.tar.xz";
-      sha256 = "0z5ngivlg9zz844k55m2sxvzpjdivlggml38l0rzcqpzdqaab2fy";
-      name = "kgamma5-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/kgamma5-5.27.4.tar.xz";
+      sha256 = "00jq6pc40k1dd6g38bjyb52z8xf3iz9s2n0bwvqaddcngw5wb0aa";
+      name = "kgamma5-5.27.4.tar.xz";
     };
   };
   khotkeys = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/khotkeys-5.27.3.tar.xz";
-      sha256 = "1sq6p22bikjdxbb43l9s8rgzamyl83h00y5ksp281287k3swn6z6";
-      name = "khotkeys-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/khotkeys-5.27.4.tar.xz";
+      sha256 = "08qhj9m5dkg1vgjyzm93ns8c5yvbwfa5r6z7xgn0filvlzg284l4";
+      name = "khotkeys-5.27.4.tar.xz";
     };
   };
   kinfocenter = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/kinfocenter-5.27.3.tar.xz";
-      sha256 = "12wqryghhvs1a1l80k7zmwldyclvp3c2cdaaank7xwy3nyrnnzw4";
-      name = "kinfocenter-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/kinfocenter-5.27.4.tar.xz";
+      sha256 = "15g4czd8pm4vliaax8kgy8zdgxqj73x1icy4gc09y4zwqhaclxb8";
+      name = "kinfocenter-5.27.4.tar.xz";
     };
   };
   kmenuedit = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/kmenuedit-5.27.3.tar.xz";
-      sha256 = "126wcw38abnwpfcapkbhk8xi2m5gp7qshvayzh23xdajg0lkh47p";
-      name = "kmenuedit-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/kmenuedit-5.27.4.tar.xz";
+      sha256 = "1cx7ih68by4slrxrgf8yh49fxszfrzgfhrajk8xjgq9s34nvgarp";
+      name = "kmenuedit-5.27.4.tar.xz";
     };
   };
   kpipewire = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/kpipewire-5.27.3.tar.xz";
-      sha256 = "0b95jjkfpkvc2ld3x6p7nw6kn6fkqba9q7x95ywvgag2b00jdb56";
-      name = "kpipewire-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/kpipewire-5.27.4.tar.xz";
+      sha256 = "0r9ii0mwv2d8nlq3p0g5hsp3m0j8my17ji1an7hzw5pajf340lx6";
+      name = "kpipewire-5.27.4.tar.xz";
     };
   };
   kscreen = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/kscreen-5.27.3.tar.xz";
-      sha256 = "0ddxd0rmzq6bp00nw65z854pc8dsgiqdvwhkfrs9cprjdprnf3n1";
-      name = "kscreen-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/kscreen-5.27.4.tar.xz";
+      sha256 = "1vf5lhbm1r55l1y06sib1fdv5mbmd77ns1xmq3f0ff7mfabj8vs5";
+      name = "kscreen-5.27.4.tar.xz";
     };
   };
   kscreenlocker = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/kscreenlocker-5.27.3.tar.xz";
-      sha256 = "0m48bjrq95psmd11hny15nwqb4ypbfp7sik40hzzx216pqs9ma8s";
-      name = "kscreenlocker-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/kscreenlocker-5.27.4.tar.xz";
+      sha256 = "14bip40nkkj6xhmws14hqzjmw23348dpvip4vad8fdgyndcpznm9";
+      name = "kscreenlocker-5.27.4.tar.xz";
     };
   };
   ksshaskpass = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/ksshaskpass-5.27.3.tar.xz";
-      sha256 = "0bgnxx0k62a26pkq2alvb8r9kqyd80wnxci3sxa7rppdx8z3ahd5";
-      name = "ksshaskpass-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/ksshaskpass-5.27.4.tar.xz";
+      sha256 = "0spl7v7narfpvx37f1fqyk9mbsqhymy7jvd3gbxyln0x31j041d9";
+      name = "ksshaskpass-5.27.4.tar.xz";
     };
   };
   ksystemstats = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/ksystemstats-5.27.3.tar.xz";
-      sha256 = "0rk34pav5zkw01h51m97i7jhq2wslhzap3wdp32v1xgsgmjlhs22";
-      name = "ksystemstats-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/ksystemstats-5.27.4.tar.xz";
+      sha256 = "1knykvf6ygg75y7qj8087v8sg6m54ywsk8v9d5yc7f0g8mhqkmhz";
+      name = "ksystemstats-5.27.4.tar.xz";
     };
   };
   kwallet-pam = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/kwallet-pam-5.27.3.tar.xz";
-      sha256 = "1nqzx8pxk9yqqxpmra3mi8m61b7vl03vjpmnyrlh7krzynfjj672";
-      name = "kwallet-pam-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/kwallet-pam-5.27.4.tar.xz";
+      sha256 = "0v0jzkmdbwry6k70nk4gmzv758744q4qi50gry9bcz619imkz8ff";
+      name = "kwallet-pam-5.27.4.tar.xz";
     };
   };
   kwayland-integration = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/kwayland-integration-5.27.3.tar.xz";
-      sha256 = "0jkgkzh9zp1yb72npzgfbhq79zmgwzf7vzw8xxbz3vsmk3rih0fd";
-      name = "kwayland-integration-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/kwayland-integration-5.27.4.tar.xz";
+      sha256 = "027y4r02g26mv5a76s2yr0fxyx7dq81md41lgjnr3gg0jdm8ajpp";
+      name = "kwayland-integration-5.27.4.tar.xz";
     };
   };
   kwin = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/kwin-5.27.3.tar.xz";
-      sha256 = "1ry0mwah77ly1b4ywhiprjq5aqrb0njawqik11997q0k720i4b78";
-      name = "kwin-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/kwin-5.27.4.tar.xz";
+      sha256 = "1d76m6vp9kg4qgr62ppb5wyi7g49j84kzb75zqkq5racsr9r0i2q";
+      name = "kwin-5.27.4.tar.xz";
     };
   };
   kwrited = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/kwrited-5.27.3.tar.xz";
-      sha256 = "1m2qcqnsq3nbqa00y0fa0bnya8j7741pp3zgn58hjvhfbrh52262";
-      name = "kwrited-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/kwrited-5.27.4.tar.xz";
+      sha256 = "1z07fjw3b8q7cgy7vvlh1bmx4qm609mipgm5wjf6lb63ss04nfpd";
+      name = "kwrited-5.27.4.tar.xz";
     };
   };
   layer-shell-qt = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/layer-shell-qt-5.27.3.tar.xz";
-      sha256 = "1rvjkw11nxcj0fl9b45hfv20xaqq87jvfrxz72xkmixnsv3wv70f";
-      name = "layer-shell-qt-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/layer-shell-qt-5.27.4.tar.xz";
+      sha256 = "1znhwg86wnjrmw5lfbwarl2va90zf4b0lpafia73q0i39g0ysfiv";
+      name = "layer-shell-qt-5.27.4.tar.xz";
     };
   };
   libkscreen = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/libkscreen-5.27.3.tar.xz";
-      sha256 = "0py6x6l0bc64wakd3x6j4lmcnqzjxx0a4qr2p3i94rrx68b73mw5";
-      name = "libkscreen-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/libkscreen-5.27.4.tar.xz";
+      sha256 = "0zps0z0j4yln2yda4sj15rn3i6y3qipb5yb4q90qm5a0iiggp7d8";
+      name = "libkscreen-5.27.4.tar.xz";
     };
   };
   libksysguard = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/libksysguard-5.27.3.tar.xz";
-      sha256 = "07xvs6pr605p9mjm6s8f5x53lyv2mscxvm4xfa0y056ngipvpwiz";
-      name = "libksysguard-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/libksysguard-5.27.4.tar.xz";
+      sha256 = "1y7q4bkgpg1j9yw9glm0566fbx6vf9ccz9f46vg3zfjwa468s4p0";
+      name = "libksysguard-5.27.4.tar.xz";
     };
   };
   milou = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/milou-5.27.3.tar.xz";
-      sha256 = "07vf2mi6jnmw28r8bw5qj7f7467ja5mhsdp1k8hb32ivls92sv7b";
-      name = "milou-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/milou-5.27.4.tar.xz";
+      sha256 = "1a2p3y3zcmjigwywl7k7mgwvilpyjzjnbylx8zadp0051yw6f3sd";
+      name = "milou-5.27.4.tar.xz";
     };
   };
   oxygen = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/oxygen-5.27.3.tar.xz";
-      sha256 = "1drmjf8bgzm9gzpy887wbyi4zd71vlilhx7057qr8df6sbnzh4ch";
-      name = "oxygen-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/oxygen-5.27.4.tar.xz";
+      sha256 = "1sz3rnsz8qabln3jn5bg1f5vgijgmm13242k65kiksvigfdrc3p2";
+      name = "oxygen-5.27.4.tar.xz";
     };
   };
   oxygen-sounds = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/oxygen-sounds-5.27.3.tar.xz";
-      sha256 = "1kppckhyll3v973jg2csp5z3ryxbipp9jpg6hfqrw1rqkv83rf8d";
-      name = "oxygen-sounds-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/oxygen-sounds-5.27.4.tar.xz";
+      sha256 = "1v44jcy0zkvpqkc6yih55j6xmb0g3pd26szk95mpjkn7jxsav8wy";
+      name = "oxygen-sounds-5.27.4.tar.xz";
     };
   };
   plank-player = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/plank-player-5.27.3.tar.xz";
-      sha256 = "0iv26dics4w89j9xfms9bi4fs9b1cq4wnjgz1jv5w6834imvplrw";
-      name = "plank-player-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/plank-player-5.27.4.tar.xz";
+      sha256 = "0650v644nvbnl9b0caa83pbq8y7jrklqzqxdlcrml6km85avhx5n";
+      name = "plank-player-5.27.4.tar.xz";
     };
   };
   plasma-bigscreen = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/plasma-bigscreen-5.27.3.tar.xz";
-      sha256 = "0vp1n2048d9f15hnfiz2jkkk209n6zn6z45s9xa4a622xrqbvr3x";
-      name = "plasma-bigscreen-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/plasma-bigscreen-5.27.4.tar.xz";
+      sha256 = "18jdgk3aydk394r91c279fnlhyrvmklqznxjikq25mx449wa3acp";
+      name = "plasma-bigscreen-5.27.4.tar.xz";
     };
   };
   plasma-browser-integration = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/plasma-browser-integration-5.27.3.tar.xz";
-      sha256 = "10ivly31xb2s1d2cizjppm805qxdh8lij8cry46fbgg51r5w1qnd";
-      name = "plasma-browser-integration-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/plasma-browser-integration-5.27.4.tar.xz";
+      sha256 = "0rpljxnir2nbh4ww5ycgpdrj739cr1dg46mmfqj65h8yn60zfynk";
+      name = "plasma-browser-integration-5.27.4.tar.xz";
     };
   };
   plasma-desktop = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/plasma-desktop-5.27.3.tar.xz";
-      sha256 = "1q9lyc213fyvrjv816mhm0b0dzsjqy2m2hli9a70cy5i36id3pg2";
-      name = "plasma-desktop-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/plasma-desktop-5.27.4.tar.xz";
+      sha256 = "0068wcm586gv31aqjgppj1n5a81jv10q01spsxl24c91y7aiqkxr";
+      name = "plasma-desktop-5.27.4.tar.xz";
     };
   };
   plasma-disks = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/plasma-disks-5.27.3.tar.xz";
-      sha256 = "0m9wdqf1k346kbpc6c2d5z2xiqiyp598k1973g06jr1af0b2pi9f";
-      name = "plasma-disks-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/plasma-disks-5.27.4.tar.xz";
+      sha256 = "08w3x7hd3wkgj41g9xcaylsz8lsjv1d4pgmzq7dy436vwbiaxx4p";
+      name = "plasma-disks-5.27.4.tar.xz";
     };
   };
   plasma-firewall = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/plasma-firewall-5.27.3.tar.xz";
-      sha256 = "0qd40ihgd60znxmsr6s7vpr9af8r5dbasm4yjld4p7250pjvvn01";
-      name = "plasma-firewall-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/plasma-firewall-5.27.4.tar.xz";
+      sha256 = "1b538c9jngyj5zg6bvih2x7nskzdn8g9g04bxdjnayldj2hb979l";
+      name = "plasma-firewall-5.27.4.tar.xz";
     };
   };
   plasma-integration = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/plasma-integration-5.27.3.tar.xz";
-      sha256 = "13lrg0r4zq71wvfah8brm53v9cbsn7zpknafi948nq3smbd1h196";
-      name = "plasma-integration-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/plasma-integration-5.27.4.tar.xz";
+      sha256 = "0bl99gr2clqs6wxlx0652gcypgxqw9s34yxvhc9df0fn53v9b84s";
+      name = "plasma-integration-5.27.4.tar.xz";
     };
   };
   plasma-mobile = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/plasma-mobile-5.27.3.tar.xz";
-      sha256 = "0rf09rqc2avcma61r6ngc6bc1lmrivrvi7rkv73mrw8klnh3vf9f";
-      name = "plasma-mobile-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/plasma-mobile-5.27.4.tar.xz";
+      sha256 = "1a05lnhnxnizzs9fswsrlddwb0629xfl3wmm2rw635gqldd0f66m";
+      name = "plasma-mobile-5.27.4.tar.xz";
     };
   };
   plasma-nano = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/plasma-nano-5.27.3.tar.xz";
-      sha256 = "11ivbr03dv75ryp0lcmj9iyw7y2x7pplybglpavmfz2ryq2vsy93";
-      name = "plasma-nano-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/plasma-nano-5.27.4.tar.xz";
+      sha256 = "1z70bj5s3qkx2rbrbn9xqf4vzyj7yx9vq9givcagncxnldi1x3pa";
+      name = "plasma-nano-5.27.4.tar.xz";
     };
   };
   plasma-nm = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/plasma-nm-5.27.3.tar.xz";
-      sha256 = "02646jl8qq28b11hgxg73xycb2biy6girxkgpxnpdb1gxmfmfnvn";
-      name = "plasma-nm-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/plasma-nm-5.27.4.tar.xz";
+      sha256 = "0jr1a4d9qj43925abr36nvc9fhvyd58qhdg4w5i805p533wbzrif";
+      name = "plasma-nm-5.27.4.tar.xz";
     };
   };
   plasma-pa = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/plasma-pa-5.27.3.tar.xz";
-      sha256 = "177hwsr75xif0r36hib1gh6bjyljnilb4s9zyzvr5z1lwiz10y91";
-      name = "plasma-pa-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/plasma-pa-5.27.4.tar.xz";
+      sha256 = "1rpjscmfb7i9h50m9xglxf4rgca63y0i8x341jgmf5kmpm9lad7d";
+      name = "plasma-pa-5.27.4.tar.xz";
     };
   };
   plasma-remotecontrollers = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/plasma-remotecontrollers-5.27.3.tar.xz";
-      sha256 = "04am5shh882k86yic1ca42j60l2rnqn9487i30k0332kzd0wir1w";
-      name = "plasma-remotecontrollers-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/plasma-remotecontrollers-5.27.4.tar.xz";
+      sha256 = "0l9n0q318720yx02whrp9qfhhwcnw261sdvyw78y9c3n4v22k31n";
+      name = "plasma-remotecontrollers-5.27.4.tar.xz";
     };
   };
   plasma-sdk = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/plasma-sdk-5.27.3.tar.xz";
-      sha256 = "0rsz846x3rldz950zm31aj8192b0h5d33fvizmgxnxjibxxf2q24";
-      name = "plasma-sdk-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/plasma-sdk-5.27.4.tar.xz";
+      sha256 = "08fv6rnb7vc3wxkwk3xrrvb3k1gac7sncjdvk0lik6y1c7ilk27r";
+      name = "plasma-sdk-5.27.4.tar.xz";
     };
   };
   plasma-systemmonitor = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/plasma-systemmonitor-5.27.3.tar.xz";
-      sha256 = "122rw8nfzhk0808d1bk54ld41b45616fg3hca9jg4ib6k7nka367";
-      name = "plasma-systemmonitor-5.27.3.tar.xz";
-    };
-  };
-  plasma-tests = {
-    version = "5.27.3";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/plasma-tests-5.27.3.tar.xz";
-      sha256 = "1ijh1lfr81bwdw8nla55n6snxkmmz95qf3j8wbf61v64r9n3w2zp";
-      name = "plasma-tests-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/plasma-systemmonitor-5.27.4.tar.xz";
+      sha256 = "1sy38lmkrvma4kkf96n68f65hdjvpyaszx13hynhrplsgn24fj19";
+      name = "plasma-systemmonitor-5.27.4.tar.xz";
     };
   };
   plasma-thunderbolt = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/plasma-thunderbolt-5.27.3.tar.xz";
-      sha256 = "17hs1mrr7lkd9nkxs9269bs3hs4c8qxg3ksirksrgnbz4zas1m55";
-      name = "plasma-thunderbolt-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/plasma-thunderbolt-5.27.4.tar.xz";
+      sha256 = "1zzl59qyajf8xcxxs5lijx85v8gm3y4izf3qd502smq2841hbxi8";
+      name = "plasma-thunderbolt-5.27.4.tar.xz";
     };
   };
   plasma-vault = {
-    version = "5.27.3";
+    version = "5.27.4.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/plasma-vault-5.27.3.tar.xz";
-      sha256 = "0ilpkdd0nfg9z2klyf5s02npmqr1ypb0wgm584zi27q048hnicls";
-      name = "plasma-vault-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/plasma-vault-5.27.4.1.tar.xz";
+      sha256 = "1bh2662ghdq5qkvn4347yc2dh6c616qiax4k4yylkf37czqdil77";
+      name = "plasma-vault-5.27.4.1.tar.xz";
     };
   };
   plasma-welcome = {
-    version = "5.27.3";
+    version = "5.27.4.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/plasma-welcome-5.27.3.tar.xz";
-      sha256 = "1m6mpzbcyy7cimhcsbbmk1v86pibcrp86b22dh7pwgrg309ihsm4";
-      name = "plasma-welcome-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/plasma-welcome-5.27.4.1.tar.xz";
+      sha256 = "0rg80rc07q63z0ds4q8lf9yrv3ys9cvjcfwx39ibjy9nrkismrca";
+      name = "plasma-welcome-5.27.4.1.tar.xz";
     };
   };
   plasma-workspace = {
-    version = "5.27.3";
+    version = "5.27.4.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/plasma-workspace-5.27.3.tar.xz";
-      sha256 = "0g710y1l2hpxnjg6r1k60dkvn6gf98fg5yhx72wa2y1in3nkglzl";
-      name = "plasma-workspace-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/plasma-workspace-5.27.4.1.tar.xz";
+      sha256 = "19b5mydi995aa634v57dlc769nmbz6mb2hs8c620gzabjnn0cffb";
+      name = "plasma-workspace-5.27.4.1.tar.xz";
     };
   };
   plasma-workspace-wallpapers = {
-    version = "5.27.3";
+    version = "5.27.4.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/plasma-workspace-wallpapers-5.27.3.tar.xz";
-      sha256 = "1ppsi5ic6yp9wnqwmz37jsmjs3l5jxafjarxa0xasalg69k10k4c";
-      name = "plasma-workspace-wallpapers-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/plasma-workspace-wallpapers-5.27.4.1.tar.xz";
+      sha256 = "0sv58kp088vxqd5dfs3hvc93xlydk7nyxm1ly0xy377r2v3pnkg4";
+      name = "plasma-workspace-wallpapers-5.27.4.1.tar.xz";
     };
   };
   plymouth-kcm = {
-    version = "5.27.3";
+    version = "5.27.4.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/plymouth-kcm-5.27.3.tar.xz";
-      sha256 = "09p6ii29lq08h8999zb1ddbaa4l7piykcr5xmhwir75pi7gnnacg";
-      name = "plymouth-kcm-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/plymouth-kcm-5.27.4.1.tar.xz";
+      sha256 = "0x20dswpy1vg1rh01m7pbicd1fn0rbh5gfaqdlizdcpnd6gjjfh5";
+      name = "plymouth-kcm-5.27.4.1.tar.xz";
     };
   };
   polkit-kde-agent = {
-    version = "1-5.27.3";
+    version = "1-5.27.4.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/polkit-kde-agent-1-5.27.3.tar.xz";
-      sha256 = "1axgqg07xm12qrrww8jvbh8yvhi7pf2x4ssq65qja0zz9kxiahcx";
-      name = "polkit-kde-agent-1-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/polkit-kde-agent-1-5.27.4.1.tar.xz";
+      sha256 = "1ikhrs17ffrsji6phwxhz8b6gxldksjb4625zpin8vkf07v9brr6";
+      name = "polkit-kde-agent-1-5.27.4.1.tar.xz";
     };
   };
   powerdevil = {
-    version = "5.27.3";
+    version = "5.27.4.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/powerdevil-5.27.3.tar.xz";
-      sha256 = "16bcnm56g5amwygzkdz0sy396dfn47n6wiynnvr7nfhpzbfx81y8";
-      name = "powerdevil-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/powerdevil-5.27.4.1.tar.xz";
+      sha256 = "0s6k7kcfa717lcjdlx61h21ldk4fg67is6r2vzcq0507gp3r8jb4";
+      name = "powerdevil-5.27.4.1.tar.xz";
     };
   };
   qqc2-breeze-style = {
-    version = "5.27.3";
+    version = "5.27.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/qqc2-breeze-style-5.27.3.tar.xz";
-      sha256 = "13hd2f08cb6gjdyns1qfszq7sn1ckr78l3lhl6g6yiab3jn1v6b4";
-      name = "qqc2-breeze-style-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/qqc2-breeze-style-5.27.4.tar.xz";
+      sha256 = "0x96xa5j3726i4ci6g51hk364hhcq9xip4jrb1qssb9l0v1324n4";
+      name = "qqc2-breeze-style-5.27.4.tar.xz";
     };
   };
   sddm-kcm = {
-    version = "5.27.3";
+    version = "5.27.4.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/sddm-kcm-5.27.3.tar.xz";
-      sha256 = "0hicpzsyym1r3amd6crz964gk19rhg5z9g87fr6i77r77iavb1ds";
-      name = "sddm-kcm-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/sddm-kcm-5.27.4.1.tar.xz";
+      sha256 = "0l85mk8mj3g5fga6z93w5k88pkpf8wrx6vaf4f1q9lgy2dkm4ylp";
+      name = "sddm-kcm-5.27.4.1.tar.xz";
     };
   };
   systemsettings = {
-    version = "5.27.3";
+    version = "5.27.4.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/systemsettings-5.27.3.tar.xz";
-      sha256 = "0gjh9hny0h2x5cqqsn5scm1k9hjfl3vgpmsjqqc66hb1ac8a9g04";
-      name = "systemsettings-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/systemsettings-5.27.4.1.tar.xz";
+      sha256 = "03kk2bangg9nixdwpyrp2k4wgv3r3d3ymklqfx37b7c25wpiv7az";
+      name = "systemsettings-5.27.4.1.tar.xz";
     };
   };
   xdg-desktop-portal-kde = {
-    version = "5.27.3";
+    version = "5.27.4.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.3/xdg-desktop-portal-kde-5.27.3.tar.xz";
-      sha256 = "0d47kx9y4bfylmn3q4s11vg6fzz1yjlcbxmpgpd9al8nils2ifnd";
-      name = "xdg-desktop-portal-kde-5.27.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/xdg-desktop-portal-kde-5.27.4.1.tar.xz";
+      sha256 = "0hrxlql13yab3w778wgdsr92g65q81qk5dvlqnn0fdc9lbfw5ipg";
+      name = "xdg-desktop-portal-kde-5.27.4.1.tar.xz";
     };
   };
 }
