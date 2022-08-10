From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] elisp packages updates 2022-08-10
Date: Wed, 10 Aug 2022 04:33:01 +0000
Message-ID: <185862.patch.7e20517af0ec@nixpkgs.nixlore.dev>
In-Reply-To: <185862@nixpkgs.nixlore.dev>
References: <185862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185862/commits/7e20517af0ec68beea2036ae3d78929c51e6012b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/elpa-generated.nix   |  202 +-
 .../emacs/elisp-packages/nongnu-generated.nix |   66 +-
 .../elisp-packages/recipes-archive-melpa.json | 3944 +++++++++--------
 3 files changed, 2367 insertions(+), 1845 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix
index 186cfb476a27..a5413e652436 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix
@@ -335,16 +335,16 @@
           license = lib.licenses.free;
         };
       }) {};
-    beacon = callPackage ({ elpaBuild, fetchurl, lib, seq }:
+    beacon = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "beacon";
         ename = "beacon";
-        version = "1.3.3";
+        version = "1.3.4";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/beacon-1.3.3.el";
-          sha256 = "10r4fpf8pcf1qn5ncpm5g7skzba749mrc1ggykq92jlha3q98s02";
+          url = "https://elpa.gnu.org/packages/beacon-1.3.4.tar";
+          sha256 = "1fy76c2x0xpnx7wfpsxfawdlrspan4dbj2157k9sa62i6a1c8f21";
         };
-        packageRequires = [ seq ];
+        packageRequires = [ emacs ];
         meta = {
           homepage = "https://elpa.gnu.org/packages/beacon.html";
           license = lib.licenses.free;
@@ -399,10 +399,10 @@
       elpaBuild {
         pname = "boxy";
         ename = "boxy";
-        version = "1.1.0";
+        version = "1.1.1";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/boxy-1.1.0.tar";
-          sha256 = "17z0amn1klbzvq0z5g20a5gjq5agrrhnkp8amqlqzj7p0p31nbns";
+          url = "https://elpa.gnu.org/packages/boxy-1.1.1.tar";
+          sha256 = "08jb5v93l3y9cx48qhpv20i7kdxvl5dinxj3z0pxkx0ckvml7cvd";
         };
         packageRequires = [ emacs ];
         meta = {
@@ -440,16 +440,16 @@
           license = lib.licenses.free;
         };
       }) {};
-    buffer-env = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
+    buffer-env = callPackage ({ compat, elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "buffer-env";
         ename = "buffer-env";
-        version = "0.3";
+        version = "0.4";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/buffer-env-0.3.tar";
-          sha256 = "0h92pia258fndihnwmnak10ix00dmfanadnsnzbdah3q64416qhz";
+          url = "https://elpa.gnu.org/packages/buffer-env-0.4.tar";
+          sha256 = "0y8ik87dqldhn6q631zp2ln9z5byqgm9icrvr4xrdx6g8mr9c56z";
         };
-        packageRequires = [ emacs ];
+        packageRequires = [ compat emacs ];
         meta = {
           homepage = "https://elpa.gnu.org/packages/buffer-env.html";
           license = lib.licenses.free;
@@ -771,10 +771,10 @@
       elpaBuild {
         pname = "compat";
         ename = "compat";
-        version = "28.1.1.3";
+        version = "28.1.2.0";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/compat-28.1.1.3.tar";
-          sha256 = "11g27n0103j1xmj1s3m49jcqxn4n4wd9pm69i2g3ikijxs1qw18n";
+          url = "https://elpa.gnu.org/packages/compat-28.1.2.0.tar";
+          sha256 = "0gm2drvxdlmc3fjlapb5z8k1ymr6q7mrj9z7mb686jfy931b9mwr";
         };
         packageRequires = [ emacs nadvice ];
         meta = {
@@ -797,6 +797,21 @@
           license = lib.licenses.free;
         };
       }) {};
+    consult-recoll = callPackage ({ consult, elpaBuild, emacs, fetchurl, lib }:
+      elpaBuild {
+        pname = "consult-recoll";
+        ename = "consult-recoll";
+        version = "0.6.2";
+        src = fetchurl {
+          url = "https://elpa.gnu.org/packages/consult-recoll-0.6.2.tar";
+          sha256 = "0ngisaxdsfmjcincxdjrpgj6q6vh4dav7b2bpfls9a7107rb2ycp";
+        };
+        packageRequires = [ consult emacs ];
+        meta = {
+          homepage = "https://elpa.gnu.org/packages/consult-recoll.html";
+          license = lib.licenses.free;
+        };
+      }) {};
     context-coloring = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
       elpaBuild {
         pname = "context-coloring";
@@ -1056,10 +1071,10 @@
       elpaBuild {
         pname = "denote";
         ename = "denote";
-        version = "0.3.1";
+        version = "0.4.0";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/denote-0.3.1.tar";
-          sha256 = "0zdxflmm62gkg6nbrpaxinwb60ghr19pvr3jbgnvbca3bd5yg5wk";
+          url = "https://elpa.gnu.org/packages/denote-0.4.0.tar";
+          sha256 = "031ia1k5fqzq154jhi4icvivhdg8yn7zfkwy81yf0ivcsivri54s";
         };
         packageRequires = [ emacs ];
         meta = {
@@ -1086,10 +1101,10 @@
       elpaBuild {
         pname = "devdocs";
         ename = "devdocs";
-        version = "0.4";
+        version = "0.5";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/devdocs-0.4.tar";
-          sha256 = "05xmxqpp1cpf03y7idpqdsmbj30cissscy80ng5hqc3028kr2jqm";
+          url = "https://elpa.gnu.org/packages/devdocs-0.5.tar";
+          sha256 = "0qyp8lhf76yv2ym7cryvygvf2m9jah5nsl1g79gqjrsin6vlhqka";
         };
         packageRequires = [ emacs ];
         meta = {
@@ -1429,10 +1444,10 @@
       elpaBuild {
         pname = "eldoc";
         ename = "eldoc";
-        version = "1.12.0";
+        version = "1.13.0";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/eldoc-1.12.0.tar";
-          sha256 = "1npggpisqnfkc3gx7dr3pjnif7gf571z7s9g7n6vnb213353qskk";
+          url = "https://elpa.gnu.org/packages/eldoc-1.13.0.tar";
+          sha256 = "0c05dzrs7vrhibj46jpz625482ah6xywji7way6wcvwc711y74fz";
         };
         packageRequires = [ emacs ];
         meta = {
@@ -2333,10 +2348,10 @@
       elpaBuild {
         pname = "javaimp";
         ename = "javaimp";
-        version = "0.8";
+        version = "0.9.1";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/javaimp-0.8.tar";
-          sha256 = "1i6k0yz6r7v774qgnkzinia783fwx73y3brxr31sbip3b5dbpmsn";
+          url = "https://elpa.gnu.org/packages/javaimp-0.9.1.tar";
+          sha256 = "106wn53z39fcna3sv4p0idmjg9lg5lijm5hyb4lbibp4s5yh2y3b";
         };
         packageRequires = [];
         meta = {
@@ -2764,6 +2779,21 @@
           license = lib.licenses.free;
         };
       }) {};
+    minibuffer-header = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
+      elpaBuild {
+        pname = "minibuffer-header";
+        ename = "minibuffer-header";
+        version = "0.5";
+        src = fetchurl {
+          url = "https://elpa.gnu.org/packages/minibuffer-header-0.5.tar";
+          sha256 = "1nw53h34izm0z8njsf6jacc40fhg4x5l8r403ysmw2ps89i80p36";
+        };
+        packageRequires = [ emacs ];
+        meta = {
+          homepage = "https://elpa.gnu.org/packages/minibuffer-header.html";
+          license = lib.licenses.free;
+        };
+      }) {};
     minibuffer-line = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "minibuffer-line";
@@ -2832,10 +2862,10 @@
       elpaBuild {
         pname = "modus-themes";
         ename = "modus-themes";
-        version = "2.4.1";
+        version = "2.5.0";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/modus-themes-2.4.1.tar";
-          sha256 = "0wm4wj2dsv93p8yq7byrwni079caxny9cgn8d5xz0a6g1igqzx4q";
+          url = "https://elpa.gnu.org/packages/modus-themes-2.5.0.tar";
+          sha256 = "0j2mx47fpbqvpwhkdskgrnyj5nzg25sqgxwsdvrvw22c7gxhirxn";
         };
         packageRequires = [ emacs ];
         meta = {
@@ -3100,10 +3130,10 @@
       elpaBuild {
         pname = "num3-mode";
         ename = "num3-mode";
-        version = "1.3";
+        version = "1.4";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/num3-mode-1.3.el";
-          sha256 = "0x2jpnzvpbj03pbmhsny5gygh63c4dbl4g3k0cfs3vh4qmp2dg6w";
+          url = "https://elpa.gnu.org/packages/num3-mode-1.4.tar";
+          sha256 = "01cl5wc5xzf4milq6r5ps2f4ikpkdbdidk880svby9mhiw6agydh";
         };
         packageRequires = [];
         meta = {
@@ -3246,6 +3276,21 @@
           license = lib.licenses.free;
         };
       }) {};
+    org-notify = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
+      elpaBuild {
+        pname = "org-notify";
+        ename = "org-notify";
+        version = "0.1.0";
+        src = fetchurl {
+          url = "https://elpa.gnu.org/packages/org-notify-0.1.0.tar";
+          sha256 = "1ijwlv8493g19cascv7fl23sjljvdcak6pg4y1wbs595mmsmh409";
+        };
+        packageRequires = [ emacs ];
+        meta = {
+          homepage = "https://elpa.gnu.org/packages/org-notify.html";
+          license = lib.licenses.free;
+        };
+      }) {};
     org-real = callPackage ({ boxy, elpaBuild, emacs, fetchurl, lib, org }:
       elpaBuild {
         pname = "org-real";
@@ -3370,10 +3415,10 @@
       elpaBuild {
         pname = "pabbrev";
         ename = "pabbrev";
-        version = "4.2.1";
+        version = "4.2.2";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/pabbrev-4.2.1.el";
-          sha256 = "19v5adk61y8fpigw7k6wz6dj79jwr450hnbi7fj0jvb21cvjmfxh";
+          url = "https://elpa.gnu.org/packages/pabbrev-4.2.2.tar";
+          sha256 = "0iydz8yz866krxv1qv32k88w4464xpymh0wxgrxv6nvniwvhvd0s";
         };
         packageRequires = [];
         meta = {
@@ -3456,6 +3501,21 @@
           license = lib.licenses.free;
         };
       }) {};
+    perl-doc = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
+      elpaBuild {
+        pname = "perl-doc";
+        ename = "perl-doc";
+        version = "0.2";
+        src = fetchurl {
+          url = "https://elpa.gnu.org/packages/perl-doc-0.2.tar";
+          sha256 = "1p5bbkwllh91a0vg5aisqa9kbms7l9vxk14lm09bav952xxn6gdl";
+        };
+        packageRequires = [ emacs ];
+        meta = {
+          homepage = "https://elpa.gnu.org/packages/perl-doc.html";
+          license = lib.licenses.free;
+        };
+      }) {};
     persist = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "persist";
@@ -3475,10 +3535,10 @@
       elpaBuild {
         pname = "phps-mode";
         ename = "phps-mode";
-        version = "0.4.22";
+        version = "0.4.25";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/phps-mode-0.4.22.tar";
-          sha256 = "1094dmvihx0ff7fyjldd2zfn47nq89p6bjp90ma0xf01hf6ggn6c";
+          url = "https://elpa.gnu.org/packages/phps-mode-0.4.25.tar";
+          sha256 = "1sqwh7lkpgwc8m7vrbzjk8vc2p3b9gq6smyz6zx8pq4pf1rqkzrd";
         };
         packageRequires = [ emacs ];
         meta = {
@@ -3505,10 +3565,10 @@
       elpaBuild {
         pname = "plz";
         ename = "plz";
-        version = "0.1";
+        version = "0.2";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/plz-0.1.tar";
-          sha256 = "083qz6kfg4q8xy3vsfwlk2g9vbg8iym2axmyhh54naivrc096ghc";
+          url = "https://elpa.gnu.org/packages/plz-0.2.tar";
+          sha256 = "1b45m9b9gzx5ylpxcppkiikk5lfya7ngiqsap4a7m1b2cr8rqxcj";
         };
         packageRequires = [ emacs ];
         meta = {
@@ -3595,10 +3655,10 @@
       elpaBuild {
         pname = "pulsar";
         ename = "pulsar";
-        version = "0.3.1";
+        version = "0.4.0";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/pulsar-0.3.1.tar";
-          sha256 = "0v3bdw0sgic98b7xj19g37hw1vinanagsbhyf5qpajx3gm2im9wx";
+          url = "https://elpa.gnu.org/packages/pulsar-0.4.0.tar";
+          sha256 = "027kpywdjfd1xm1fxkprbc04iq96lnyzw2f3499wyrfj4vxk2dn2";
         };
         packageRequires = [ emacs ];
         meta = {
@@ -4132,6 +4192,21 @@
           license = lib.licenses.free;
         };
       }) {};
+    shell-command-plus = callPackage ({ elpaBuild, emacs, fetchurl, lib }:
+      elpaBuild {
+        pname = "shell-command-plus";
+        ename = "shell-command+";
+        version = "2.3.2";
+        src = fetchurl {
+          url = "https://elpa.gnu.org/packages/shell-command+-2.3.2.tar";
+          sha256 = "03hmk4gr9kjy3238n0ys9na00py035j9s0y8d87c45f5af6c6g2c";
+        };
+        packageRequires = [ emacs ];
+        meta = {
+          homepage = "https://elpa.gnu.org/packages/shell-command+.html";
+          license = lib.licenses.free;
+        };
+      }) {};
     shen-mode = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "shen-mode";
@@ -4530,10 +4605,10 @@
       elpaBuild {
         pname = "taxy";
         ename = "taxy";
-        version = "0.9";
+        version = "0.10";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/taxy-0.9.tar";
-          sha256 = "1nzafs3yvcnmg07zi345n2yvjsw9wixlybzibnhf5k6jnd0vvpjh";
+          url = "https://elpa.gnu.org/packages/taxy-0.10.tar";
+          sha256 = "1jamry2p3qhswq8prd2g7ljh4yqk0wwblyd9fhnaclakahrn5vi3";
         };
         packageRequires = [ emacs ];
         meta = {
@@ -4545,16 +4620,17 @@
                                       , emacs
                                       , fetchurl
                                       , lib
-                                      , magit-section }:
+                                      , magit-section
+                                      , taxy }:
       elpaBuild {
         pname = "taxy-magit-section";
         ename = "taxy-magit-section";
-        version = "0.9.1";
+        version = "0.10";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/taxy-magit-section-0.9.1.tar";
-          sha256 = "0ybkz5nqjdrg2z9bfd07xg4k49hrl26vsrwz2vqpfbsqqg5vr4pr";
+          url = "https://elpa.gnu.org/packages/taxy-magit-section-0.10.tar";
+          sha256 = "1g58nvpb04ldhn5qnjw2q5idrv6vhlfa0qmb46cvis6bkz46cxkw";
         };
-        packageRequires = [ emacs magit-section ];
+        packageRequires = [ emacs magit-section taxy ];
         meta = {
           homepage = "https://elpa.gnu.org/packages/taxy-magit-section.html";
           license = lib.licenses.free;
@@ -4673,10 +4749,10 @@
       elpaBuild {
         pname = "tramp";
         ename = "tramp";
-        version = "2.5.3";
+        version = "2.5.3.1";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/tramp-2.5.3.tar";
-          sha256 = "16bs90h7b1d188v6glhfp0y4wgxvwn3dl6l4sbswlf1zq3y61zy7";
+          url = "https://elpa.gnu.org/packages/tramp-2.5.3.1.tar";
+          sha256 = "0dqc5gmp20isrlanccvj6nhalmmsfg7bmm690gxfgrbqcc2vj69a";
         };
         packageRequires = [ emacs ];
         meta = {
@@ -4892,10 +4968,10 @@
       elpaBuild {
         pname = "vc-got";
         ename = "vc-got";
-        version = "1.1.2";
+        version = "1.2";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/vc-got-1.1.2.tar";
-          sha256 = "1824d5c217qimsg4aw8adjvv06gkhv5f3918fi0lkhya1jsvfrx9";
+          url = "https://elpa.gnu.org/packages/vc-got-1.2.tar";
+          sha256 = "074di4bchhnpfixkjdis8dwxx6r32j1qypxk647q1z7lvd92j39s";
         };
         packageRequires = [ emacs ];
         meta = {
@@ -5327,10 +5403,10 @@
       elpaBuild {
         pname = "xref";
         ename = "xref";
-        version = "1.4.1";
+        version = "1.5.0";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/xref-1.4.1.tar";
-          sha256 = "1vbpplw0sngymmawi940nlqmncqznb5vp7zi0ib8v66g3y33ijrf";
+          url = "https://elpa.gnu.org/packages/xref-1.5.0.tar";
+          sha256 = "0xl6aiwkjbgs44c3wxk6s85diydm3y5lsd7znb0dhbqb7milid2d";
         };
         packageRequires = [ emacs ];
         meta = {
diff --git a/pkgs/applications/editors/emacs/elisp-packages/nongnu-generated.nix b/pkgs/applications/editors/emacs/elisp-packages/nongnu-generated.nix
index 80809de08ccc..07ffad496c74 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/nongnu-generated.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/nongnu-generated.nix
@@ -49,10 +49,10 @@
       elpaBuild {
         pname = "annotate";
         ename = "annotate";
-        version = "1.7.0";
+        version = "1.7.1";
         src = fetchurl {
-          url = "https://elpa.nongnu.org/nongnu/annotate-1.7.0.tar";
-          sha256 = "0bpicd0m9h1n56ywinfa0wykhx86sxn8i1f2j5vwhwcidap42qaa";
+          url = "https://elpa.nongnu.org/nongnu/annotate-1.7.1.tar";
+          sha256 = "0jyzx5z10mv9b134jz4hkp1mbc9f1ki794cr5na9zwvpd9q3j9iy";
         };
         packageRequires = [];
         meta = {
@@ -144,10 +144,10 @@
       elpaBuild {
         pname = "autothemer";
         ename = "autothemer";
-        version = "0.2.3";
+        version = "0.2.5";
         src = fetchurl {
-          url = "https://elpa.nongnu.org/nongnu/autothemer-0.2.3.tar";
-          sha256 = "10r4lf3nl7mk6yzfcyld5k0njslw8ly2sd0iz1zkzywnv31lsxnd";
+          url = "https://elpa.nongnu.org/nongnu/autothemer-0.2.5.tar";
+          sha256 = "1g07j8fmyqhhas0ci2f9l7i5l238cpb02vr93gyn2a3r3lq6wn4d";
         };
         packageRequires = [ cl-lib dash emacs ];
         meta = {
@@ -296,10 +296,10 @@
       elpaBuild {
         pname = "clojure-mode";
         ename = "clojure-mode";
-        version = "5.14.0";
+        version = "5.15.1";
         src = fetchurl {
-          url = "https://elpa.nongnu.org/nongnu/clojure-mode-5.14.0.tar";
-          sha256 = "1lirhp6m5r050dm73nrslgzdgy6rdbxn02wal8n52q37m2armra2";
+          url = "https://elpa.nongnu.org/nongnu/clojure-mode-5.15.1.tar";
+          sha256 = "14j6v32cbj52n91f7ckbjlam60rszh05r09bwv579p1xs2m7s7q3";
         };
         packageRequires = [ emacs ];
         meta = {
@@ -473,10 +473,10 @@
       elpaBuild {
         pname = "dockerfile-mode";
         ename = "dockerfile-mode";
-        version = "1.5";
+        version = "1.7";
         src = fetchurl {
-          url = "https://elpa.nongnu.org/nongnu/dockerfile-mode-1.5.tar";
-          sha256 = "0dz91i4ak3v0x1v75ibhjjz211k9g6qimz4lxn3x424j7dlpa9f3";
+          url = "https://elpa.nongnu.org/nongnu/dockerfile-mode-1.7.tar";
+          sha256 = "1kb768kv48ypw7fm5xcvkw4pq9mfkvv0bg1inlhfifkb4i9kmz3l";
         };
         packageRequires = [ emacs ];
         meta = {
@@ -1123,10 +1123,10 @@
       elpaBuild {
         pname = "gruvbox-theme";
         ename = "gruvbox-theme";
-        version = "1.26.0";
+        version = "1.27.0";
         src = fetchurl {
-          url = "https://elpa.nongnu.org/nongnu/gruvbox-theme-1.26.0.tar";
-          sha256 = "19q5i0jz01hdn09wwg929yva6278fhyvk68id5p9dyi8h2n73djn";
+          url = "https://elpa.nongnu.org/nongnu/gruvbox-theme-1.27.0.tar";
+          sha256 = "0p36b2rrhizfrj8i86zm810bh0w7qikb5cwpyn106yfvgcv39jl8";
         };
         packageRequires = [ autothemer ];
         meta = {
@@ -1198,10 +1198,10 @@
       elpaBuild {
         pname = "helm";
         ename = "helm";
-        version = "3.8.6";
+        version = "3.8.7";
         src = fetchurl {
-          url = "https://elpa.nongnu.org/nongnu/helm-3.8.6.tar";
-          sha256 = "0h0l36wmzxi03viy0jd3zri84big0syiilvjm639nqhzsr1lbvy2";
+          url = "https://elpa.nongnu.org/nongnu/helm-3.8.7.tar";
+          sha256 = "1n0m061amrzm0xpgqy2mp9vrk2960gqhl5hi6c1smcmm7nxqwz12";
         };
         packageRequires = [ helm-core popup ];
         meta = {
@@ -1213,10 +1213,10 @@
       elpaBuild {
         pname = "helm-core";
         ename = "helm-core";
-        version = "3.8.6";
+        version = "3.8.7";
         src = fetchurl {
-          url = "https://elpa.nongnu.org/nongnu/helm-core-3.8.6.tar";
-          sha256 = "0yzzwdggd37m7kv0gh4amc7l5x0r5x2pxi3lfs36hq2hfsqlfkza";
+          url = "https://elpa.nongnu.org/nongnu/helm-core-3.8.7.tar";
+          sha256 = "1sak74v3gg34zzlbbgvlzvg7gw32fhcbxp5kigigmwvvbj5imgs7";
         };
         packageRequires = [ async emacs ];
         meta = {
@@ -1330,10 +1330,10 @@
       elpaBuild {
         pname = "inf-clojure";
         ename = "inf-clojure";
-        version = "3.2.0";
+        version = "3.2.1";
         src = fetchurl {
-          url = "https://elpa.nongnu.org/nongnu/inf-clojure-3.2.0.tar";
-          sha256 = "1a9hr28l8cxf5j9b5z0mwds4jd36bhdqz9r86c85rylgaibx5ky7";
+          url = "https://elpa.nongnu.org/nongnu/inf-clojure-3.2.1.tar";
+          sha256 = "0p1q51wn67abwhn6qa01f190czaq33nmy4ir1jrcxsny4vnbxvx4";
         };
         packageRequires = [ clojure-mode emacs ];
         meta = {
@@ -1959,10 +1959,10 @@
       elpaBuild {
         pname = "popon";
         ename = "popon";
-        version = "0.7";
+        version = "0.9";
         src = fetchurl {
-          url = "https://elpa.nongnu.org/nongnu/popon-0.7.tar";
-          sha256 = "0sr0cv9jlaj83sgk1cb7wd6r12g6gmzdjzm077gxa6jy9p4qrv0q";
+          url = "https://elpa.nongnu.org/nongnu/popon-0.9.tar";
+          sha256 = "1vnrdjg63fcpgzzc45l9cx67yb2lnk5prfp5js4dpdhz93d14qck";
         };
         packageRequires = [ emacs ];
         meta = {
@@ -2338,10 +2338,10 @@
       elpaBuild {
         pname = "subed";
         ename = "subed";
-        version = "1.0.5";
+        version = "1.0.7";
         src = fetchurl {
-          url = "https://elpa.nongnu.org/nongnu/subed-1.0.5.tar";
-          sha256 = "1wpkwab6scmc9d3bzp5161d8agmcjacpijs8xqb1mpbyvl1jvavc";
+          url = "https://elpa.nongnu.org/nongnu/subed-1.0.7.tar";
+          sha256 = "0js48yar8xgj3wjmlkv3k5208q1zvv74sg4lhk6asiy4cq3pqjia";
         };
         packageRequires = [ emacs ];
         meta = {
@@ -2712,10 +2712,10 @@
       elpaBuild {
         pname = "xah-fly-keys";
         ename = "xah-fly-keys";
-        version = "17.17.20220709145456";
+        version = "17.19.20220806194323";
         src = fetchurl {
-          url = "https://elpa.nongnu.org/nongnu/xah-fly-keys-17.17.20220709145456.tar";
-          sha256 = "1npgdc9f1vj1d9nyfh30vskybqs2lwhd31b2a7i79ifrxs48kqr4";
+          url = "https://elpa.nongnu.org/nongnu/xah-fly-keys-17.19.20220806194323.tar";
+          sha256 = "1cflsvp1cpyr3zsj2dij3mc36lprwjdhrvxx2k8ilavhzi4dn64v";
         };
         packageRequires = [ emacs ];
         meta = {
diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index ff65a903ed3c..48f2183fcb80 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -285,11 +285,11 @@
   "repo": "jdtsmith/abridge-diff",
   "unstable": {
    "version": [
-    20220419,
-    2358
+    20220716,
+    1641
    ],
-   "commit": "996d921da0a0ee651b3486c2afe29447f48be50f",
-   "sha256": "19k23326dwnnbf8gdm1b8zm1p8qx0515ak939vdp6falhqa9x4rn"
+   "commit": "994bd47a8de5200018450ea19a610782eff3fafc",
+   "sha256": "0zzsagar75yw0i56djc2x9f95fdji39bnv0qkr226nh77bp0kjhx"
   },
   "stable": {
    "version": [
@@ -1263,8 +1263,8 @@
    "deps": [
     "popup"
    ],
-   "commit": "6b502df6940587dae2dfbd349c22dfd44c803a86",
-   "sha256": "0q4cf4w0gm933ph4r2glw40vgfiz1v9r043w6lms3z2a0b3p6sdb"
+   "commit": "23af25e3f1629755b1b245364fbb93bf4ba933b9",
+   "sha256": "08w63a5zawa1myf7a34qacjf0r17x0yk6lsqxip6y3hyg1ms8lmr"
   }
  },
  {
@@ -1305,11 +1305,11 @@
   "repo": "tam17aki/ace-isearch",
   "unstable": {
    "version": [
-    20210830,
-    746
+    20220809,
+    1748
    ],
-   "commit": "8439136206a42e41ef95af923e0dc3bbd4fa306c",
-   "sha256": "00mqd02l3fx5jicjwm27xwmr98l3f8v08q4jfxdzh1cjqpi8c5pp"
+   "commit": "a24bfc626100f183dbad016bd7723eb12e238534",
+   "sha256": "00p8nh7084ifjiqzvm8zy0x0dqdz6i9qym9pfi7db2js17ym8pjc"
   },
   "stable": {
    "version": [
@@ -1840,14 +1840,14 @@
   "repo": "emacsorphanage/adoc-mode",
   "unstable": {
    "version": [
-    20220529,
-    551
+    20220720,
+    622
    ],
    "deps": [
     "markup-faces"
    ],
-   "commit": "cacd4e8f6773da85ebe17b733eb5e74f2f7c379c",
-   "sha256": "08w8xirp2frkap74d646j6pbaby72j1233hlz0nk3pzlh0lglzc0"
+   "commit": "e0d08ee6d29289a475796e22b2298b028c02b408",
+   "sha256": "1dp3av91rwq87vfgwpgi622imbv0z79znnfx0r6f5i06xn1ag5bv"
   },
   "stable": {
    "version": [
@@ -1899,8 +1899,8 @@
    "deps": [
     "consult"
    ],
-   "commit": "e8cb221892ae4d82fc52fffb72b45b5b89ada334",
-   "sha256": "0gwg60c3f2ypjwpai3j4dhzdjn29lxskf3s0nw75pnipngf0sh9r"
+   "commit": "0162da0aab3b30412eee5ebf68427361fc8fc26d",
+   "sha256": "0sr11l9mxz3679q3rhj6gw1w9g202i9iigjszjilxx7y2vyccx7s"
   },
   "stable": {
    "version": [
@@ -2047,11 +2047,11 @@
   "repo": "takaxp/ah",
   "unstable": {
    "version": [
-    20201213,
-    218
+    20220730,
+    1058
    ],
-   "commit": "869219e7853510aeb00af3580aede0e5d49b324a",
-   "sha256": "02i6nrkbqf1bj2m4h81p5z1mi9lm92g9vm1mi6qny83zs64m2607"
+   "commit": "8e12223f0f423e7fa882cc049a25af6db755902d",
+   "sha256": "06cxg7x34qfw8m5zj4dpapcbwka4i11qn065753zwzbqfikwwl11"
   }
  },
  {
@@ -2371,16 +2371,16 @@
   "repo": "jwiegley/alert",
   "unstable": {
    "version": [
-    20200303,
-    2118
+    20220808,
+    510
    ],
    "deps": [
     "cl-lib",
     "gntp",
     "log4e"
    ],
-   "commit": "7046393272686c7a1a9b3e7f7b1d825d2e5250a6",
-   "sha256": "1s93ijkax0s78qn79c364ainmq7jq4gc95akl9wra642ql6hz3iq"
+   "commit": "fb92919739b35ec6e9e6db56ca7c10cf7ef1329d",
+   "sha256": "1yik54ksk1al4kb2m0nc1xmcz8333h45c5w9qfg1w23mfg52g11y"
   },
   "stable": {
    "version": [
@@ -2489,11 +2489,11 @@
   "repo": "domtronn/all-the-icons.el",
   "unstable": {
    "version": [
-    20220628,
-    2233
+    20220801,
+    1541
    ],
-   "commit": "9c90dbaa31a2fdc163e4394514bf9ee359e46ee5",
-   "sha256": "0sx1xj9fspv560h23h7hmg3kwcc5vjk337i6ic3c3vl94zhd92r2"
+   "commit": "6f876fa11ef64af20d9b2a44fdabac6446de51ba",
+   "sha256": "1n975ziy5wyfnmmpak1vsj7nqzm5ciw811pcg7rdmc2ljlc90n5p"
   },
   "stable": {
    "version": [
@@ -2908,8 +2908,8 @@
   "repo": "pythonic-emacs/anaconda-mode",
   "unstable": {
    "version": [
-    20211122,
-    817
+    20220717,
+    1956
    ],
    "deps": [
     "dash",
@@ -2917,8 +2917,8 @@
     "pythonic",
     "s"
    ],
-   "commit": "cbea0fb3182321d34ff93981c5a59f8dd72d82a5",
-   "sha256": "0ajmqa60avwmlx9c63rirfb5mjqhbcxf2x15mnxr6a1rlzcylxg6"
+   "commit": "160e4e7185881233d96da6722332bd6d038187a9",
+   "sha256": "0rk540wrpgkibrjzjr0dbaw6l0gaiq5szqld2xj9y8q020ixrgr4"
   },
   "stable": {
    "version": [
@@ -3229,11 +3229,11 @@
   "repo": "bastibe/annotate.el",
   "unstable": {
    "version": [
-    20220707,
-    1207
+    20220809,
+    846
    ],
-   "commit": "4c697e70e882657aaf9072d9703c6142e931b265",
-   "sha256": "1brm6qp3zcprr9s7v1q4jd2wzbnv2dvx2krv754jzdiw3lm92arf"
+   "commit": "0f4ffd5c1c9f92fea6961699287f3dd124b88aad",
+   "sha256": "00w5lrq6mg95q2kds2b7lipzs4h0w9pg2nwk76lw5gajk6qlnzpi"
   },
   "stable": {
    "version": [
@@ -3271,8 +3271,8 @@
     20200914,
     644
    ],
-   "commit": "5d30d8e7a25dfced02edefd82699f1f7b6f79316",
-   "sha256": "022jzidrgx66k40i25wd49p8q9gh8x7s2m7qnxpqcfjbmgdy624p"
+   "commit": "5d2d77abbc0c97f5b23d7089797c3ef8796508dc",
+   "sha256": "1ayprcd7alryqz89p5gi3wawbc72210r7j8jw7naind7wwkjz386"
   },
   "stable": {
    "version": [
@@ -3633,11 +3633,11 @@
   "repo": "wanderlust/apel",
   "unstable": {
    "version": [
-    20220427,
-    1121
+    20220720,
+    1308
    ],
-   "commit": "6947dc4605ebbb87762edf7051a78a3f7b5f17c5",
-   "sha256": "0qfmnrr9v7r78amvi6qd3a3qyiy1hk0jqhj4bmsabifxwlsmbzlb"
+   "commit": "82eb2325bd149dc57b43a9ce9402c6c6183e4052",
+   "sha256": "0qiw19pn1cs8y571irw7bjdygkvwan9ch2i1dg139dri4b6q1il6"
   }
  },
  {
@@ -3919,8 +3919,8 @@
     20220527,
     632
    ],
-   "commit": "cb48fee04cb0cbb26f760a3b95649f7dac78c6ec",
-   "sha256": "088rcqlwhdcaal99cbwsfg93nvzil2kix28zib2lxv6lfapjpzwp"
+   "commit": "4116be5ddab61d7f2366d5efcd23baa7519e6e84",
+   "sha256": "1c7n4072l2aw9ilfln4vv90z19lw9i9gkrr8bwj87b8nh15q239s"
   },
   "stable": {
    "version": [
@@ -4164,26 +4164,26 @@
   "repo": "zkry/asm-blox",
   "unstable": {
    "version": [
-    20220124,
-    1430
+    20220808,
+    128
    ],
    "deps": [
     "yaml"
    ],
-   "commit": "47aa63d320c39f8566a8d95c61f27383f561b001",
-   "sha256": "0rc0m0w8z5mz0mkyh05kjcnz9wzjvs92ygyh934zwl8a3lk566sk"
+   "commit": "d511ec0e24a081f1aa691c19cd38c8e0a90cb87e",
+   "sha256": "1yydjlc4x86fl1n9g9z4a4w9kqqgpvzfd2n7n4qqk07kwcf7nxmc"
   },
   "stable": {
    "version": [
     0,
-    2,
-    3
+    3,
+    0
    ],
    "deps": [
     "yaml"
    ],
-   "commit": "8bc20ab442765dffc6c710c1922757c2df3675a4",
-   "sha256": "1b9iqbwc7g2z9k413mb01s1qzzshfmxs25pn2m0l1z26fc81dch0"
+   "commit": "d73e111a0b96d335e9bca69a234bd0004dfe36f9",
+   "sha256": "1f19822ygyn07lpzfvvxhk49cjk2lc5zam1wd59whfqmpl93s0y3"
   }
  },
  {
@@ -4212,14 +4212,14 @@
   "repo": "phillord/assess",
   "unstable": {
    "version": [
-    20200211,
-    1817
+    20220719,
+    1904
    ],
    "deps": [
     "m-buffer"
    ],
-   "commit": "5bac045b273623772b6a2d820997d50f7ab4e466",
-   "sha256": "0mq59wz9anvywazl7d01fis1z7z7fsp9c7pymrc8rgmz77xpwnqx"
+   "commit": "44083d94feb45d3636f7ee6c55e0ef6bbb32b938",
+   "sha256": "1mgx6sism6l1mwmz81fq6wcxkxlbyn4k6p8nl0v8xc1zsh2mn8m0"
   },
   "stable": {
    "version": [
@@ -4274,11 +4274,11 @@
   "repo": "jwiegley/emacs-async",
   "unstable": {
    "version": [
-    20220630,
-    57
+    20220807,
+    1541
    ],
-   "commit": "7f4ed1e8b44e0b88eadb2efeeaf97f32c38f14c4",
-   "sha256": "08d1sv97xhk20r7xgb9mxlvdzlj5x7pi542fdm5nrz2s47y4w0xg"
+   "commit": "6d164db151c4ab68242662342f71741b8594762f",
+   "sha256": "08njlpivli93jc8z5sklwas6m1mjizsn8m46dfsswwnxpsl3zsd7"
   },
   "stable": {
    "version": [
@@ -4463,15 +4463,15 @@
   "repo": "alpha22jp/atomic-chrome",
   "unstable": {
    "version": [
-    20210221,
-    59
+    20220723,
+    113
    ],
    "deps": [
     "let-alist",
     "websocket"
    ],
-   "commit": "c73367d8aa660f2b3c3f70ef5c39f5b502d60404",
-   "sha256": "07bw5fjmszxsvvcb0415zfawfmzqwj0qdvaigxrbb5rinazwb0pn"
+   "commit": "061958ab96c31085b5daf449b1d826b052777b59",
+   "sha256": "0jfmw11d18v8qjcqcfkcmq66ccaa97jq7y5v7m67kf2hcawxk2a4"
   },
   "stable": {
    "version": [
@@ -4530,14 +4530,14 @@
   "repo": "tsuu32/auctex-cluttex",
   "unstable": {
    "version": [
-    20210226,
-    302
+    20220730,
+    1100
    ],
    "deps": [
     "auctex"
    ],
-   "commit": "9a15742a6de1285831329eac93f9e35752472685",
-   "sha256": "1ra2qkr9wadnx5aqg6paxk8w4h9m6c4jrl4b7zb5l6s1csw1llj1"
+   "commit": "f4012ac86e612eac7662c62afd946e59b3b405bd",
+   "sha256": "163p1x5zrw39cq2l7vf4zf8283a0bsg9wfs25yvs77dlgsvzvb5c"
   },
   "stable": {
    "version": [
@@ -4753,11 +4753,11 @@
   "repo": "ccrusius/auth-source-xoauth2",
   "unstable": {
    "version": [
-    20220628,
-    2232
+    20220804,
+    2219
    ],
-   "commit": "8bbfd9395a2dc397639ec265299ccaadb71aeebc",
-   "sha256": "1csqsp960w1i0pw5z3hagb7kv0hx9nf8h1b5ifljwjgnbpirhs46"
+   "commit": "5d1adfa649bb5a9df20a2fa89f235a55a64b52e4",
+   "sha256": "06ssvsqac1vlbay9yp1fidbils56dwfgbzwk4nrnr5qxnl2rd370"
   },
   "stable": {
    "version": [
@@ -5640,28 +5640,28 @@
   "repo": "jasonm23/autothemer",
   "unstable": {
    "version": [
-    20220106,
-    416
+    20220809,
+    906
    ],
    "deps": [
     "cl-lib",
     "dash"
    ],
-   "commit": "1dbc06ad430c51b5ec1a602a808ee46b9bd4bafa",
-   "sha256": "09kx27dr7pw6aa2yx7p04z6xc4nn277d2n4g0r6smwacjh803ljs"
+   "commit": "3223cd8867fb75a109e41ccce98ab0e89d0a4f1b",
+   "sha256": "1rwz8hdmycmvak1w5sriwf1pwahham77vyab6jngdw8x9ngxabnx"
   },
   "stable": {
    "version": [
     0,
     2,
-    2
+    5
    ],
    "deps": [
     "cl-lib",
     "dash"
    ],
-   "commit": "8c467f57571c154129d660dfccebd151c998f2d9",
-   "sha256": "0cd2pqh6k32sjidkcd8682y4l6mx52xw4a05f38kk8nsrk28m74k"
+   "commit": "3223cd8867fb75a109e41ccce98ab0e89d0a4f1b",
+   "sha256": "1rwz8hdmycmvak1w5sriwf1pwahham77vyab6jngdw8x9ngxabnx"
   }
  },
  {
@@ -6320,11 +6320,11 @@
   "repo": "base16-project/base16-emacs",
   "unstable": {
    "version": [
-    20220713,
-    402
+    20220725,
+    353
    ],
-   "commit": "6f37e4a849a84a41c4404a15d1bac57cbf912324",
-   "sha256": "0y0yw6wnsfkmv8nrl2a0v6l0aiqc9bjhiwxjz4l8ncbp0gkvad1y"
+   "commit": "36cd6ed044ee37e399fc5d0db8070ae79fb06800",
+   "sha256": "1v0i80iydmzrd8z1ri1dmg9bqj13xvr21lwvaqpq9jxh7iq1b9a8"
   },
   "stable": {
    "version": [
@@ -6761,14 +6761,11 @@
   "repo": "Malabarba/beacon",
   "unstable": {
    "version": [
-    20190104,
-    1931
-   ],
-   "deps": [
-    "seq"
+    20220730,
+    100
    ],
-   "commit": "370c21c76be9d7600d98e9666cda56f47610cbb0",
-   "sha256": "057xjfqcxm3m6fdgv238lxqg33rn4f34lisw0dl04k4vwq9g091r"
+   "commit": "85261a928ae0ec3b41e639f05291ffd6bf7c231c",
+   "sha256": "0gp68ngzdyxz65wnijrj273wxrzdvkf35i0ww5sqszbin2vyxv4l"
   },
   "stable": {
    "version": [
@@ -6791,14 +6788,14 @@
   "repo": "Titan-C/cardano.el",
   "unstable": {
    "version": [
-    20220711,
-    911
+    20220718,
+    1440
    ],
    "deps": [
     "dash"
    ],
-   "commit": "a3ebdcdd91d32f044b68541a00e162396e4acb38",
-   "sha256": "1jmlg5rbgam3s9n7blmk2b9r9ggzdvsbry1fdsx5gipymbldx1gg"
+   "commit": "40d04a0baf5c3d1087b18cc03595c573a1b5891d",
+   "sha256": "1z2kvv5im24h7hqmz2yhpar6d6cp4hzhzk6kxgrdrwgywpaf0bdx"
   }
  },
  {
@@ -6841,11 +6838,11 @@
   "repo": "DamienCassou/beginend",
   "unstable": {
    "version": [
-    20220409,
-    846
+    20220803,
+    1431
    ],
-   "commit": "bbcfdc0909c20ddee41e95b7ade7de63af73b220",
-   "sha256": "06z0c2ryq8j3sd3m5pph5l6qnxy51bdqy6b8ya3z94qa63xm3ksb"
+   "commit": "eb77d82dc88846c5715353b7fd99c9030a2e2ee7",
+   "sha256": "0xswh4wfrnwzwsrxmfsvfm1bcdviwfs2hhdark62l37s5xx6dcc9"
   },
   "stable": {
    "version": [
@@ -7383,15 +7380,15 @@
   "repo": "jwiegley/use-package",
   "unstable": {
    "version": [
-    20171204,
-    2010
+    20220807,
+    1556
    ],
    "deps": [
     "bind-key",
     "key-chord"
    ],
-   "commit": "0ad5d9d5d8a61517a207ab04bf69e71c081149eb",
-   "sha256": "112g1944iirjlvfw8fxwd1iy6z8yfawf4qz5jv3aj087cxli55ww"
+   "commit": "e5f64cc6d9d0df3721b319eeecca1f4f49ea86a3",
+   "sha256": "1108x07jf9cfgi5wyy18v0dr6vjpssl19032q9g0vci5mpi5k123"
   },
   "stable": {
    "version": [
@@ -7415,11 +7412,11 @@
   "repo": "jwiegley/use-package",
   "unstable": {
    "version": [
-    20210210,
-    1609
+    20220809,
+    42
    ],
-   "commit": "0ad5d9d5d8a61517a207ab04bf69e71c081149eb",
-   "sha256": "112g1944iirjlvfw8fxwd1iy6z8yfawf4qz5jv3aj087cxli55ww"
+   "commit": "e5f64cc6d9d0df3721b319eeecca1f4f49ea86a3",
+   "sha256": "1108x07jf9cfgi5wyy18v0dr6vjpssl19032q9g0vci5mpi5k123"
   },
   "stable": {
    "version": [
@@ -8109,8 +8106,8 @@
   "repo": "boogie-org/boogie-friends",
   "unstable": {
    "version": [
-    20220704,
-    1741
+    20220726,
+    1637
    ],
    "deps": [
     "cl-lib",
@@ -8119,8 +8116,8 @@
     "flycheck",
     "yasnippet"
    ],
-   "commit": "e162f0d89fbc9d55da7d4a6059449449afc29f3b",
-   "sha256": "1glcszq0mf63z45dhny02vyxx1shlan0cxg22r2hrm2p36lm8nkm"
+   "commit": "0a736ab6e9669e755141db5afefbfe8cd5df6961",
+   "sha256": "0mg5w8zvavw4g9iaivsbg1r42vzjjcbzq0zprwl0x09p8z23drga"
   }
  },
  {
@@ -8226,15 +8223,15 @@
   "repo": "emacscollective/borg",
   "unstable": {
    "version": [
-    20220611,
-    1724
+    20220803,
+    1958
    ],
    "deps": [
     "epkg",
     "magit"
    ],
-   "commit": "c8b5ee24a289848a8c100bf04e29ae56130d0cf4",
-   "sha256": "1n766s994kymppgn2gmv2qx7gm5wka5wcwhby1kpv7b2zq3xx9hr"
+   "commit": "47122b6559f4990c03e0b26d6e123e7f9f46525b",
+   "sha256": "00ihsfsinjy0cvgb64chixffv6afb5qj5sidq6699g79xpvdhp1i"
   },
   "stable": {
    "version": [
@@ -8419,14 +8416,14 @@
   "url": "https://bitbucket.org/MikeWoolley/brf-mode",
   "unstable": {
    "version": [
-    20220710,
-    2116
+    20220807,
+    1438
    ],
    "deps": [
     "fringe-helper"
    ],
-   "commit": "1aaf5b237a2bd550dceff6d76c56e4bf3365ca25",
-   "sha256": "0pkxp9c9jqrh91jmscsl3b7r892mbb9aid9iqk78cr29zn6q44g5"
+   "commit": "8f86b980d450e44cd29d24e66c30ff079c6b9982",
+   "sha256": "13jl2ppc8yn8nkwg0xix7cfmgfy34grw4rlask39mdis0jkwazk6"
   },
   "stable": {
    "version": [
@@ -8436,8 +8433,8 @@
    "deps": [
     "fringe-helper"
    ],
-   "commit": "1aaf5b237a2bd550dceff6d76c56e4bf3365ca25",
-   "sha256": "0pkxp9c9jqrh91jmscsl3b7r892mbb9aid9iqk78cr29zn6q44g5"
+   "commit": "8f86b980d450e44cd29d24e66c30ff079c6b9982",
+   "sha256": "13jl2ppc8yn8nkwg0xix7cfmgfy34grw4rlask39mdis0jkwazk6"
   }
  },
  {
@@ -8725,11 +8722,14 @@
   "repo": "astoff/buffer-env",
   "unstable": {
    "version": [
-    20220606,
-    1330
+    20220728,
+    1835
+   ],
+   "deps": [
+    "compat"
    ],
-   "commit": "fc98ca9e2a8b6edcec7199bf52eaf1848bd3e35c",
-   "sha256": "1i629jdlp3lxjk3awarx64s7czbzg15yy101ns9hrjk914bvskbc"
+   "commit": "7c176d043445ea94fe924a715158c25b91ec4776",
+   "sha256": "0badxbj4whqcz8pkwzhp2fxppgcfqrrf0cciwnxy1nyamcrf0y7z"
   }
  },
  {
@@ -8740,11 +8740,14 @@
   "repo": "killdash9/buffer-flip.el",
   "unstable": {
    "version": [
-    20220708,
-    1751
+    20220718,
+    10
    ],
-   "commit": "5b85c1cfd37b60c7419e1d4bf8931ea04c0db743",
-   "sha256": "02qxwhrcfmrsbrh90fjxf97rpqqj92p32hjhpyi17y9ky1g5x68x"
+   "deps": [
+    "cl-lib"
+   ],
+   "commit": "dda0cbcd202cdadf322942f9637a11ed92525756",
+   "sha256": "1m67xgka4pwk7dl9b4rlhckghv0mafhghbig2vrdpj44xzgiy05m"
   },
   "stable": {
    "version": [
@@ -8948,8 +8951,8 @@
   "repo": "alphapapa/bufler.el",
   "unstable": {
    "version": [
-    20220711,
-    1909
+    20220726,
+    1658
    ],
    "deps": [
     "dash",
@@ -8958,8 +8961,8 @@
     "map",
     "pretty-hydra"
    ],
-   "commit": "23132ffed65d78c0bf5ab2c4c6385d009db496ec",
-   "sha256": "15zam24zz4pb4zq20wzp3j31cg87fdwxn4bzn9mrm4q466rbldl7"
+   "commit": "5e8f02c3a454d6d43c18851023d6ac6ae470c31f",
+   "sha256": "1m7x5zksjfyh254mvsl9va5jqr76niyf54djjiacnrlpqnn3bf2s"
   },
   "stable": {
    "version": [
@@ -9326,11 +9329,11 @@
   "repo": "jorgenschaefer/emacs-buttercup",
   "unstable": {
    "version": [
-    20220619,
-    2214
+    20220629,
+    2119
    ],
-   "commit": "42df1faa653f2765941f478167dafac059dc3a57",
-   "sha256": "1s9ps7a4459hgvpdslzvkhq3gsdj600l2h9jsxrfbam7lxkp7v35"
+   "commit": "62176a39ee6aa990c96e97c13ee4992355f0a122",
+   "sha256": "0j9qaa45r14kyqv44jhnygc03xzvw2k7rfaai99v7xl6a6aj4p8k"
   },
   "stable": {
    "version": [
@@ -10007,11 +10010,11 @@
   "repo": "minad/cape",
   "unstable": {
    "version": [
-    20220714,
-    1350
+    20220804,
+    2211
    ],
-   "commit": "c36d7405db24e15d1ad019b549b0fc5a2944f66c",
-   "sha256": "08bai91v6nr8h7kixxsji6wdf06bk20im51s85r2h076ps25y4wp"
+   "commit": "ab2f4ec9ec778d256c7e4b3490ecd50269c422f0",
+   "sha256": "1ivhf9xvhxz8k53fk2m03s4967hcyghacgrbg7sc0mywhdf0ba1f"
   },
   "stable": {
    "version": [
@@ -10033,8 +10036,8 @@
     20210707,
     2310
    ],
-   "commit": "5e029f5af4c2dc912f6add122c29cae8992c4fb5",
-   "sha256": "03z4img3gafx8az5z3jlj9khb617y206ly8z9d1299zgywk2bryf"
+   "commit": "a41bf576b2d4f27696e9366e69072359138612c2",
+   "sha256": "03ag1lzclyx0khz5cai4x1a0zqkllp1xmhgyfj27lla8qr18y8vg"
   },
   "stable": {
    "version": [
@@ -10076,6 +10079,55 @@
    "sha256": "04pld093g14dq139ghbvk67xs1fam729m8az4mkyp3f369gwz3y0"
   }
  },
+ {
+  "ename": "cardano-tx",
+  "commit": "7979d0bfcd5a7492b5943355615b0cfcf767ce08",
+  "sha256": "1lbxkvcsmffppk5ryxhwjdwm60k45a3yjysragh1n0bpyvkqgj1l",
+  "fetcher": "github",
+  "repo": "Titan-C/cardano.el",
+  "unstable": {
+   "version": [
+    20220718,
+    1440
+   ],
+   "deps": [
+    "bech32",
+    "cbor",
+    "emacsql",
+    "emacsql-sqlite3",
+    "f",
+    "helm",
+    "readable-numbers",
+    "yaml",
+    "yaml-mode",
+    "yasnippet"
+   ],
+   "commit": "40d04a0baf5c3d1087b18cc03595c573a1b5891d",
+   "sha256": "1z2kvv5im24h7hqmz2yhpar6d6cp4hzhzk6kxgrdrwgywpaf0bdx"
+  }
+ },
+ {
+  "ename": "cardano-wallet",
+  "commit": "7a53b6e81d08b4671b0e8ba9e552d33621e5cbc9",
+  "sha256": "1x74gc7n3dw0ixsgz23v10rwhfxkchx29q6vd5lw4b3f9326l466",
+  "fetcher": "github",
+  "repo": "Titan-C/cardano.el",
+  "unstable": {
+   "version": [
+    20220718,
+    1434
+   ],
+   "deps": [
+    "cardano-tx",
+    "dash",
+    "readable-numbers",
+    "yaml",
+    "yaml-mode"
+   ],
+   "commit": "40d04a0baf5c3d1087b18cc03595c573a1b5891d",
+   "sha256": "1z2kvv5im24h7hqmz2yhpar6d6cp4hzhzk6kxgrdrwgywpaf0bdx"
+  }
+ },
  {
   "ename": "cargo",
   "commit": "e997b356b009b3d2ab467fe49b79d728a8cfe24b",
@@ -10084,14 +10136,14 @@
   "repo": "kwrooijen/cargo.el",
   "unstable": {
    "version": [
-    20220707,
-    1403
+    20220717,
+    1129
    ],
    "deps": [
     "markdown-mode"
    ],
-   "commit": "0b9821b029f49654565edffdbfd68ca0f6ca9434",
-   "sha256": "1gq0g75cj92aabh6pviixwka5biz88cwajdgab94bphmpk7zags7"
+   "commit": "7bd3682456bcd666ae550224487e63c0106a7cf9",
+   "sha256": "17fplf8cr9lgx59fz9f0zm65sz8a5bdjzbkf7x6wbzpp1clnc4m9"
   },
   "stable": {
    "version": [
@@ -10129,11 +10181,11 @@
   "repo": "peterstuart/cargo-transient",
   "unstable": {
    "version": [
-    20220714,
-    128
+    20220730,
+    154
    ],
-   "commit": "69b56ef92cac91384b21dbeed370646285288517",
-   "sha256": "0l7hi0cmnd2pf7bz36rwjjzhlbx37lyii7bps5mw90zdcwm55azq"
+   "commit": "1755da9c1cedde6026a0a9e7fd0fe98ed2d30dbb",
+   "sha256": "1bidbpak7w16dw78sgwx8kb75kvib6s15cnl8akzxsdx69r9k207"
   }
  },
  {
@@ -10415,14 +10467,14 @@
   "repo": "Titan-C/cardano.el",
   "unstable": {
    "version": [
-    20220623,
-    22
+    20220802,
+    1008
    ],
    "deps": [
     "dash"
    ],
-   "commit": "a3ebdcdd91d32f044b68541a00e162396e4acb38",
-   "sha256": "1jmlg5rbgam3s9n7blmk2b9r9ggzdvsbry1fdsx5gipymbldx1gg"
+   "commit": "40d04a0baf5c3d1087b18cc03595c573a1b5891d",
+   "sha256": "1z2kvv5im24h7hqmz2yhpar6d6cp4hzhzk6kxgrdrwgywpaf0bdx"
   }
  },
  {
@@ -10451,8 +10503,8 @@
     20210501,
     820
    ],
-   "commit": "c664b26d0861621ac86b5b5f47835dd84f06dc93",
-   "sha256": "1qis1wmqdllzj46nsnlqskk0lld1bgn858gk8l03gcy92jrlh1bg"
+   "commit": "3ed86d42717ab2a54ec8de6ab32d552dc0a4c3b0",
+   "sha256": "12fjhp10zvlymgamgzmhl0g4bs6ix731b6s8xjmzhwjvzavcsclg"
   }
  },
  {
@@ -10500,8 +10552,8 @@
     20200904,
     1431
    ],
-   "commit": "c664b26d0861621ac86b5b5f47835dd84f06dc93",
-   "sha256": "1qis1wmqdllzj46nsnlqskk0lld1bgn858gk8l03gcy92jrlh1bg"
+   "commit": "3ed86d42717ab2a54ec8de6ab32d552dc0a4c3b0",
+   "sha256": "12fjhp10zvlymgamgzmhl0g4bs6ix731b6s8xjmzhwjvzavcsclg"
   }
  },
  {
@@ -10512,14 +10564,11 @@
   "repo": "cdominik/cdlatex",
   "unstable": {
    "version": [
-    20220701,
-    1236
-   ],
-   "deps": [
-    "auctex"
+    20220808,
+    1414
    ],
-   "commit": "4c392765e123f9c5481e7d113486a6acf720ab13",
-   "sha256": "0dg69rj9zbjvw9qm3lpx46vhp3zgcc3njbvp2dhpqkvya6jnzrnk"
+   "commit": "6fc8a1f2949b1b58b2ef9a56b3417490f1ca3b61",
+   "sha256": "1364prn41fypbr7j985mpbdr0ra4p8niwmrc5xi2s6sr367a2dki"
   },
   "stable": {
    "version": [
@@ -10797,8 +10846,8 @@
     20171115,
     2108
    ],
-   "commit": "7c4d31c94a982852f61043ce00c61b0f4be0e689",
-   "sha256": "1afc53bgm7b4i5bwz9w17nl804q34qy5sh53in1f2402042y2qd0"
+   "commit": "72e8af1887116a7ee609b1d5f24ecd459388349f",
+   "sha256": "1j9zf96mlk5yw8xcc0inkxcqwn6iyhvp169di05y3i87qdwv3wmr"
   },
   "stable": {
    "version": [
@@ -10953,17 +11002,17 @@
     20220318,
     1007
    ],
-   "commit": "c44b4e950af73dd82805181da5473db2c93e2eaf",
-   "sha256": "0jbpl17f5jdil9slv92ldvq4b60zpgr60cv0rk4qf3nwm4ijpk21"
+   "commit": "2b930905c23f1cd2fcf3ecad558fde5b708ea1a8",
+   "sha256": "0rjaj1y2nax40j41b8wz32lx0znhr1vvx6x9cf477c8rd9sbfxhj"
   },
   "stable": {
    "version": [
     1,
     3,
-    6
+    7
    ],
-   "commit": "25afa64a35780b7d870a6c2467a404ea67d6d23f",
-   "sha256": "0jwyq878bayw4qx25ifc1gabsvg0xilsizg73lkwj06qzag2x0s9"
+   "commit": "2b930905c23f1cd2fcf3ecad558fde5b708ea1a8",
+   "sha256": "0rjaj1y2nax40j41b8wz32lx0znhr1vvx6x9cf477c8rd9sbfxhj"
   }
  },
  {
@@ -11119,10 +11168,10 @@
  },
  {
   "ename": "cheatsheet",
-  "commit": "0d2cd657fcadb2dd3fd12864fe94a3465f8c9bd7",
-  "sha256": "11z3svlzvmhdy0pkxbx9qz9bnq056cgkbfyw9z34aq1yxazi2cpq",
+  "commit": "9a291d6a7f4217d8453311fc19d65df14cb098f4",
+  "sha256": "0iyhkkxdw252k39dkc3559x8bjyyd5wz27hrmfnaqi50v5dd3hvf",
   "fetcher": "github",
-  "repo": "darksmile/cheatsheet",
+  "repo": "mykyta-shyrin/cheatsheet",
   "unstable": {
    "version": [
     20170126,
@@ -11476,8 +11525,8 @@
     "seq",
     "ts"
    ],
-   "commit": "85f1642d27e92cc393806a2b9a42044151b563ac",
-   "sha256": "022l6p2sxivrsk38ri4ay3492qjmiksfkl6wqqaal96nq3amz8qp"
+   "commit": "a8f05bcd051e6c1a1b247c3083be3db9c95c4b8c",
+   "sha256": "1cc9cwrs6k9cqvzk60g9lbs9rc3csqnlam53jyi7hy4wg784paxf"
   },
   "stable": {
    "version": [
@@ -11527,8 +11576,8 @@
    "deps": [
     "chronometrist"
    ],
-   "commit": "85f1642d27e92cc393806a2b9a42044151b563ac",
-   "sha256": "022l6p2sxivrsk38ri4ay3492qjmiksfkl6wqqaal96nq3amz8qp"
+   "commit": "a8f05bcd051e6c1a1b247c3083be3db9c95c4b8c",
+   "sha256": "1cc9cwrs6k9cqvzk60g9lbs9rc3csqnlam53jyi7hy4wg784paxf"
   },
   "stable": {
    "version": [
@@ -11558,8 +11607,8 @@
     "chronometrist",
     "spark"
    ],
-   "commit": "85f1642d27e92cc393806a2b9a42044151b563ac",
-   "sha256": "022l6p2sxivrsk38ri4ay3492qjmiksfkl6wqqaal96nq3amz8qp"
+   "commit": "a8f05bcd051e6c1a1b247c3083be3db9c95c4b8c",
+   "sha256": "1cc9cwrs6k9cqvzk60g9lbs9rc3csqnlam53jyi7hy4wg784paxf"
   },
   "stable": {
    "version": [
@@ -11631,8 +11680,8 @@
   "repo": "clojure-emacs/cider",
   "unstable": {
    "version": [
-    20220628,
-    551
+    20220808,
+    1329
    ],
    "deps": [
     "clojure-mode",
@@ -11642,8 +11691,8 @@
     "sesman",
     "spinner"
    ],
-   "commit": "186b4976565a18fcb00e1685a44a87a8559eadcc",
-   "sha256": "0r0fgmk36hkbwm30ck2gywc9nzgxzil4riwmpc18wxp6alqf3mwi"
+   "commit": "9577dbbdae8cffe023442427b97f963b4447983a",
+   "sha256": "01f1is17zkz2gzgf8bpismxk5050syk7yacfyp9ihln27h1hlb4f"
   },
   "stable": {
    "version": [
@@ -11789,26 +11838,26 @@
   "repo": "ailiop/cilk-mode",
   "unstable": {
    "version": [
-    20220411,
-    1342
+    20220807,
+    1629
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "2f33f991c726d5214d6a17bbbd19836302a8e423",
-   "sha256": "0jpq67q7vhmgvsjh4qqk5lb40w9rkdr2v8bd5gh32k8wkbgykpgg"
+   "commit": "d5ba732a5a313a97a96085943cd7840b8e2d9c7c",
+   "sha256": "03bdwdrvhzs7yvs7vbqm55nvf1p41xpc5b19l9ajh3n7vr8rflx3"
   },
   "stable": {
    "version": [
     0,
-    2,
-    2
+    3,
+    1
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "6e46cdb72ae0348c77b70f1679b34a1155e70797",
-   "sha256": "02rrjjaak0kjm0kifdfb7a427b6q86whs1hkc515fdl1bdr7slaj"
+   "commit": "d5ba732a5a313a97a96085943cd7840b8e2d9c7c",
+   "sha256": "03bdwdrvhzs7yvs7vbqm55nvf1p41xpc5b19l9ajh3n7vr8rflx3"
   }
  },
  {
@@ -11941,30 +11990,29 @@
   "repo": "emacs-citar/citar",
   "unstable": {
    "version": [
-    20220715,
-    1909
+    20220809,
+    1305
    ],
    "deps": [
     "citeproc",
     "org",
     "parsebib"
    ],
-   "commit": "c05dce095f340b1ab91434e17eac06b40911fd2a",
-   "sha256": "010a5azp8ycwar643b5n6d57y7yrhl80scrkml6mjinm95s6snz7"
+   "commit": "9d7088c1fe82e9cfa508ead7ef7738c732556644",
+   "sha256": "1n69lkp7298gasm9hlbx9nhgp9ggh8w8ffyvi1rmbj96lcnpsyi9"
   },
   "stable": {
    "version": [
-    0,
-    9,
-    7
+    1,
+    0
    ],
    "deps": [
     "citeproc",
     "org",
     "parsebib"
    ],
-   "commit": "1bc880cafdb20f3c258ffcfd47da899c3c242c95",
-   "sha256": "1f49l1zmy4fnz75b0m2rav5jm8yp6hry44bv9xasiszyy3bn0hv8"
+   "commit": "9d7088c1fe82e9cfa508ead7ef7738c732556644",
+   "sha256": "1n69lkp7298gasm9hlbx9nhgp9ggh8w8ffyvi1rmbj96lcnpsyi9"
   }
  },
  {
@@ -11975,28 +12023,27 @@
   "repo": "emacs-citar/citar",
   "unstable": {
    "version": [
-    20220710,
-    1109
+    20220724,
+    2250
    ],
    "deps": [
     "citar",
     "embark"
    ],
-   "commit": "c05dce095f340b1ab91434e17eac06b40911fd2a",
-   "sha256": "010a5azp8ycwar643b5n6d57y7yrhl80scrkml6mjinm95s6snz7"
+   "commit": "9d7088c1fe82e9cfa508ead7ef7738c732556644",
+   "sha256": "1n69lkp7298gasm9hlbx9nhgp9ggh8w8ffyvi1rmbj96lcnpsyi9"
   },
   "stable": {
    "version": [
-    0,
-    9,
-    7
+    1,
+    0
    ],
    "deps": [
     "citar",
     "embark"
    ],
-   "commit": "1bc880cafdb20f3c258ffcfd47da899c3c242c95",
-   "sha256": "1f49l1zmy4fnz75b0m2rav5jm8yp6hry44bv9xasiszyy3bn0hv8"
+   "commit": "9d7088c1fe82e9cfa508ead7ef7738c732556644",
+   "sha256": "1n69lkp7298gasm9hlbx9nhgp9ggh8w8ffyvi1rmbj96lcnpsyi9"
   }
  },
  {
@@ -12007,8 +12054,8 @@
   "repo": "andras-simonyi/citeproc-el",
   "unstable": {
    "version": [
-    20220710,
-    2043
+    20220717,
+    729
    ],
    "deps": [
     "dash",
@@ -12019,13 +12066,14 @@
     "s",
     "string-inflection"
    ],
-   "commit": "7cc0152706d59954124f8c1559198050783bbc59",
-   "sha256": "04v1r545304g00kbfzcfk8cr6ma9xqkglkns0f1828smlhknqbw2"
+   "commit": "406bd9964f1ce531fc45beddcf9ccc44d3456129",
+   "sha256": "0rkwqn9pcimfcyq19wlrcij0kcjyhbwisla7vwbhjj8ang0bq9rm"
   },
   "stable": {
    "version": [
     0,
-    9
+    9,
+    1
    ],
    "deps": [
     "dash",
@@ -12036,8 +12084,8 @@
     "s",
     "string-inflection"
    ],
-   "commit": "15034f1706cc9eb0ef97dfeeb7884da2a43b88a9",
-   "sha256": "1m5j1abyk68f3d1v781yrx2xkg42vyfgfckbj2yk2lgk6d7rz0p1"
+   "commit": "406bd9964f1ce531fc45beddcf9ccc44d3456129",
+   "sha256": "0rkwqn9pcimfcyq19wlrcij0kcjyhbwisla7vwbhjj8ang0bq9rm"
   }
  },
  {
@@ -12058,8 +12106,8 @@
     "org",
     "org-ref"
    ],
-   "commit": "20cd7e817420a3f6e7b82faea901a3c67c6d4d9f",
-   "sha256": "1qwcfjiqgr3kspqcv0j5irmqyawbi3wqzcpi3phw9rjy6pp928ji"
+   "commit": "840e352855704921e2e68065e9abfdba769ccbd1",
+   "sha256": "1026q4sqv45cm6arncwry2p5im01w878xaz7pkyzs26qi7bmvh5z"
   },
   "stable": {
    "version": [
@@ -12482,8 +12530,8 @@
   "repo": "clojure-emacs/clj-refactor.el",
   "unstable": {
    "version": [
-    20220711,
-    1920
+    20220729,
+    543
    ],
    "deps": [
     "cider",
@@ -12496,14 +12544,14 @@
     "seq",
     "yasnippet"
    ],
-   "commit": "5b289c47c8b008812419a2f9e1e2616c7ab0bb31",
-   "sha256": "0a7sz592lz6ji6wfnaadbi5acm5f7h45f4pnblqyx6dzw934r517"
+   "commit": "1bd7b09976c05ebd1ff1ee3d5c882af303780b67",
+   "sha256": "0ygq2s9g63lk8v5m4mbkf2411li656wlq9nisadmhlahxk1vs26x"
   },
   "stable": {
    "version": [
     3,
     5,
-    4
+    5
    ],
    "deps": [
     "cider",
@@ -12516,8 +12564,8 @@
     "seq",
     "yasnippet"
    ],
-   "commit": "7bf500ce67ceacf5e726f5adcf1b46a41be369ab",
-   "sha256": "1cl1fn3wvfw19mi0h62lhfd25pqknmszj54li3dnimia4nlgg4q3"
+   "commit": "1bd7b09976c05ebd1ff1ee3d5c882af303780b67",
+   "sha256": "0ygq2s9g63lk8v5m4mbkf2411li656wlq9nisadmhlahxk1vs26x"
   }
  },
  {
@@ -12528,16 +12576,16 @@
   "repo": "philjackson/cljr-helm",
   "unstable": {
    "version": [
-    20160913,
-    828
+    20220721,
+    824
    ],
    "deps": [
     "cl-lib",
     "clj-refactor",
     "helm-core"
    ],
-   "commit": "f2fc7b698a56e4a44d5dfbc6a55d77a93c0fa9a4",
-   "sha256": "0jy6hkz8sr1bplymwxnjg4q408cw2dgfrv70chlw3y5ddc4cingj"
+   "commit": "2c1f9cbd892ec03335f671ea3f974ee2ff6078dc",
+   "sha256": "0cd2ik9kjnl47c3ys4zbi8pp6kv8vvrcv8ylqpnlikqy1fmnj7wv"
   },
   "stable": {
    "version": [
@@ -12688,8 +12736,8 @@
     "request",
     "ts"
    ],
-   "commit": "5f5c2bae76344f4d84f1659590c2eddad25b1139",
-   "sha256": "0485zn7is5ng2hcc04xz9qjjl93li800jh5vf6dglyzxdiq59gya"
+   "commit": "03ccd05c2b6b48babb6ee5838a402112225904ca",
+   "sha256": "0ypnwyqwp74xghp5kvzs1s3gdhdnaa0b4r07nhx0da4ixqxz19sw"
   },
   "stable": {
    "version": [
@@ -12796,20 +12844,20 @@
   "repo": "clojure-emacs/clojure-mode",
   "unstable": {
    "version": [
-    20220715,
-    1509
+    20220729,
+    2246
    ],
-   "commit": "fee38d780f7d0b2a42a441e4d8bcfaa4fa672983",
-   "sha256": "1ck9d8jzs6m5qvg5bnx9i7d94icsfl4698p66vxsn3yqclhc8yzz"
+   "commit": "ad322e989e56c10c05bb286e5b55a82b1e031d62",
+   "sha256": "12m3yjhy4q0x3ri4xxb9raqg9lmw4hk4jgn436d9zvsk4fr3h1nd"
   },
   "stable": {
    "version": [
     5,
-    14,
-    0
+    15,
+    1
    ],
-   "commit": "b7d08b87f6a116ff47b33ee857926b60c66c3ab7",
-   "sha256": "0n7v6hx21f8x37gj388wnff38aqpzxxv5g8vxavp74vr3cbagsnn"
+   "commit": "ad322e989e56c10c05bb286e5b55a82b1e031d62",
+   "sha256": "12m3yjhy4q0x3ri4xxb9raqg9lmw4hk4jgn436d9zvsk4fr3h1nd"
   }
  },
  {
@@ -12826,20 +12874,20 @@
    "deps": [
     "clojure-mode"
    ],
-   "commit": "fee38d780f7d0b2a42a441e4d8bcfaa4fa672983",
-   "sha256": "1ck9d8jzs6m5qvg5bnx9i7d94icsfl4698p66vxsn3yqclhc8yzz"
+   "commit": "ad322e989e56c10c05bb286e5b55a82b1e031d62",
+   "sha256": "12m3yjhy4q0x3ri4xxb9raqg9lmw4hk4jgn436d9zvsk4fr3h1nd"
   },
   "stable": {
    "version": [
     5,
-    14,
-    0
+    15,
+    1
    ],
    "deps": [
     "clojure-mode"
    ],
-   "commit": "b7d08b87f6a116ff47b33ee857926b60c66c3ab7",
-   "sha256": "0n7v6hx21f8x37gj388wnff38aqpzxxv5g8vxavp74vr3cbagsnn"
+   "commit": "ad322e989e56c10c05bb286e5b55a82b1e031d62",
+   "sha256": "12m3yjhy4q0x3ri4xxb9raqg9lmw4hk4jgn436d9zvsk4fr3h1nd"
   }
  },
  {
@@ -13131,19 +13179,17 @@
     20220617,
     1532
    ],
-   "commit": "831757ead326d2133ef3c6b23d4be47495a5b119",
-   "sha256": "0c2cz5g8x0bpp8scr7bf0zgwj8xi9mkjiz244cvj0s6vhanyv3dl"
+   "commit": "f7a13beaa4e7ef262004e37997ffc5d856fc26f2",
+   "sha256": "0ni5y55h6d6mfa23hkicvkrrk8axh9577w1ipm1zmbrc70ln2rd0"
   },
   "stable": {
    "version": [
     3,
     24,
-    0,
-    -1,
-    3
+    0
    ],
-   "commit": "95cce32470b9fbddf3b6f4bd0d186ec5efe50371",
-   "sha256": "0q2yg9k07c76mfx43cyclv8w5l2lprr5wvk302a3q7jvni248461"
+   "commit": "4be24f031a4829db75b85062cc67125035d8831e",
+   "sha256": "1ylp6i2q9lkhcl5kng3sl48dqb4ci1fvl2sj89jm1q4sq0xyl8vf"
   }
  },
  {
@@ -13211,11 +13257,11 @@
   "repo": "tumashu/cnfonts",
   "unstable": {
    "version": [
-    20220715,
-    409
+    20220719,
+    818
    ],
-   "commit": "3732ada115cae269e0fa5e3434f92f3e6e6823d9",
-   "sha256": "1z510dn4ih5av59nridhr99jpd1bsnjwbh15kqnw0nd8zpawixkf"
+   "commit": "b263edf140e3ecdb0640a001c120b5e0b7edeb5f",
+   "sha256": "0h4x4z28z41zkw52z0f6k9x0ai8klyb36bwa3qsdx00w7jlpaax4"
   },
   "stable": {
    "version": [
@@ -14131,11 +14177,11 @@
   "repo": "company-mode/company-mode",
   "unstable": {
    "version": [
-    20220714,
-    1331
+    20220731,
+    2333
    ],
-   "commit": "890797d3d7ca9c6703aac11753dd1513de67d46d",
-   "sha256": "0m3xygppb5dm84mjmsw1z014wvch1n3m8lgjdnhpswrb3ff0hhax"
+   "commit": "f1877a370ca76d5cd6614c527635b2d6983188af",
+   "sha256": "1nis7561w9lbis3bz84is40fychg1gz3i9q3m2h0ml1x0m4ss6lh"
   },
   "stable": {
    "version": [
@@ -14581,16 +14627,16 @@
   "repo": "jcs-elpa/company-emojify",
   "unstable": {
    "version": [
-    20220704,
-    647
+    20220727,
+    1740
    ],
    "deps": [
     "company",
     "emojify",
     "ht"
    ],
-   "commit": "1b3f944973eb0393e3bb63a88659385ade0ea6cc",
-   "sha256": "157azpvakk3xhj6gq8wv2bpbh657csw6jls6hkryk8y9qhz9siv0"
+   "commit": "cc3ae96fbafa51d71fde802fa3c1e5fad9402158",
+   "sha256": "0hw2pzg1prcjysrxrki0qsfzfqr0gp0mh606lakr33hzkib447xx"
   },
   "stable": {
    "version": [
@@ -14685,16 +14731,16 @@
   "repo": "jcs-elpa/company-fuzzy",
   "unstable": {
    "version": [
-    20220704,
-    727
+    20220721,
+    1609
    ],
    "deps": [
     "company",
     "ht",
     "s"
    ],
-   "commit": "4b5fa0b4e298447d139f7700eb5c70a2b8d2e386",
-   "sha256": "05p1zz53449mnc75jy4ic30gfzbgfd6s5cw5qq2454sq4q7ydqnj"
+   "commit": "91b76fc475f7eb17a0ae8b94a42625dfb546cc01",
+   "sha256": "1yabv0g07xpj1kfm95ygxa21zgq8r0lq0iyavdv9s56q1aiwpkpq"
   },
   "stable": {
    "version": [
@@ -15052,16 +15098,16 @@
   "stable": {
    "version": [
     0,
-    7,
-    6
+    8,
+    1
    ],
    "deps": [
     "company",
     "maxima",
     "seq"
    ],
-   "commit": "8d643a1776523ef1a6e0bff0bb0a390772fcc77d",
-   "sha256": "1r04mbn33y515b9fwr2x9rcbkvriz753dc0rasb8ca59klp1p5cv"
+   "commit": "1334f44725bd80a265de858d652f3fde4ae401fa",
+   "sha256": "1h1lqrl3p9qgkicds8v44vdry19g53rya56hdj3cz5q8xj1nisn1"
   }
  },
  {
@@ -15196,15 +15242,15 @@
   "repo": "xenodium/company-org-block",
   "unstable": {
    "version": [
-    20210825,
-    2107
+    20220809,
+    2027
    ],
    "deps": [
     "company",
     "org"
    ],
-   "commit": "115af0a3625f4669358eca568466d468cacc78bd",
-   "sha256": "13kdwi4d1pvba6wv9yn1s0dl4cnq61zwf3j647d1s5ybqlrw5f4r"
+   "commit": "29a2edb35e18c2627dcfa0641852a55d9639263c",
+   "sha256": "14qvxypgc1cj6ijvkkybl7x5p00435v4rdaw7pvvlf58lc422492"
   }
  },
  {
@@ -16022,14 +16068,14 @@
   "repo": "mkcms/compiler-explorer.el",
   "unstable": {
    "version": [
-    20210916,
-    1316
+    20220807,
+    1136
    ],
    "deps": [
     "request"
    ],
-   "commit": "9ea0cc78ac40f667dfaf9277758a22b9058ca434",
-   "sha256": "1b6cj5scc5n78kmdz9ch574ln91v9hj4svk6455crs8rpqgs7k47"
+   "commit": "04da0fd822d7e9eca82c993c99f6318df824b652",
+   "sha256": "0f9lmwjh644cnifk8wmsv36rwi3zvc8x1g9sm0rqh0mq4fxbgcka"
   },
   "stable": {
    "version": [
@@ -16175,8 +16221,8 @@
   "repo": "necaris/conda.el",
   "unstable": {
    "version": [
-    20220710,
-    1740
+    20220724,
+    1857
    ],
    "deps": [
     "dash",
@@ -16184,8 +16230,8 @@
     "pythonic",
     "s"
    ],
-   "commit": "06a1ac946ed245e0b0fae2755f9641c4c180de9f",
-   "sha256": "0ngj4prn9lk1ymffpkj5h7wcy1zmqsfm9ljyqqxrcmmjylciglav"
+   "commit": "a65ed0084876366fd1b238bb2b8b36ee75ac98d8",
+   "sha256": "0w4fb615019w8bav5v67a5y6rb4bs2fbh3kggs3pya96ncr475cr"
   },
   "stable": {
    "version": [
@@ -16339,14 +16385,14 @@
   "repo": "minad/consult",
   "unstable": {
    "version": [
-    20220716,
-    522
+    20220807,
+    1302
    ],
    "deps": [
     "compat"
    ],
-   "commit": "0fa264c2efc17e564af406d60dbe77ae2fb6f010",
-   "sha256": "13ilnd2599m3sfkbcm9y858qg9l0v1835g89sxbakm9k2mnm7ysl"
+   "commit": "e4546edb6f1268c4a13ac3dd1dec8c9b28d7df51",
+   "sha256": "0i5s6hndk7d45fl2idmbqrrddaf1vjcg2qvycm9gs6f568ld1s0m"
   },
   "stable": {
    "version": [
@@ -16436,15 +16482,15 @@
   "repo": "karthink/consult-dir",
   "unstable": {
    "version": [
-    20220505,
-    1037
+    20220808,
+    141
    ],
    "deps": [
     "consult",
     "project"
    ],
-   "commit": "d397ca6ea67af4d3c59a330a778affd825f0efd9",
-   "sha256": "07gq5ja8qzzar0qyl1ii6g3sy78mmzh3wnq868s2dhh18vxl5335"
+   "commit": "8abf62df088de87175e98adf8f6f5fb93515004c",
+   "sha256": "17ha6s84i01199p1bcr89d5fxklz7lg1j9wip1485x43f7gfhddj"
   },
   "stable": {
    "version": [
@@ -16732,25 +16778,26 @@
   "url": "https://codeberg.org/jao/consult-recoll.git",
   "unstable": {
    "version": [
-    20220227,
-    2050
+    20220808,
+    9
    ],
    "deps": [
     "consult"
    ],
-   "commit": "d550a76ffb00846a1b91be595e5adf5b9b2b1f93",
-   "sha256": "1h7i8azk9rvqnknhspfpfgh684p98hlpmcd7na382cdxqji9sgp9"
+   "commit": "2bd1ed98b23c2b72617fcef11aba7eb969b94ffa",
+   "sha256": "185crk09jyv2hxkkc3xl9fny9w4aa3nnnma1rrwp5lkm6ypr0j03"
   },
   "stable": {
    "version": [
     0,
-    4
+    6,
+    2
    ],
    "deps": [
     "consult"
    ],
-   "commit": "228306eeda8c57db45609ca068f60ee433367c17",
-   "sha256": "0rxfxws0d65sdjph91g77a2sy1k90y9hgyps4da0a6kvbm3zprgg"
+   "commit": "8299efb610178a73ea809de74f87d724ee6183d6",
+   "sha256": "0k0796sqqbl66s8i8i6icdqj21xghjphsibkakp2nwy65cn5snx7"
   }
  },
  {
@@ -16780,15 +16827,15 @@
   "repo": "mohkale/consult-yasnippet",
   "unstable": {
    "version": [
-    20220409,
-    1209
+    20220724,
+    1338
    ],
    "deps": [
     "consult",
     "yasnippet"
    ],
-   "commit": "cdb256d2c50e4f8473c6052e1009441b65b8f8ab",
-   "sha256": "0sr0v6kd91sbz8zfg35b5y2s3mr047a75kwh9himn2jgrm75kl50"
+   "commit": "ae0450889484f23dc4ec37518852a2c61b89f184",
+   "sha256": "13hmmsnmh32vafws61sckzzy354rq0nslqpyzhw97iwvn0fpsa35"
   }
  },
  {
@@ -16921,8 +16968,8 @@
     20220612,
     1904
    ],
-   "commit": "961e66956412a1dd63f79473a8273da8853f7179",
-   "sha256": "07dbw0yvk3ijibhghzgaik3cfrv56dr8ax7dyy0kryvjairmhwjc"
+   "commit": "8b2f5d0f7d821599ef4ab99c5ba42d55cd04168d",
+   "sha256": "16yvw0ywcn946w6g6sml8zhh3ymwhr9h8zklmpzanbxnk7hbfnxc"
   }
  },
  {
@@ -17218,14 +17265,14 @@
   "url": "https://codeberg.org/ideasman42/emacs-counsel-at-point.git",
   "unstable": {
    "version": [
-    20220710,
-    711
+    20220731,
+    2354
    ],
    "deps": [
     "counsel"
    ],
-   "commit": "de081520f5fd5927eba032294b5a8dfb2585edd7",
-   "sha256": "1qf984qbnssqdj1kxlkr3k5asgpbj22ppxb1zvs34m2365frlhcz"
+   "commit": "65a7244ad6342ac79c612fbc6e5ca54759ebaf03",
+   "sha256": "1vwn977gjjvk1jhcyzncv2ycr6dbyh64if0f2f87bwl1yf7hsf41"
   }
  },
  {
@@ -17405,14 +17452,14 @@
   "repo": "redguardtoo/counsel-etags",
   "unstable": {
    "version": [
-    20220526,
-    1436
+    20220728,
+    1351
    ],
    "deps": [
     "counsel"
    ],
-   "commit": "05d364b556aadcfe49df727c0729abc3f0c14372",
-   "sha256": "1v77lpp0nij1rjg2k9wj42kqk7xqg1dzs9vmadha6f2j8j6375m8"
+   "commit": "b109dff190db6706e32ad08deb64b77fc8ad75c7",
+   "sha256": "0qgdhqwhw4pf2aclb602p0hirym28fh38ykmdnhzang2027l16p5"
   },
   "stable": {
    "version": [
@@ -17799,16 +17846,16 @@
   "repo": "AdamNiederer/cov",
   "unstable": {
    "version": [
-    20220410,
-    2247
+    20220727,
+    31
    ],
    "deps": [
     "elquery",
     "f",
     "s"
    ],
-   "commit": "8396fa82a84965cd88fa23f5b361ab80ff28e231",
-   "sha256": "14qgws2zi9qvw7jvp155xh8437g409g02bv7042xkjxz13bwa5ss"
+   "commit": "cd3e1995c596cc227124db9537792d8329ffb696",
+   "sha256": "1gyc0si60czhgrkm7kink1p1zj1h5j5nzif4ivm5bg78l28skmpm"
   }
  },
  {
@@ -17883,8 +17930,8 @@
     20210510,
     1540
    ],
-   "commit": "683c23afa2a37272be54de822ad19f4e11dd86ba",
-   "sha256": "08sffa51f4p2la199hf6zb2r2hyvrpdcd2q6q4sig3gmyk75qlbm"
+   "commit": "6c706d90902a186a2260d380d69460da4cdc61cb",
+   "sha256": "0yqz4hg6shcdgbi917qz4p0v5q59wb41fskcjzzm4ixnhxvlgqyg"
   }
  },
  {
@@ -18042,26 +18089,26 @@
   "repo": "emacsfodder/emacs-theme-creamsody",
   "unstable": {
    "version": [
-    20220616,
-    119
+    20220808,
+    518
    ],
    "deps": [
     "autothemer"
    ],
-   "commit": "21add9e946e2d00c15b609e75d65aa4c292bc7a2",
-   "sha256": "02cv63iyxslsxrfim20562cnffa0wkv9y9rmg22pj9i060c5fiw4"
+   "commit": "f7155dd7a9f53050fcfcaadbec5e0d3511d8c33c",
+   "sha256": "1kk3iis4h26xmrsw579yzz4ici53ci5khysxkp4afi5rc8frz6x9"
   },
   "stable": {
    "version": [
     0,
     3,
-    15
+    16
    ],
    "deps": [
     "autothemer"
    ],
-   "commit": "21add9e946e2d00c15b609e75d65aa4c292bc7a2",
-   "sha256": "02cv63iyxslsxrfim20562cnffa0wkv9y9rmg22pj9i060c5fiw4"
+   "commit": "f7155dd7a9f53050fcfcaadbec5e0d3511d8c33c",
+   "sha256": "1kk3iis4h26xmrsw579yzz4ici53ci5khysxkp4afi5rc8frz6x9"
   }
  },
  {
@@ -18819,20 +18866,20 @@
   "repo": "russell/cue-mode",
   "unstable": {
    "version": [
-    20220512,
-    2104
+    20220809,
+    1942
    ],
-   "commit": "f98b9f9088fcb66c97f9200f6c8a0cd16c11caae",
-   "sha256": "08nxlgf02v8gz92dif3fy72qz3yisybxlx1i0any3sxn5swi7g7y"
+   "commit": "ebc50a881c6fbce429b0ec6bef8ea91a8310cf46",
+   "sha256": "1n8fx8xkyw9aq8hy02wdm7qdfmv5qj4cq5xdp9vniak3x5r3gwwp"
   },
   "stable": {
    "version": [
     1,
     0,
-    9
+    10
    ],
-   "commit": "f98b9f9088fcb66c97f9200f6c8a0cd16c11caae",
-   "sha256": "08nxlgf02v8gz92dif3fy72qz3yisybxlx1i0any3sxn5swi7g7y"
+   "commit": "ebc50a881c6fbce429b0ec6bef8ea91a8310cf46",
+   "sha256": "1n8fx8xkyw9aq8hy02wdm7qdfmv5qj4cq5xdp9vniak3x5r3gwwp"
   }
  },
  {
@@ -19025,14 +19072,14 @@
   "url": "https://codeberg.org/ideasman42/emacs-cycle-at-point.git",
   "unstable": {
    "version": [
-    20220708,
-    500
+    20220723,
+    646
    ],
    "deps": [
     "recomplete"
    ],
-   "commit": "14dbe688fb611d4118229f6197039c69b67d4e35",
-   "sha256": "0gik0nz85zwkg21fc12rrnsdp35h91405iqvs7wprcmvnilc7irs"
+   "commit": "d12be2e91337096f4fbf36029de57d4119a00e1d",
+   "sha256": "085r3klapmzj6y9v75xndzrzb3ww4sigk9n2mcfck1frzghc62wk"
   }
  },
  {
@@ -19118,17 +19165,17 @@
     20211111,
     1407
    ],
-   "commit": "6414a07ec88b60d604daf0e51fd850ee974afdcb",
-   "sha256": "0rcshhb9cc1fzj932yp25i90kv2ryv19k73imrrmn1kk8y53apbp"
+   "commit": "b721a96d13b43f7018ed6f697715e829d0e5a9af",
+   "sha256": "0k19shxpnx4gn34qns83jpdcp1amgrchbcjydx87zrabb1zhbapg"
   },
   "stable": {
    "version": [
     0,
     29,
-    30
+    32
    ],
-   "commit": "a6f04ef2430fb4e7383a068cd1ae9a115d7a78df",
-   "sha256": "141qywx4ym817lrpqis4x2i2bll0hcjljn1qfnn1dwmhmydhhkwx"
+   "commit": "c48361d0a0969206e227ec016f654c9d941c2b69",
+   "sha256": "168nanar3dlc9czrj7cklk78pmnqaah89zzp96rbnlxw2n20m62x"
   }
  },
  {
@@ -19326,8 +19373,8 @@
   "repo": "emacs-lsp/dap-mode",
   "unstable": {
    "version": [
-    20220712,
-    919
+    20220802,
+    617
    ],
    "deps": [
     "bui",
@@ -19340,8 +19387,8 @@
     "posframe",
     "s"
    ],
-   "commit": "ad0b8f9d25a7bd82f8fc9694c5406429e8e34d8c",
-   "sha256": "1d8k517darmlwx29v8k1q6ycqq3ji92hdl68ab440hbjkm0mz4cw"
+   "commit": "e2a37cc0a4ec2da858022badd33ccc086b283075",
+   "sha256": "0a9wb4wasdc8k9bpqx4hs8s9yhhr3lk1wrnbrq160b2iiayk4qss"
   },
   "stable": {
    "version": [
@@ -19498,26 +19545,26 @@
   "repo": "emacsfodder/emacs-theme-darktooth",
   "unstable": {
    "version": [
-    20201215,
-    822
+    20220808,
+    620
    ],
    "deps": [
     "autothemer"
    ],
-   "commit": "ec03b30ee7f43f89ca4c382bb3fe4ee560c028a8",
-   "sha256": "00ijwqchvrwln2wl3nfcq5v3i2p232z4qsy67x1v51q20876mc9j"
+   "commit": "7ea1435cc2867fcc4f8a133739cdd506f6ac9a2d",
+   "sha256": "19ivnwpmjzg6bgjrpc47symw13c1ipdjx2fif3p4m7r4sbig0412"
   },
   "stable": {
    "version": [
     0,
-    3,
-    10
+    4,
+    1
    ],
    "deps": [
     "autothemer"
    ],
-   "commit": "ae14a9be19b6fbd287e0f5ad156e7942cd6a5bc6",
-   "sha256": "1jisiz0blksjl6d8q7bnvnlfrwalqfpd93fs66i8pgllhf5z7j19"
+   "commit": "7ea1435cc2867fcc4f8a133739cdd506f6ac9a2d",
+   "sha256": "19ivnwpmjzg6bgjrpc47symw13c1ipdjx2fif3p4m7r4sbig0412"
   }
  },
  {
@@ -19691,11 +19738,11 @@
   "repo": "emacs-dashboard/emacs-dashboard",
   "unstable": {
    "version": [
-    20220615,
-    540
+    20220809,
+    1358
    ],
-   "commit": "f4e8ed9f0dd2147d4f076948ff7f6c7333042c91",
-   "sha256": "020x45vyc1skj423l8xj26h8b9m8ikvbcavxai44m6jgaac4ldx0"
+   "commit": "49e5603cac7d028bfc4c679161a20ca40327956c",
+   "sha256": "0hs4hq9rj3xrjcm98gd9b6vyvakhq97gqym4z19h1wkrnhf3rpv0"
   },
   "stable": {
    "version": [
@@ -19877,8 +19924,8 @@
    "deps": [
     "extmap"
    ],
-   "commit": "3505de8bd176056083a1da73226f9e77cc50c4b7",
-   "sha256": "1lzmij8hk7s2rj51yx88swvpj2dlgh9wnrcbpgzfh7l9sv22r3lq"
+   "commit": "2951fc53ebf9a2037c5479519585a1afd3286269",
+   "sha256": "0yrczqryyr8hgp7ppy4lmf2gxica7zis2nw7jpw26i2fid7vs9pp"
   },
   "stable": {
    "version": [
@@ -20024,15 +20071,15 @@
   "repo": "skk-dev/ddskk",
   "unstable": {
    "version": [
-    20220501,
-    2005
+    20220803,
+    1302
    ],
    "deps": [
     "ccc",
     "cdb"
    ],
-   "commit": "c664b26d0861621ac86b5b5f47835dd84f06dc93",
-   "sha256": "1qis1wmqdllzj46nsnlqskk0lld1bgn858gk8l03gcy92jrlh1bg"
+   "commit": "3ed86d42717ab2a54ec8de6ab32d552dc0a4c3b0",
+   "sha256": "12fjhp10zvlymgamgzmhl0g4bs6ix731b6s8xjmzhwjvzavcsclg"
   }
  },
  {
@@ -20175,19 +20222,20 @@
   "repo": "lifelike/decide-mode",
   "unstable": {
    "version": [
-    20220319,
-    1927
+    20220718,
+    1352
    ],
-   "commit": "b4feee9d5ad32c7b73ab3e1da5cfcdab532754c2",
-   "sha256": "0xwflq1k4x2br5dw8fhqbz6zq4hbwvknrnzd2c2b1l68l4y7rs3j"
+   "commit": "cc67cd24791accd17a2656512d863e24ca3fd578",
+   "sha256": "0i28pgqw3rv4ak1rrf8zv5cbqil7gmdaycyir85lmry4axhcbmsc"
   },
   "stable": {
    "version": [
     0,
-    8
+    9,
+    1
    ],
-   "commit": "668fa559b95b50f140e73f26a21fad559c1ffa77",
-   "sha256": "1wbiy8lda6p888qf4ak8j02cp42h25y17xnz5bq5p032xgq731n0"
+   "commit": "cc67cd24791accd17a2656512d863e24ca3fd578",
+   "sha256": "0i28pgqw3rv4ak1rrf8zv5cbqil7gmdaycyir85lmry4axhcbmsc"
   }
  },
  {
@@ -20280,11 +20328,11 @@
   "url": "https://codeberg.org/ideasman42/emacs-default-font-presets.git",
   "unstable": {
    "version": [
-    20220708,
-    211
+    20220731,
+    2219
    ],
-   "commit": "e16c19107c1cc4466efa099daee192c5cb18e27b",
-   "sha256": "19dm11brf2an0vhzc56zf9qscbvdyhmc1wynp779hip8b6ic1qmy"
+   "commit": "80380aa053c78b7126275e269e80d8988ba3f1e3",
+   "sha256": "07bvlb7n8gryjc205bfpx7k0liibx4cakv9aisc5nfifxqygmv1n"
   }
  },
  {
@@ -20727,11 +20775,11 @@
   "url": "https://git.sr.ht/~niklaseklund/detached.el",
   "unstable": {
    "version": [
-    20220704,
-    941
+    20220718,
+    1501
    ],
-   "commit": "b778480d176f0fe16243f2eb4128a48ce0d0f6d5",
-   "sha256": "140i69c11pkr1kfshscpz23y3sgdsz914yjaqm43px6kr3yr3nvi"
+   "commit": "d8e657cc569da2ad0f1916aa0b5dbc444f0675ff",
+   "sha256": "092j3d7f4fvdb2dz35133wi284q6b02m8d95nnczlwcsrh1ssryp"
   },
   "stable": {
    "version": [
@@ -20765,11 +20813,11 @@
   "repo": "astoff/devdocs.el",
   "unstable": {
    "version": [
-    20220606,
-    1342
+    20220729,
+    923
    ],
-   "commit": "d5d0cfbfbcd037ef8f84f41b2adc3f5a23baa11f",
-   "sha256": "1q81ddnvdsfmfas2sfkxzpcr51f8zmmwmig0p3i3hcc9jf1wviid"
+   "commit": "60099be5fc5c90d5adc2795b3bfacb492a0adb88",
+   "sha256": "0hxyanl0vy3ajyzrjqgcybp388jxdk139wgwbb0kzw05blr0jzxv"
   }
  },
  {
@@ -20982,11 +21030,11 @@
   "url": "https://codeberg.org/ideasman42/emacs-diff-ansi.git",
   "unstable": {
    "version": [
-    20220710,
-    557
+    20220731,
+    2329
    ],
-   "commit": "f4c61c3cb5b4a543bd8eb8c7b796f710deb2269b",
-   "sha256": "069c279f2i6lx780gprn8spwziam0wh636rl0hx8hal76v1kh4ik"
+   "commit": "c4f350da4302cd7d33343d83d5faaeae6795768f",
+   "sha256": "06k3ppgwng3b0234qpvpq7cvfcdc3fkwm813qpmddcwbg9b8m7fn"
   }
  },
  {
@@ -21547,6 +21595,21 @@
    "sha256": "0qqj16r7p6pidlyj7fi0s3xhi13065642j20hlnply8nrq782vpj"
   }
  },
+ {
+  "ename": "dired-duplicates",
+  "commit": "84d6c3430c6638fc3c3305540f3ff557caa69205",
+  "sha256": "0312vwing7fdp1d2xi07763r66ck3zg4mfavr4b13ga0zcdjfs7f",
+  "fetcher": "git",
+  "url": "https://codeberg.org/hjudt/dired-duplicates.git",
+  "unstable": {
+   "version": [
+    20220718,
+    1341
+   ],
+   "commit": "94319f44f716e9b4b0e0d4f6067c0e028dc0072b",
+   "sha256": "1k4s2xcy283s8fayaqbk97an81652dpqq03zwn49w8ikgzh1gd5w"
+  }
+ },
  {
   "ename": "dired-dups",
   "commit": "6d01ad74959e17b5708ba9fa6a4958d4cda4e232",
@@ -21815,11 +21878,11 @@
   "repo": "thomp/dired-launch",
   "unstable": {
    "version": [
-    20220317,
-    1839
+    20220805,
+    1655
    ],
-   "commit": "72ebbe2b3d2e04dbfda636fa114d4f47835ce044",
-   "sha256": "0z53ymlbyan542mzsjkgab29czx2zk05qgady99kg40rik78599q"
+   "commit": "e7877700144cf4abb5f5482eea7fde9b749cfc57",
+   "sha256": "0i59cn7fk8db3mr6zljgnyvqvhqbdynsdbcj0l0fnlydw9rh9hyd"
   }
  },
  {
@@ -21992,8 +22055,8 @@
     20211004,
     1924
    ],
-   "commit": "a376f53e42fdca80c3286e8111578c65c64b0711",
-   "sha256": "1dk9q5qwr6y6crmq95qsz86jc8wvvjmqxvh9xp3xdf6c87yblgkb"
+   "commit": "a0869778e252b97c568140bca366955f9391d885",
+   "sha256": "0xrdzplr9hqrf5zpnplsjhv9byyqhs26ipbk3v9m8awvzlvjg9pg"
   }
  },
  {
@@ -22042,15 +22105,15 @@
   "repo": "stsquad/dired-rsync",
   "unstable": {
    "version": [
-    20220313,
-    1533
+    20220729,
+    1031
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "b327971d197e95e9b78e7ef92539bd4196a12797",
-   "sha256": "15bkjvrdyn1bpvj0lpxm370cl7phyypmpswc80qngx2axdqbr0a2"
+   "commit": "4057a36440988769bff0a859c347a19973b3ae62",
+   "sha256": "047jh06n60d7090rc3yfwvpms309xrb25i79i2km83dck4gx5dbv"
   },
   "stable": {
    "version": [
@@ -22103,11 +22166,11 @@
   "repo": "crocket/dired-single",
   "unstable": {
    "version": [
-    20211101,
-    2319
+    20220726,
+    137
    ],
-   "commit": "b254f9b7bfc96a5eab5760a56811f2872d2c590a",
-   "sha256": "1w243yq5m6zd6yvcsnvxf8162fd6i0l5izqj11mji7jzyqxl1ih3"
+   "commit": "48532d747f0098280050721b5d016ec59c97c77c",
+   "sha256": "10l6bx2hai3k73bb406zfaf0nfp42d3mr19fm6r60v2g352wz6c4"
   },
   "stable": {
    "version": [
@@ -22418,26 +22481,26 @@
   "repo": "alexluigit/dirvish",
   "unstable": {
    "version": [
-    20220716,
-    153
+    20220809,
+    1208
    ],
    "deps": [
     "transient"
    ],
-   "commit": "b8b114d0bcb2ddac7a14a37575f9ce89b5c44f8c",
-   "sha256": "0fmwq77s45ccyvfpz9h4ha62b18vmkf1z61fq5074caijb7maibw"
+   "commit": "2715ecfaa0147078318d3bcc74e95e0086786045",
+   "sha256": "10vpk2hcbij4rpa4z33w2xwg24w1n82n4vd0nk2fyqqm575h7wmi"
   },
   "stable": {
    "version": [
     1,
-    8,
-    14
+    9,
+    23
    ],
    "deps": [
     "transient"
    ],
-   "commit": "21a6805aa989285698d2f2c09feaeb4a03171890",
-   "sha256": "14d3h27qvfbk9s7mxng0dpl2bx1ikwv5swizia9zfn8w4aplpn93"
+   "commit": "4e0663265b27c2fa0302a581cf7f465fcfb449a0",
+   "sha256": "0s0rkpfpkx3nafahy0b96gjfsl5h1hccrx4iwqzsafm5v8q4yphr"
   }
  },
  {
@@ -22471,11 +22534,19 @@
   "repo": "jart/disaster",
   "unstable": {
    "version": [
-    20171016,
-    2152
+    20220807,
+    2215
+   ],
+   "commit": "e261bb4cfdc9da95a3e6b9614d79e75437c85c8b",
+   "sha256": "1lpxaxhkimhww8296mvgwiq8l8yrzw55jlhhcs7iyv5lpfiwsfsm"
+  },
+  "stable": {
+   "version": [
+    1,
+    0
    ],
-   "commit": "10a785facc60d89d78e0d5177985ab1af1741bb4",
-   "sha256": "0iz43jdkh5qdllqdchliys84gn9bpj6688rpc4jnycp64141m6cx"
+   "commit": "1e94e5f96aba8577b8b138855a771881f383ea3f",
+   "sha256": "17kyaf90nsz87d7f2lmch9917k31gy1zyyg2l5a6jbnbb90z7d9i"
   }
  },
  {
@@ -23088,11 +23159,11 @@
   "url": "https://codeberg.org/ideasman42/emacs-doc-show-inline.git",
   "unstable": {
    "version": [
-    20220708,
-    211
+    20220731,
+    2330
    ],
-   "commit": "1be290742980331736828207208caf2473f3ba60",
-   "sha256": "14xjn7yzskac5azq8h3dbxijiqmss2xdl1sah4ndwhw2i7ziq1x2"
+   "commit": "02f2187d815b480e316238e2b8568bccc5e38fdd",
+   "sha256": "1i4lzq60d5i3yiibgf8nx97xfr477gkp4pyd5r2q1sykv9hjlr51"
   }
  },
  {
@@ -23287,19 +23358,19 @@
   "repo": "spotify/dockerfile-mode",
   "unstable": {
    "version": [
-    20220220,
-    1439
+    20220806,
+    1709
    ],
-   "commit": "b63a3d12b7dea0cb9efc7f78d7ad5672ceab2a3f",
-   "sha256": "0cnsm9xc5lqfx0vgv0fcqadwr8mnj3s9bqldrh1s6f26q9bapncd"
+   "commit": "c7e4e2541deb66d266f58c364e33a4a10cefbc2b",
+   "sha256": "0hmzwh8m72rj6cwaxfypnv3fmjrs11iqr15vsdw1rw7m55xi675f"
   },
   "stable": {
    "version": [
     1,
-    6
+    7
    ],
-   "commit": "11c43de04b128b7638cd98a1e80be2b661c18fbb",
-   "sha256": "0nmybfc9qch0jng06qgs2xb41dl9v52ckc9nc20d7hv3x36w555x"
+   "commit": "c7e4e2541deb66d266f58c364e33a4a10cefbc2b",
+   "sha256": "0hmzwh8m72rj6cwaxfypnv3fmjrs11iqr15vsdw1rw7m55xi675f"
   }
  },
  {
@@ -23471,11 +23542,11 @@
   "repo": "manuel-uberti/doneburn-theme",
   "unstable": {
    "version": [
-    20181110,
-    1857
+    20220720,
+    1218
    ],
-   "commit": "da4fa915a2a659001eea04498d790cdd8cac1fce",
-   "sha256": "1xlh20vc43ywljjw13cp0aj4h9qackhqqzm0yi5g881lcyng2ca1"
+   "commit": "824eae7ecf1cce08fa41f6762a27670815b7f786",
+   "sha256": "0jvq6k9qlyk5g9gvs8yhmq27hgdygplvqn94rcjw77gwsgr568p6"
   }
  },
  {
@@ -23515,15 +23586,15 @@
   "repo": "seagle0128/doom-modeline",
   "unstable": {
    "version": [
-    20220716,
-    514
+    20220805,
+    1037
    ],
    "deps": [
     "compat",
     "shrink-path"
    ],
-   "commit": "7003009213fd1433e47240e5387b84e6cbb7d350",
-   "sha256": "0gaqfqk8k8k93r4wcv624507ggmlch596kcxr8mq2mb0dzjmmxmw"
+   "commit": "1b7463832f21369377bf0a3d8f402241ad8102cb",
+   "sha256": "08cj22njp8xc9mk02wzjvgsxs9w2gvcrr393xqw452x95n59fnr5"
   },
   "stable": {
    "version": [
@@ -23566,14 +23637,14 @@
   "repo": "doomemacs/themes",
   "unstable": {
    "version": [
-    20220622,
-    2317
+    20220727,
+    853
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "d79a41f593c69697af1ddaac971c0c47ecc446a8",
-   "sha256": "120pcas0l1m6w551qxfcl2fx0aysjqp91nn47zdxrr8rs01654wr"
+   "commit": "aa13e7fc713d458f46f4ab7cce367fd30d801765",
+   "sha256": "0pls01fkcm0d952cimaa7zk3h26zn434h891vs9ln08axlkf2d5b"
   },
   "stable": {
    "version": [
@@ -23816,11 +23887,11 @@
   "repo": "dracula/emacs",
   "unstable": {
    "version": [
-    20220209,
-    724
+    20220804,
+    618
    ],
-   "commit": "60f4e0c67aeeaeb1632cd82b96f4ff5ee83bd1f4",
-   "sha256": "0ixmdjbi9zvgim6s5j0slc744zwz5l069bvbsinxmi8fzpiln68m"
+   "commit": "37b3979b91b06a0520a0d326bc323b4dda280123",
+   "sha256": "1z4zk38agf2j36gbrj3wmngmk617mc6id8y4c11kvva2fd7l60am"
   },
   "stable": {
    "version": [
@@ -24058,8 +24129,8 @@
   "repo": "dtk01/dtk",
   "unstable": {
    "version": [
-    20220602,
-    2129
+    20220808,
+    1529
    ],
    "deps": [
     "cl-lib",
@@ -24067,8 +24138,8 @@
     "s",
     "seq"
    ],
-   "commit": "a657a8c034746069a5b340ef7356cb7d38290ec9",
-   "sha256": "1cycdzk24g3ay1riz840bvd94vhcy7l0hx6ipb7s18pz5aw7icbb"
+   "commit": "2a76bd06d95ef0b07cad235b01107051616a5387",
+   "sha256": "1g29af3ds8c0jqk16bnay93z95brnimynp20p7w4n29n7kqfjmhx"
   }
  },
  {
@@ -24094,19 +24165,19 @@
   "repo": "jscheid/dtrt-indent",
   "unstable": {
    "version": [
-    20220518,
-    807
+    20220725,
+    849
    ],
-   "commit": "57f4072fa8acd5f7af40b11f5f33607bca324fe1",
-   "sha256": "1pimn792p93i2rs08al32xr3p9csp645ai5830mgjza6nkkqhxml"
+   "commit": "d4fd1b4977eb0d534844fddf01c3c51c70c57205",
+   "sha256": "16g4bv2py423l19n0kaz18a41wk5fsrpnqzifdss6amqh0dqyvmf"
   },
   "stable": {
    "version": [
     1,
-    7
+    8
    ],
-   "commit": "66fc30af02901db023e464a24d2b5fb3ff472794",
-   "sha256": "0ihwmkxgbd0mgfvzisjiwvyypa9z21ckyxdnkf9y5lxywjyr39zh"
+   "commit": "d4fd1b4977eb0d534844fddf01c3c51c70c57205",
+   "sha256": "16g4bv2py423l19n0kaz18a41wk5fsrpnqzifdss6amqh0dqyvmf"
   }
  },
  {
@@ -24184,8 +24255,8 @@
     "popup",
     "s"
    ],
-   "commit": "ba4127336d897f5656032694bbe22c490ecbb000",
-   "sha256": "07r4c4wrffbk6qvgyjg4k7jz0viym2qfpkqql6xg1rpan1sp9rk7"
+   "commit": "0a783d1db610ff1dc4e1b7869589cff16ff92f7a",
+   "sha256": "0m67a9zdgdwgl4w24qcla10xgjgk88mg7a9jsfsj1cyqngrm0kjs"
   },
   "stable": {
    "version": [
@@ -24225,20 +24296,20 @@
   "repo": "ocaml/dune",
   "unstable": {
    "version": [
-    20210909,
-    1010
+    20220805,
+    1652
    ],
-   "commit": "02a51a1318f3bdb9f7b6c016c258d3c9df1c9b9b",
-   "sha256": "0f74jpf3p9b0x6a28vafix6jmh8xmphl323cz9zbl1ki8jna8n3w"
+   "commit": "dcde9174164aa82708d3108eef40287b363cc8ea",
+   "sha256": "18ghh62273ybmzklzccy7qg6xasdfk75906qn06yw4xhkwbxlldg"
   },
   "stable": {
    "version": [
     3,
-    3,
+    4,
     1
    ],
-   "commit": "b3232b22e13ff2fe4db994ba7ae3db727d1493cd",
-   "sha256": "0wdja70l7y1cj1d0sijm0q0cbics8xd9wqka7zyb29y1cc57pasa"
+   "commit": "ac188544b55357c1fff277f54d1481d28a634e19",
+   "sha256": "02zn79l7y7rvy7b6bimlf5qymrvzc43w8q7l4jx3k8wzn2g5326z"
   }
  },
  {
@@ -24324,6 +24395,21 @@
    "sha256": "14nd544ispfj165ys6lv9bpy41p9j8kf4lwy73qigr4c7qlf43by"
   }
  },
+ {
+  "ename": "dwim-shell-command",
+  "commit": "61d5717cacebf03cb9ace2f16a877cc07890c013",
+  "sha256": "0skfqspgcykgpmf4akb52z606xk12ycg2h37w43nrg8lhvyaxalb",
+  "fetcher": "github",
+  "repo": "xenodium/dwim-shell-command",
+  "unstable": {
+   "version": [
+    20220809,
+    738
+   ],
+   "commit": "f89b831f6f66326f63905b800d95bda233bf9765",
+   "sha256": "1msnbqwj9czclndgmgi8mf05lbl4qwi5knq9zsw3ydr262gjaiqq"
+  }
+ },
  {
   "ename": "dyalog-mode",
   "commit": "1a8f86df54f1243fea71e1e73ed0b9fb049032bd",
@@ -24749,8 +24835,8 @@
     20220526,
     1434
    ],
-   "commit": "4fe2cafbfeb73d806ebea8801c3522ff2886f30b",
-   "sha256": "05m121lw90rjs1a6wq8gvqxzydm4940x30xp3kh1v5x4zwwcf03b"
+   "commit": "5e2b881d321c588fed05875819e2b749d33abe0e",
+   "sha256": "0a0i2a5mqj9s5shb3wj3mhc2j7n0dmkqhid81cxflll9m0mkaryp"
   },
   "stable": {
    "version": [
@@ -25028,8 +25114,8 @@
     20220606,
     1846
    ],
-   "commit": "89a868226e7ddb303548e82a81f76fbb0e5b21c5",
-   "sha256": "0hqlvjhbx6zz11dhnacqgi62mwwbiji95jgv2zwdl9y1zmizd23c"
+   "commit": "89df6ca4215b3a325dc94a8f246f403cacc99745",
+   "sha256": "0323d3ldj1f2z8k5hl7n31ywz6rh2ll62wvs0v7d6nps09zhm318"
   }
  },
  {
@@ -25040,11 +25126,11 @@
   "repo": "flexibeast/ebuku",
   "unstable": {
    "version": [
-    20220626,
-    1336
+    20220725,
+    832
    ],
-   "commit": "b046d9417edda5cb078041ea0e920d0688255060",
-   "sha256": "14c336pvyxfys3rb9vmqzv9zlbcl0r2k150xrfvyl0qs0syvbc28"
+   "commit": "5b8bf34b8ea5d05f0b8dfc12bfea825f9cffbeda",
+   "sha256": "04733lqa6z3kmdjcgdi58q3wrqan2qib43rvjw51qc739fwmwb5y"
   }
  },
  {
@@ -25139,8 +25225,8 @@
   "repo": "ecukes/ecukes",
   "unstable": {
    "version": [
-    20210202,
-    1241
+    20220802,
+    1502
    ],
    "deps": [
     "ansi",
@@ -25150,8 +25236,8 @@
     "f",
     "s"
    ],
-   "commit": "d173cdf487bc2c62305e2232db96290bc021950f",
-   "sha256": "182qgddfv8nd89y1l55rs5vm5i61ayc8cxbplb8zx0alnid9xrw1"
+   "commit": "3fff6edbf4acfab5b9e042c307bc5bbfac1c550f",
+   "sha256": "0y953fxhxgbkjvh87wq3vkmkhs5pbafwhyflcq2d6krbb1w6jcwh"
   },
   "stable": {
    "version": [
@@ -25903,8 +25989,8 @@
   "repo": "joaotavora/eglot",
   "unstable": {
    "version": [
-    20220715,
-    1158
+    20220726,
+    1405
    ],
    "deps": [
     "eldoc",
@@ -25914,8 +26000,8 @@
     "seq",
     "xref"
    ],
-   "commit": "33c464f658de70f36c27237d57b9c9858c68bc81",
-   "sha256": "1qplg6ilrr5p28mn3jflqkidz04s475q2nl53qdfh2mvhviwwklz"
+   "commit": "000b7fdce93ed29c505a7fa75baaf87094fd690a",
+   "sha256": "0x4b592vx1x63avmybdi6n6v7ik1v15idhbf1dpda2m54fhrf7bn"
   },
   "stable": {
    "version": [
@@ -26211,8 +26297,8 @@
     20220622,
     2008
    ],
-   "commit": "15f6af6035ad1f159ac931268ec3431ce4cdf2ec",
-   "sha256": "0zdjlcfpq8xb871r2m2i8ah08mqpwnm375s42z3qgbccz63v8hy8"
+   "commit": "cf6350c637a3151c16324768cf9c472d060f70df",
+   "sha256": "0d8w9m8rm6b2m86m6mq2sz5nfh9m3dizxcryn5qwwlv8hrlpir14"
   },
   "stable": {
    "version": [
@@ -26646,11 +26732,11 @@
   "repo": "Mstrodl/elcord",
   "unstable": {
    "version": [
-    20220708,
-    55
+    20220723,
+    33
    ],
-   "commit": "c3c9d318171c2627a64e6f34eed5942e4f5ad369",
-   "sha256": "1p78rdpin836giqmz479awbjzp6mass3mjrsbxbrp5yak4swhjwg"
+   "commit": "7aacd702335b4ab3344d3815c0fffed319effdf9",
+   "sha256": "15rjghwgvnd00ql62x03smsban15g7asskqkvhn2znqfsngbxs3b"
   }
  },
  {
@@ -26695,11 +26781,11 @@
   "repo": "doublep/eldev",
   "unstable": {
    "version": [
-    20220715,
-    2010
+    20220807,
+    1244
    ],
-   "commit": "0d2f46eb41180ada741725f9ea2e1272491591c4",
-   "sha256": "0c87rb8r2ghhj49xdjpiqq4b8222mi3bmmc97m63844zii1fjsc5"
+   "commit": "a9d5607372b0935fb1b84a81bfcbdf60a7bf7ca8",
+   "sha256": "1159kz63fsw116bl42vhfgnzck1g5x6vj41pwz7jl2cx4fgcc7pc"
   },
   "stable": {
    "version": [
@@ -26719,11 +26805,11 @@
   "repo": "casouri/eldoc-box",
   "unstable": {
    "version": [
-    20220612,
-    243
+    20220729,
+    844
    ],
-   "commit": "39b44c99a02299fc7270f1c1832fb37149f8b924",
-   "sha256": "077y6dhxs032r9y7b1if9d2113bvhn3j1vinyh8l16fnnd02cxsi"
+   "commit": "4a57d48115501c68665535877e58694281a50563",
+   "sha256": "0iw3z8hjcsy7lw5zy3b8pyl3m5pahy5zfa0s4hn012g563f9yx8m"
   },
   "stable": {
    "version": [
@@ -27090,10 +27176,10 @@
  },
  {
   "ename": "elfeed-goodies",
-  "commit": "e6ebb8d23961fd9bfe101f7917caa3b405493f31",
-  "sha256": "0zpk6nx757hasgzcww90fzkcdn078my33p7yax7xslvi4msm37bi",
+  "commit": "8d39d68623d62a0565f371f0d125e2d18276e1b7",
+  "sha256": "1hwjydi6kzkr44xafr28yf5bj879808nf6l6zvmia2pjgridwaad",
   "fetcher": "github",
-  "repo": "algernon/elfeed-goodies",
+  "repo": "jeetelongname/elfeed-goodies",
   "unstable": {
    "version": [
     20220614,
@@ -27128,8 +27214,8 @@
     "org",
     "s"
    ],
-   "commit": "d28c858303e60dcb3a6eb18ea85ee3cb9e3dd623",
-   "sha256": "189hr2pqpm9vpz06frkl6r3k6q6ispx97zj24lczcli44l7d8gsz"
+   "commit": "f8715f20fc5e51d1b284667951ca23638475fcba",
+   "sha256": "00wdhxj60v9mcjysp5hsdm5pmch1vqkmry040v6mwa44gabrnk75"
   }
  },
  {
@@ -27154,14 +27240,14 @@
    "version": [
     0,
     8,
-    0
+    1
    ],
    "deps": [
     "cl-lib",
     "elfeed"
    ],
-   "commit": "4a59e26216ceb6eb466781f15b6ac770b90437f6",
-   "sha256": "07r1qlldgd0kfikd0y737y5n42ab3nkw2s5jx7frimj41yandbdp"
+   "commit": "b813574faefc1ac4825da19b40f620339b6badff",
+   "sha256": "0k9rkghp9rg7aidmx7q0n4wpb9z5cwr7j8z167yzaqgf9s3y4jj2"
   }
  },
  {
@@ -27234,15 +27320,15 @@
   "repo": "karthink/elfeed-tube",
   "unstable": {
    "version": [
-    20220703,
-    2128
+    20220716,
+    1217
    ],
    "deps": [
     "aio",
     "elfeed"
    ],
-   "commit": "5817c91f5b3b7159965aa73839d2a0a08fd952bd",
-   "sha256": "1w22n54gm8my4r4kvi2id6s2wghsqdazzk168v79kw8kfw32vyy9"
+   "commit": "a048950b9dc6d33741ed3224d6d8440fe4408742",
+   "sha256": "0a8fj2wy9y2k0qrszd4vbizlgpwywjrkjz1vs7x4smbf9cj5mxaw"
   }
  },
  {
@@ -27260,8 +27346,8 @@
     "elfeed-tube",
     "mpv"
    ],
-   "commit": "5817c91f5b3b7159965aa73839d2a0a08fd952bd",
-   "sha256": "1w22n54gm8my4r4kvi2id6s2wghsqdazzk168v79kw8kfw32vyy9"
+   "commit": "a048950b9dc6d33741ed3224d6d8440fe4408742",
+   "sha256": "0a8fj2wy9y2k0qrszd4vbizlgpwywjrkjz1vs7x4smbf9cj5mxaw"
   }
  },
  {
@@ -27364,16 +27450,16 @@
   "repo": "Wilfred/elisp-def",
   "unstable": {
    "version": [
-    20220704,
-    2144
+    20220803,
+    1647
    ],
    "deps": [
     "dash",
     "f",
     "s"
    ],
-   "commit": "7e9c950288d5f90b6f5ab0a9846e29db384f4fd4",
-   "sha256": "01ipd1if6l320m8hg6xqhmxbd0k6qn7ysfrc0cng02l0y3k8d44c"
+   "commit": "1d2e88a232ec16bce036b49577c4d4d96035f9f7",
+   "sha256": "0slywahznd20369ghyl51mw58svq31042sfljfq53pc7p4f5n15y"
   },
   "stable": {
    "version": [
@@ -27963,8 +28049,8 @@
     20220526,
     1512
    ],
-   "commit": "b200d979bcbfe2df0f7c0074aeb5497251ed47a8",
-   "sha256": "1gmwf3wv984vxnr42936kyb4npkwc3mwpm81akprxm5ggzz0zigd"
+   "commit": "2e2048bc335d170b5680e97c6a4cccd71eb85129",
+   "sha256": "0692a38g39jxzby3q88674ghldda7n0zaby0l06ra3a70cdhvj12"
   },
   "stable": {
    "version": [
@@ -27984,11 +28070,11 @@
   "url": "https://thelambdalab.xyz/git/elpher.git",
   "unstable": {
    "version": [
-    20220715,
-    612
+    20220809,
+    253
    ],
-   "commit": "b42463a49eca1f319bc1830f70295e8f127fb40b",
-   "sha256": "04mkk3v3vy49cac18dv641cxz120v0wlzkjvwmzlvfx6zr1gnq5j"
+   "commit": "b5269970249871a8889950a3e47bdff51eb0420c",
+   "sha256": "0j69l2wbzhw33wwnfvmscpn1isry9aycghhs36h6vsa3wc7zml1a"
   },
   "stable": {
    "version": [
@@ -28372,11 +28458,11 @@
   "repo": "tecosaur/emacs-everywhere",
   "unstable": {
    "version": [
-    20220628,
-    1501
+    20220806,
+    1536
    ],
-   "commit": "cbe56e216df38756de11370535601b5324fdc63b",
-   "sha256": "1xdahfnrvfda427grv69agx4ry3mq30nyz1ay01a23ijjlrf4q58"
+   "commit": "a1b16b53c5211607fa0f76c80aebb3a72f645ae1",
+   "sha256": "1jgr1f2nrnw5rsvnsxmvnlrr48fxrb895q4mpawnaw17xx13llpg"
   }
  },
  {
@@ -28759,17 +28845,16 @@
   "repo": "elken/embark-vc",
   "unstable": {
    "version": [
-    20220703,
-    1008
+    20220720,
+    613
    ],
    "deps": [
-    "code-review",
     "embark",
     "forge",
     "s"
    ],
-   "commit": "6124909d8b07c70a0eb3bcaf47f1c3a28698528a",
-   "sha256": "0rcnmqvsvwwqa8f9j4jflk9b15l4577ay3q2c3mdhx46g3q1c9cx"
+   "commit": "4a6fcf96d07c79ab8c5f4fe3f84b4335a2a4033f",
+   "sha256": "1xx66szz5y9w7cdj1gp3arn49z49sqf3f7plchcqzzn6aiz88ddr"
   }
  },
  {
@@ -29368,6 +29453,29 @@
    "sha256": "0k5ns40s5nskn0zialwq96qll1v5k50lfa5xh8hxbpcamsfym6h8"
   }
  },
+ {
+  "ename": "encrypt-region",
+  "commit": "1ed03e2c07f97fe5f631cd8c2212570ebc807ba8",
+  "sha256": "1x8c92q233icgq69rgcfkag5h27sw9zp2ihkxvilyspsdcv516ai",
+  "fetcher": "github",
+  "repo": "cgshep/encrypt-region",
+  "unstable": {
+   "version": [
+    20220802,
+    918
+   ],
+   "commit": "8ff5704bc6f4c57f935a8b7680129e599bbe474f",
+   "sha256": "08dd1grxlbb8mlwp46z35pbvh80y68mcq351id0mz8wwxi7ivan2"
+  },
+  "stable": {
+   "version": [
+    1,
+    0
+   ],
+   "commit": "76d4e621c188467bfb9608ab9662215e7352cd77",
+   "sha256": "0zkadhk4cdmmhdshl9r6zsxjvlprk1d9nzswvp4qzri6y31clvbq"
+  }
+ },
  {
   "ename": "engine-mode",
   "commit": "ea1b5dfb6628cf17e77369f25341835aad425f54",
@@ -29406,11 +29514,11 @@
   "repo": "zenspider/enhanced-ruby-mode",
   "unstable": {
    "version": [
-    20220707,
-    1949
+    20220717,
+    652
    ],
-   "commit": "23ee0e8690a157d9c81d7aec179c82f0bba309b8",
-   "sha256": "0rsx48lkv9j9gc9mx6ky65z8ab88fxf06ffyqvxxibnb9idjsmy6"
+   "commit": "8dcb8888cd8007420594212945fee88f82b663f6",
+   "sha256": "1p98jxfjvc4y42sk5hja1v9vrqycgpj2zqx1fgjaqac0a4f0032j"
   },
   "stable": {
    "version": [
@@ -29510,15 +29618,15 @@
   "repo": "purcell/envrc",
   "unstable": {
    "version": [
-    20220604,
-    1519
+    20220809,
+    1320
    ],
    "deps": [
     "inheritenv",
     "seq"
    ],
-   "commit": "7f36664fc6d97a7ca77c6c3e0c6577b72fa0b70d",
-   "sha256": "0858d36xgc6r4s116hc4pb8jf1j1l9ixws9xpk39a8h1diw3gplm"
+   "commit": "2a6257b5fdf51e77e41038c934fe81015c85fbde",
+   "sha256": "1s71pzj1lqvdxv00j3k6yvmk9hf7qb72p4y63fj8nnw2d4kpb6j1"
   },
   "stable": {
    "version": [
@@ -30309,8 +30417,8 @@
     20200914,
     644
    ],
-   "commit": "5d30d8e7a25dfced02edefd82699f1f7b6f79316",
-   "sha256": "022jzidrgx66k40i25wd49p8q9gh8x7s2m7qnxpqcfjbmgdy624p"
+   "commit": "5d2d77abbc0c97f5b23d7089797c3ef8796508dc",
+   "sha256": "1ayprcd7alryqz89p5gi3wawbc72210r7j8jw7naind7wwkjz386"
   },
   "stable": {
    "version": [
@@ -30334,8 +30442,8 @@
     20220215,
     1844
    ],
-   "commit": "34d362faf2a6272280b52585a5570a04d7fd63e4",
-   "sha256": "1n3x4906iwgw34pvkjc8sv0pzznnj4hp0j2fjlnk2kifi977ay97"
+   "commit": "c58471e58117409c9470a04f9dc1de6c765aa86d",
+   "sha256": "1xhbxcpcvc9vy66qp4ap26cg44dx2j7zarljmmw801ckcmv3ff84"
   },
   "stable": {
    "version": [
@@ -30869,14 +30977,14 @@
   "repo": "Phundrak/eshell-info-banner.el",
   "unstable": {
    "version": [
-    20220531,
-    940
+    20220728,
+    1006
    ],
    "deps": [
     "s"
    ],
-   "commit": "b7f2bfc0137be9cdc3dfe26a71e1984d3c3bcdc4",
-   "sha256": "0xj9cmcm8cfmmnvjs2wwhqc9j7jwydywscbwq16clwb3v4v5gj1i"
+   "commit": "2f4e59ea7ac2129b175af2b6acf353b29687fb9f",
+   "sha256": "1362fag0hxsiah0y6rwwkrbxn01h07l59a73xr2piwl1m6imsihr"
   },
   "stable": {
    "version": [
@@ -30969,14 +31077,14 @@
   "repo": "4DA/eshell-toggle",
   "unstable": {
    "version": [
-    20210407,
-    2039
+    20220718,
+    729
    ],
    "deps": [
     "dash"
    ],
-   "commit": "7160518ca56444fead841b8acff59aeffc7cebb3",
-   "sha256": "0g0cg71n0cp1576i2qkgvg729gw1927vq0js3s64v5b8p9hmb1kq"
+   "commit": "d4e884624f02e68b267b0044322ad17baa6780f8",
+   "sha256": "13bb0dyhncph6rxihlf4fy7p92nyxz0ylld8vx1sj4551sv5ifn9"
   }
  },
  {
@@ -31289,11 +31397,11 @@
   "repo": "emacs-ess/ESS",
   "unstable": {
    "version": [
-    20220629,
-    1607
+    20220727,
+    1131
    ],
-   "commit": "1069abd4e241ebc223e15c2060d1818ac772c845",
-   "sha256": "1x4fbjfkynnqfg9l8660m5zh47a0irsxlir0fvh1cq6yp0hwkw1r"
+   "commit": "b8167727d3c51f7adee6ebcad698ab566b68a55e",
+   "sha256": "1g3bih73fr8vinasw19kag28f1d2z9isxa5n9jk52vi0rcspmsb1"
   },
   "stable": {
    "version": [
@@ -31907,15 +32015,15 @@
   "repo": "emacs-evil/evil",
   "unstable": {
    "version": [
-    20220705,
-    1432
+    20220809,
+    2107
    ],
    "deps": [
     "cl-lib",
     "goto-chg"
    ],
-   "commit": "0e501d17c5dc2944f23fe5046b030d0c641665c5",
-   "sha256": "1iqj8ja7nhp0mh9nih6fmf68xf6qnx24bnyi6gjsdj3df1j7xps3"
+   "commit": "87a1fc7fdf75feaac1b0fd163ca60694eda1834e",
+   "sha256": "0lp9h23ymzz8xqxr5rxaan8jzj4lynmvcvrc459xvh7dv2j2wl83"
   },
   "stable": {
    "version": [
@@ -32108,15 +32216,15 @@
   "repo": "emacs-evil/evil-collection",
   "unstable": {
    "version": [
-    20220712,
-    758
+    20220809,
+    650
    ],
    "deps": [
     "annalist",
     "evil"
    ],
-   "commit": "9cea83273c1af812e2e3feab1ec13ab54aba25a0",
-   "sha256": "10lnf016qf8wb3wxhky2j2hfni58b2d2m1p97v21b0jwiga7bzcj"
+   "commit": "c1ede88de9b09f280e4a37c671b6dd540bf1028a",
+   "sha256": "1zx14vm9a7gf38vm4fzby0rg9dgwryp299k735v8f6xghgvpx0k4"
   },
   "stable": {
    "version": [
@@ -32677,8 +32785,8 @@
     20220608,
     1134
    ],
-   "commit": "271551560c3c8c066b29d335f781ff9b5aefe746",
-   "sha256": "1vzpmr33smi1kgcrxj7jl8wvk1ffvy2bf6p6pki0r53lk03mf8fr"
+   "commit": "296cc6580b990dec41893bdb08d8294ded4cb91b",
+   "sha256": "0ir05gr0a60l7l02pimq6f2wd227cr1138l6rwz1lgd5b2x9ymsz"
   },
   "stable": {
    "version": [
@@ -32803,11 +32911,11 @@
   "repo": "redguardtoo/evil-nerd-commenter",
   "unstable": {
    "version": [
-    20220524,
-    1231
+    20220718,
+    1414
    ],
-   "commit": "386cd758a477d1b1ba742ef698ecc19916b43fbe",
-   "sha256": "1gg6g14nyizfagn5dgqr8qrfcyvlbcm0jvlb2wqp5z2wp1dyzqkg"
+   "commit": "b1a92221c9735c2681806a3d5a86c7258e73089f",
+   "sha256": "1bbkscmnfy7xkkhjkpxp5qc7izv5azqb4z9a4az6s9744s50maf6"
   },
   "stable": {
    "version": [
@@ -32842,14 +32950,14 @@
   "repo": "juliapath/evil-numbers",
   "unstable": {
    "version": [
-    20220711,
-    930
+    20220731,
+    2346
    ],
    "deps": [
     "evil"
    ],
-   "commit": "61dde4e3715fd1255df8f87a37d9c8022e909bf4",
-   "sha256": "006s8azhypp5n7jnvqkb4rmzqmnsdwj87c3r97zhjzgi2jq953gx"
+   "commit": "7bd9bb0bce2ed61fa256952fbf37fc5259928925",
+   "sha256": "0z8rma0h615lybvbx67apcddy7jfm4lbrg6hr5k4hmll3q7b594r"
   },
   "stable": {
    "version": [
@@ -33425,8 +33533,8 @@
    "deps": [
     "evil"
    ],
-   "commit": "0e501d17c5dc2944f23fe5046b030d0c641665c5",
-   "sha256": "1iqj8ja7nhp0mh9nih6fmf68xf6qnx24bnyi6gjsdj3df1j7xps3"
+   "commit": "87a1fc7fdf75feaac1b0fd163ca60694eda1834e",
+   "sha256": "0lp9h23ymzz8xqxr5rxaan8jzj4lynmvcvrc459xvh7dv2j2wl83"
   },
   "stable": {
    "version": [
@@ -33628,15 +33736,15 @@
   "repo": "meain/evil-textobj-tree-sitter",
   "unstable": {
    "version": [
-    20220715,
-    1530
+    20220805,
+    1520
    ],
    "deps": [
     "evil",
     "tree-sitter"
    ],
-   "commit": "9dce8dab68c954ae32095328cf898eb856fc341a",
-   "sha256": "08s2za167a76p6z40cdpi1b10968sf4mvwgm0sinvqh26pqqz9n4"
+   "commit": "7ec5835662941ce64201281bc0ed0f31ee34e48a",
+   "sha256": "10kh8idwlcxa9f7f5jmwg1sykm3v1lv50lf3zqn13k1blj0k0ya0"
   }
  },
  {
@@ -34197,11 +34305,11 @@
   "repo": "magnars/expand-region.el",
   "unstable": {
    "version": [
-    20210708,
-    1952
+    20220729,
+    659
    ],
-   "commit": "7e5bbe2763c12bae3e77fe0c49bcad05ff91dbfe",
-   "sha256": "167mxvhpr1laad3iznpxbfczvzjyi5c1w6h58amn60gq8v78j9rl"
+   "commit": "c5c4362741deebb0985a8a29f9b8b0e25160764a",
+   "sha256": "17h58v5mnggbrwrp61cwkqx8hzazkdqyz9p6s1hl9g2hys7zkb00"
   },
   "stable": {
    "version": [
@@ -34343,6 +34451,21 @@
    "sha256": "1k2j8szavyq2wy5c0skvs03a88cr9njy7y63b7knh2m92nw4830d"
   }
  },
+ {
+  "ename": "external-dict",
+  "commit": "3ab82a8b7a785cb4b25af78d2cf6e1537fb0f78c",
+  "sha256": "146g9378cgzrgk3q590ch47sv2bn2i3r815idbr3xv3dm21913wb",
+  "fetcher": "git",
+  "url": "https://repo.or.cz/external-dict.el.git",
+  "unstable": {
+   "version": [
+    20220801,
+    2349
+   ],
+   "commit": "aa051548ca850d15f939acfa82b358f756a761f6",
+   "sha256": "1nnkyy7wi5zkb511bsp8j95p88rd451nfncyvss27ldrscnizjf0"
+  }
+ },
  {
   "ename": "extmap",
   "commit": "91ef4352603cc69930ab3d63f0a90eee63f5f328",
@@ -34462,10 +34585,10 @@
  },
  {
   "ename": "exwm-mff",
-  "commit": "78f94ec4d5f83020003cbdb7b954213dfb0f242b",
-  "sha256": "10qjdhdkvyavjl43cyq9czvfbx8s0riiby0fss6v0snxdhg4qysd",
-  "fetcher": "github",
-  "repo": "ieure/exwm-mff",
+  "commit": "3760d6c7908a03034979fbebdc2b52727ecef40a",
+  "sha256": "0zwkqqhas67bcdlkxvabqfjblh0b2yfl7bnp3f7ixa6n8yqgjn1i",
+  "fetcher": "git",
+  "url": "https://codeberg.org/emacs-weirdware/exwm-mff",
   "unstable": {
    "version": [
     20210603,
@@ -34893,6 +35016,21 @@
    "sha256": "05lwcwf412m717yhwpjrswqkm8c3i7391rmiwv2k8xc1vk6dpp4g"
   }
  },
+ {
+  "ename": "fancy-compilation",
+  "commit": "01f74f003f04d7bd650d833b719b7cf68f2d4a2d",
+  "sha256": "0g3wmhbw2xmgpnnpc39aj0s7cxkwwqbgladicxx4hvpcfr94s1pf",
+  "fetcher": "git",
+  "url": "https://codeberg.org/ideasman42/emacs-fancy-compilation.git",
+  "unstable": {
+   "version": [
+    20220725,
+    2313
+   ],
+   "commit": "6d98cf908b0bbd6286a55e6bf11905010468a006",
+   "sha256": "0b4c8wr8r1ch0g8s7whpxxfj3gsysaay4n1xznas36157v9d4135"
+  }
+ },
  {
   "ename": "fancy-dabbrev",
   "commit": "1ac5a3797d9882235de984739d5a2bf122b64540",
@@ -34966,14 +35104,14 @@
   "repo": "condy0919/fanyi.el",
   "unstable": {
    "version": [
-    20220702,
-    812
+    20220805,
+    216
    ],
    "deps": [
     "s"
    ],
-   "commit": "07815b29decc08994e7b6ae24be188047531b1b9",
-   "sha256": "01qnlfcjf7gr0bax94b6s79qf6r3pkvv2h30kmkz630x8a6wsgzf"
+   "commit": "031c7ab7a16113bdca2b351781dc95aff9658c9a",
+   "sha256": "0d9v93ll884srr8f6di1iyp396wr0bklip6cv0xydw3mimv2rv3x"
   }
  },
  {
@@ -35270,8 +35408,8 @@
     20220418,
     848
    ],
-   "commit": "e204d9e204b767cf95d6a051ff283f05dc51e9d3",
-   "sha256": "0zg4nkwfwmil2a3n2gnrwsj14dkwb1hm1mbcgcrg2dgvh45idns6"
+   "commit": "177d065db5984cbfaa66c375d13d5f1ccbb5f4a7",
+   "sha256": "0qwkpv146bi5ias5wl2c4mffs6bnp8kphcg24bil4kn0v35s51d5"
   },
   "stable": {
    "version": [
@@ -35705,8 +35843,8 @@
     20220702,
     1332
    ],
-   "commit": "677352621db8bf4a28be4e7a1c73dd3ce111f02a",
-   "sha256": "0pw373r9ffgkby8k0mwwxrwcb6zq2bk4kij62lqcjkf9bwkd4ghi"
+   "commit": "af7bc59a3b9ab626bea88ff81b9227cc22c09362",
+   "sha256": "1gjvsj5giznd4a74hh5dh30ckrkx206s7i2ssxx4954f720qxs7k"
   },
   "stable": {
    "version": [
@@ -35824,8 +35962,8 @@
   "repo": "LaurenceWarne/finito.el",
   "unstable": {
    "version": [
-    20220704,
-    1022
+    20220722,
+    1932
    ],
    "deps": [
     "async",
@@ -35836,8 +35974,8 @@
     "s",
     "transient"
    ],
-   "commit": "508f6699795528c579b235f4f7726b5aa5ad9595",
-   "sha256": "1raq1l4ixap83n98wf7a7dzd2mx2i1mgfsksim00x1qy9fpr5qar"
+   "commit": "cb4ed363d2ada2bff621c6b6586fe0c3342331b6",
+   "sha256": "0600b0f5m6s38r1m5z21gzl1pp29sircm89y5rf6imqgwasnx9gd"
   },
   "stable": {
    "version": [
@@ -36351,15 +36489,15 @@
   "repo": "plandes/flex-compile",
   "unstable": {
    "version": [
-    20220205,
-    205
+    20220729,
+    145
    ],
    "deps": [
     "buffer-manage",
     "dash"
    ],
-   "commit": "2da0e5e791896810747c710276ff3a1d0465d843",
-   "sha256": "0xix6j99hb1l0ml8ry2zcz74n86572bnq5czr0xni8hvrgxa9b61"
+   "commit": "cf28cf68f025b0090f9a8ae82326b647dced2d66",
+   "sha256": "03la8jd4n15gx92xl7z5b29xjly2if0pva2bfzqvsm88njp4wgaw"
   },
   "stable": {
    "version": [
@@ -36397,15 +36535,15 @@
   "repo": "wanderlust/flim",
   "unstable": {
    "version": [
-    20220503,
-    1442
+    20220720,
+    1311
    ],
    "deps": [
     "apel",
     "oauth2"
    ],
-   "commit": "f8dcbb8b4e6fa0d72212d478fb4a1e74804a2aa8",
-   "sha256": "1ld9srm0vzjqld2rcm5dyyk1prw0xhj5ladkdmrk9zq4jqflxchr"
+   "commit": "b27f4ae0bff18791bf41efa346cdc2eb35ad53e7",
+   "sha256": "1yd1f3fg64lk9isf0dvd2afkgq6fw6h5f7k0afz0nbs0vid482s1"
   }
  },
  {
@@ -36698,8 +36836,8 @@
   "repo": "flycheck/flycheck",
   "unstable": {
    "version": [
-    20220612,
-    1800
+    20220729,
+    1039
    ],
    "deps": [
     "dash",
@@ -36707,8 +36845,8 @@
     "pkg-info",
     "seq"
    ],
-   "commit": "c955fd6fb970eed5fdecf675369d3d61a41f6c68",
-   "sha256": "1dcacgzh7hxvsyw7hjc5l2qdy8p3nrgfx5rlzkv57j06h075nq5l"
+   "commit": "8541a61053bba1f2f31d0791e597cd3c78a21456",
+   "sha256": "1rh76xwiikcq2pbq5i2nf5dx1dsgaqlgmjpcm011w99m0nzg7bvi"
   },
   "stable": {
    "version": [
@@ -38123,14 +38261,14 @@
   "repo": "emacs-languagetool/flycheck-languagetool",
   "unstable": {
    "version": [
-    20220704,
-    637
+    20220731,
+    2301
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "8dca25f9fa79d6871fef9fdeeb1858474a8e9f0c",
-   "sha256": "1w1w049zcid8l2f0qyqv1g8sfbnwsbp28vkriwcnxywn9vmi4pzc"
+   "commit": "53b3e46d47a0e70fd2e5c49fea9134ee9aa41793",
+   "sha256": "1di51jp20ymqkp777rsvwkqzr9vpnpi90b8bd4db5v2ji46xrkjf"
   },
   "stable": {
    "version": [
@@ -38366,29 +38504,30 @@
   "repo": "flycheck/flycheck-ocaml",
   "unstable": {
    "version": [
-    20170730,
-    2153
+    20220730,
+    542
    ],
    "deps": [
     "flycheck",
     "let-alist",
     "merlin"
    ],
-   "commit": "8707a7bf545a8639a6a5c600a98d9a2ea1487dc9",
-   "sha256": "13vzxkjq6v1f1i9zgxgjbwpiba04k9frkcl2wx6a9h3vgd7jyay0"
+   "commit": "77f8ddbd9bfc3a11957ac7ec7e45d5fa9179b192",
+   "sha256": "0ndqd5s43la6nyrzff7w4d7kb7ya77i0givi8p8cik4r8nfxwjnd"
   },
   "stable": {
    "version": [
     0,
-    3
+    4,
+    2
    ],
    "deps": [
     "flycheck",
     "let-alist",
     "merlin"
    ],
-   "commit": "9b4cd83ad2a87cc94b5d4e1ac26ac235475f1e6c",
-   "sha256": "1phfarws2aajkgcl96hqa4ydmb1yncg10q2ldzf8ff6yd6mvk51l"
+   "commit": "7f7530043d0a52f4900ced5d202534dd5e855363",
+   "sha256": "1kwg0aylv4bb3hfgrid8wnd3fgcb6iqzhnb4a7js1cs4gh2c3ga1"
   }
  },
  {
@@ -38499,15 +38638,15 @@
   "repo": "emacs-php/phpstan.el",
   "unstable": {
    "version": [
-    20210714,
-    1805
+    20220723,
+    1451
    ],
    "deps": [
     "flycheck",
     "phpstan"
    ],
-   "commit": "4f990bf51cc65b3bdc63f4991e007d03b76932a2",
-   "sha256": "07iqv6jd7a49vmfp4fz9dwvxhhl50wkpyisazr2rxwfs9i72n00m"
+   "commit": "e229e990e36a2bfb88503bfe2bb6f2836eaa2874",
+   "sha256": "1235m8q85rijgx9a5jn3p812hdffjlnalh7nvdl3qgxjsf2c4bd0"
   },
   "stable": {
    "version": [
@@ -39609,11 +39748,11 @@
   "repo": "s-kostyaev/flymake-go-staticcheck",
   "unstable": {
    "version": [
-    20190708,
-    1325
+    20220804,
+    1907
    ],
-   "commit": "130079fcd29c3e2a72f8325f3041042bcc6286f1",
-   "sha256": "1wxsk6vy9hm8gi5cvhmxmqv9415q8k2yp8636s4fb1xcp1zalysk"
+   "commit": "9098f7e07ea6513667dc6af6d9ad2fa854464d20",
+   "sha256": "15gwg431lk7n8n21dsaic3k0rjw6lbsc2g394hr3xzirywk3g40i"
   }
  },
  {
@@ -40132,8 +40271,8 @@
    "deps": [
     "flymake-easy"
    ],
-   "commit": "1c57813235fb4b1561cadc94b44635b2b612b874",
-   "sha256": "0c96x0l487a96xkgdasgpp81vjiai31cd5chwgsfyaz9bnw8zdh5"
+   "commit": "433fd05b608f06a40bb209fbea76117d896449ed",
+   "sha256": "149yk0l55p2fcvcgy0pqv3iw8mgbskycmb84bqvjg8227a38bks8"
   },
   "stable": {
    "version": [
@@ -40161,8 +40300,8 @@
    "deps": [
     "phpstan"
    ],
-   "commit": "4f990bf51cc65b3bdc63f4991e007d03b76932a2",
-   "sha256": "07iqv6jd7a49vmfp4fz9dwvxhhl50wkpyisazr2rxwfs9i72n00m"
+   "commit": "e229e990e36a2bfb88503bfe2bb6f2836eaa2874",
+   "sha256": "1235m8q85rijgx9a5jn3p812hdffjlnalh7nvdl3qgxjsf2c4bd0"
   },
   "stable": {
    "version": [
@@ -41261,15 +41400,15 @@
   "repo": "lassik/emacs-format-all-the-code",
   "unstable": {
    "version": [
-    20220701,
-    823
+    20220806,
+    702
    ],
    "deps": [
     "inheritenv",
     "language-id"
    ],
-   "commit": "aa22b06283382baf73d78064fcfd6c2f075ead5c",
-   "sha256": "0fl68l5qcf78z7m7hwb4089vqa0py46fbv9rzars450kpkc82hhg"
+   "commit": "7e375c01eeaacdf33a27b59f6cf1849bb6a0caa5",
+   "sha256": "1xh6bbwcgx6bs78vfmfv5cy16ng7i9k37kr1cpdxfchjl3ylyhw1"
   },
   "stable": {
    "version": [
@@ -41852,11 +41991,11 @@
   "repo": "pdo/frimacs",
   "unstable": {
    "version": [
-    20220702,
-    1004
+    20220723,
+    1902
    ],
-   "commit": "978665a47314f385850097442a3838ad7f3b688d",
-   "sha256": "1bvjk3g0rcjxn4anwvkd72r4phd534md350h1ryxr0frvgrpkcd1"
+   "commit": "b35fdefb60ead4d7559131601c43761973762a9a",
+   "sha256": "034x3b471xfn1ih95az59h34ad2qvb9qpav29ng5z0ry2hqcq0za"
   }
  },
  {
@@ -41998,8 +42137,8 @@
   "repo": "FStarLang/fstar-mode.el",
   "unstable": {
    "version": [
-    20220106,
-    2256
+    20220725,
+    2139
    ],
    "deps": [
     "company",
@@ -42009,8 +42148,8 @@
     "quick-peek",
     "yasnippet"
    ],
-   "commit": "c95c2a61a6c42a1fa8bab9a8eb812a41be3e6f69",
-   "sha256": "1vj0lgj2q9bjspaqd0qlfifzwilzwnhkn21csnra78bvbhk2pd3p"
+   "commit": "60489e75c6f26417068bf861b6db2935e72c38fe",
+   "sha256": "17j66xilzv0dv91jzk7v224hwpm0mlyxcsz7qf0ip8379ax1jb8g"
   },
   "stable": {
    "version": [
@@ -42040,8 +42179,8 @@
    "deps": [
     "cl-lib"
    ],
-   "commit": "5716fde9dd0aa8531894938a9930b07ce96dfa66",
-   "sha256": "1rgs8ivbh8686kva0l8wi7gx5yp3v6rk50id11axzx9qzj5p1gnw"
+   "commit": "b0badd157101d4b6b184f06726b456a00171b801",
+   "sha256": "11vpvjyh860j0k7rcysa0ssgggrai8fq6q33hqw2wz66pf2xn6bv"
   },
   "stable": {
    "version": [
@@ -42194,14 +42333,14 @@
   "repo": "jojojames/fussy",
   "unstable": {
    "version": [
-    20220713,
-    23
+    20220723,
+    1500
    ],
    "deps": [
     "flx"
    ],
-   "commit": "314280ae62a907004ce82f8bbbddf8feca497e95",
-   "sha256": "062lg7a6bb57zr1rcisk8hxagm2jd5ywphm881q87c8vkfhki2ar"
+   "commit": "d789dd9eb292ef2ff8a0959dc015f2edc67af6f7",
+   "sha256": "1h08kbd7i1g84rxmwn50rq9h67xmi615wg0yzjzdi0x4f2y56xgi"
   },
   "stable": {
    "version": [
@@ -42407,11 +42546,11 @@
   "repo": "bling/fzf.el",
   "unstable": {
    "version": [
-    20211228,
-    2005
+    20220726,
+    2216
    ],
-   "commit": "d61cecbdb60b0f10cecd50ff2ae115aeb77f9fdc",
-   "sha256": "1p392jq76jaqjk12rrnwkk4bmxmgav8bigqvp5a39c6jaw5ybrcd"
+   "commit": "21912ebc7e1084aa88c9d8b7715e782a3978ed23",
+   "sha256": "0gdqjh8996hb06bnnyhi94k69mjfrzyfgq00a9s4wwagv28sqmkj"
   },
   "stable": {
    "version": [
@@ -42571,11 +42710,11 @@
   "repo": "godotengine/emacs-gdscript-mode",
   "unstable": {
    "version": [
-    20220510,
-    944
+    20220721,
+    547
    ],
-   "commit": "d9e1f7f766c73115de8ce2815bc249069636c3db",
-   "sha256": "165xf8sg0sfnw8cvgfpym0jcfkn1dm7skpnvhrl647wmhba175is"
+   "commit": "d392e8aa7e7c6dd79ce52fb55d78f7acfa443194",
+   "sha256": "1zwhcqh3zvblmqz7ipm8r4n4qs4rv1myv3xbg5fm4axba46hpa5y"
   },
   "stable": {
    "version": [
@@ -42672,15 +42811,15 @@
   "repo": "emacs-geiser/geiser",
   "unstable": {
    "version": [
-    20220614,
-    2009
+    20220802,
+    1327
    ],
    "deps": [
     "project",
     "transient"
    ],
-   "commit": "115e1e39278e2ca32fa032b4d985eb6171935a83",
-   "sha256": "1akc6xpr3xyb9gn002nrjdwlfgq5spfacyf9m76m6y2f6rn0pwdk"
+   "commit": "bd3d4ab6d7dffd9f8565af32471dc58aaf5a2214",
+   "sha256": "1kz8sl1iyrxx5lrfj4rkzm4xcmgvxwkvxdpw37id2jh0d986x0ql"
   },
   "stable": {
    "version": [
@@ -42762,14 +42901,14 @@
   "repo": "emacs-geiser/chicken",
   "unstable": {
    "version": [
-    20211204,
-    2049
+    20220717,
+    1130
    ],
    "deps": [
     "geiser"
    ],
-   "commit": "79a9ac78f4df7c9ec1f918313c543c116dbb8b70",
-   "sha256": "19j4ar7900yp2q4i4kdwqj1g0fjywflk6jr2x5n2y3zn7pj7z9nz"
+   "commit": "a480598b5908c95bc8d3178a48f13e9072a9235b",
+   "sha256": "0jb0zlg82axp44iy51w7fh96z3pmn2k1idipznhw90hkr3wkiiqw"
   },
   "stable": {
    "version": [
@@ -42847,14 +42986,14 @@
   "repo": "emacs-geiser/guile",
   "unstable": {
    "version": [
-    20220323,
-    2352
+    20220719,
+    143
    ],
    "deps": [
     "geiser"
    ],
-   "commit": "c641fcc50b6b86ca95743122b5206cdcd475f96e",
-   "sha256": "18m5ldj4r4c2hxgvv5b4azl90r8az1kn5f3s913h971asyv4wx06"
+   "commit": "7a4945fbc199ec823da1be7283f6e81f83b2609b",
+   "sha256": "140kd55qld95fbacvcgk2823l2rh7syj6rplppxcp7yvrji5nkn0"
   },
   "stable": {
    "version": [
@@ -43152,11 +43291,11 @@
   "repo": "matsuyoshi30/germanium-el",
   "unstable": {
    "version": [
-    20220116,
-    1634
+    20220716,
+    1500
    ],
-   "commit": "54c9a56da1e86941f2580d4838fbb6097f22f349",
-   "sha256": "193ck3641skspdbggx1a5lqy6rq84k0bj3xkznrzgrcfa9iw1mmx"
+   "commit": "7292aa6870cf8b0acb34a8750da32b44d83cd65c",
+   "sha256": "029hfzzdpx89ggbcs53l05yk9v6jwschy7vn4w48zifg4svqdva2"
   }
  },
  {
@@ -43167,16 +43306,16 @@
   "repo": "thisch/gerrit.el",
   "unstable": {
    "version": [
-    20220508,
-    704
+    20220809,
+    928
    ],
    "deps": [
     "dash",
     "magit",
     "s"
    ],
-   "commit": "2ca9cf999534a94c9aa93b393f30ed373eb2ed86",
-   "sha256": "1pmjyd9b4b97fvm644gvhlg7jzxsys4kqswrp9rxdlp8w64zxn31"
+   "commit": "eaedb6a200bf76d5add77e4cb00b8b9fd57fd087",
+   "sha256": "0ygdfycpipk3g51kmw419b2r5i4240v1i3hk5xjps0ni4x87i26i"
   }
  },
  {
@@ -43295,8 +43434,8 @@
     "marshal",
     "pcache"
    ],
-   "commit": "27ccc892e94f7e747e5b879eec71119965d9ed6e",
-   "sha256": "0biljpqw14kjv0njyrahfdgglaphghva0kpfjhiprfwbd0rmmi1k"
+   "commit": "9c47468a400a97732a116c598c2cd34fd3a23fa7",
+   "sha256": "1h4b52dx9914fhavk9z34fc7d92cmzyqxm8g2qyzjgic8hq4a0qb"
   },
   "stable": {
    "version": [
@@ -43531,11 +43670,11 @@
   "repo": "Ambrevar/emacs-gif-screencast",
   "unstable": {
    "version": [
-    20210401,
-    656
+    20220714,
+    1300
    ],
-   "commit": "5517a557a17d8016c9e26b0acb74197550f829b9",
-   "sha256": "0n0gd4k1c1s8xj7p1yg7irnkaxw9f91jmjp5www5hrwhi3mbmpb8"
+   "commit": "adec408e6adab2e8e057fe0ad828749f473bfb83",
+   "sha256": "0vgslz094hr0xavkjn6lx7hw65i032jiwmxl29bdgi9xrshbv87y"
   },
   "stable": {
    "version": [
@@ -43651,11 +43790,11 @@
   "repo": "jwiegley/git-annex-el",
   "unstable": {
    "version": [
-    20190625,
-    2118
+    20220807,
+    1542
    ],
-   "commit": "1324d3f23c534fe79391a2c256bb8803054e383b",
-   "sha256": "1lfky2nsrlndlbvk6vwbswnvbvkz1sxgg0n3r5q6xykdkjym0lrh"
+   "commit": "92f2d97c89980d2cea85850353836c68903514a1",
+   "sha256": "124qa11qzh5174jaidwkllbfzhi1rw9cxfc9px8bkarzqlizsnys"
   },
   "stable": {
    "version": [
@@ -43834,16 +43973,16 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20220615,
-    1159
+    20220803,
+    2341
    ],
    "deps": [
     "compat",
     "transient",
     "with-editor"
    ],
-   "commit": "acd26dd9f3708602d4c721395d790a4af7937eed",
-   "sha256": "05xfkk4dssqcf1kgxjlr74nya7nbkjmvqhqj6rmxbq89yb46nim5"
+   "commit": "8a0cc83eff98489d3685b8585afdcebbb47c1393",
+   "sha256": "0hf3zyxwhknnkgcms5phwf5qrbzjkj5c8kpmynzb9bwr6ba8yf6p"
   },
   "stable": {
    "version": [
@@ -43940,8 +44079,8 @@
     20220423,
     1704
    ],
-   "commit": "a50672b62a678922b8c0cab95225d520f493439b",
-   "sha256": "0xywglck2z06vgwf7m7a87plcrxca06pgd4y0iq8asbl046akj0g"
+   "commit": "315e7924a2683f75bcdd5e1ed032fbf01ac218e5",
+   "sha256": "1y3fxa951qhwl56vrfqb41dhixqlv6r9l9d5rra8sswcw3hj6g40"
   },
   "stable": {
    "version": [
@@ -44054,16 +44193,16 @@
   "repo": "akirak/git-identity.el",
   "unstable": {
    "version": [
-    20220402,
-    708
+    20220721,
+    912
    ],
    "deps": [
     "dash",
     "f",
     "hydra"
    ],
-   "commit": "e7da2b3e3a5a790311431e3263b00df41d335136",
-   "sha256": "0mm5fbp9x1far97bk7n2y5hmcjbmd3iss9wx7iqh1852b4k4087x"
+   "commit": "f920916a92fad0c551cd0739e48fc09d8709bd8d",
+   "sha256": "1ig7xf9f3hs3xh8428fsjrczfhnxzzjjjij2xhgns6m0kwh5j0r3"
   },
   "stable": {
    "version": [
@@ -44256,10 +44395,10 @@
  },
  {
   "ename": "git-timemachine",
-  "commit": "549ce6acba5c3135b3d8b6fff85845c41642c53b",
-  "sha256": "1laxdv9iw1z1wnf092231iyzq4mybg3z6q02qvwi38sinscskvgn",
+  "commit": "8c097ed61b11fe7362b512fe130afe8e0e9939d3",
+  "sha256": "1np8sqfi1q1vf9pm0vrh1wgwi2rh0c0kc68k22gb1bwczcs21y6k",
   "fetcher": "git",
-  "url": "https://codeberg.org/pidu/git-timemachine.git",
+  "url": "https://codeberg.org/pidu/git-timemachine",
   "unstable": {
    "version": [
     20220324,
@@ -45312,11 +45451,11 @@
   "repo": "emacs-gnuplot/gnuplot",
   "unstable": {
    "version": [
-    20220102,
-    1637
+    20220717,
+    1224
    ],
-   "commit": "57be3c7addec31e226a5a27aa553e996f9c684e3",
-   "sha256": "04w11gsg91mvr2bpa70rip8rn6ir9wmgpj6078hlx4dhx0fj7c00"
+   "commit": "803033e59ba4d9357088716cf9fcd144d3799d2d",
+   "sha256": "0j334cafq41g3s2s6nfdrfwbhkv5l5dbhv84in0vykpk6cyjycdm"
   },
   "stable": {
    "version": [
@@ -45823,21 +45962,21 @@
     "cl-lib",
     "go-mode"
    ],
-   "commit": "fa2693278637f56759480d2bf203bb8aad107230",
-   "sha256": "1dy96rgss19pwj3pp39wrm5kk933xbqmk79y6a599mnkiixdyaaz"
+   "commit": "08aa90d52f0e7d2ad02f961b554e13329672d7cb",
+   "sha256": "1zdyhjg3crvcw093zw2nv3kzs583i26ba6pbs8jyhqnnysl7llfc"
   },
   "stable": {
    "version": [
     1,
-    5,
+    6,
     0
    ],
    "deps": [
     "cl-lib",
     "go-mode"
    ],
-   "commit": "35f6826e435c3004dabf134d0f2ae2f31ea7b6a2",
-   "sha256": "1nd2h50yb0493wvf1h7fzplq45rmqn2w7kxpgnlxzhkvq99v8vzf"
+   "commit": "3273fcece5d9ab7edd4f15b2d6bce61f4e5a0666",
+   "sha256": "00qzn136d8cl3szbi44xf3iiv75r6n1m7wwgldmzn4i5mpz8dbq7"
   }
  },
  {
@@ -45916,20 +46055,20 @@
   "repo": "dominikh/go-mode.el",
   "unstable": {
    "version": [
-    20220114,
-    2239
+    20220727,
+    115
    ],
-   "commit": "fa2693278637f56759480d2bf203bb8aad107230",
-   "sha256": "1dy96rgss19pwj3pp39wrm5kk933xbqmk79y6a599mnkiixdyaaz"
+   "commit": "08aa90d52f0e7d2ad02f961b554e13329672d7cb",
+   "sha256": "1zdyhjg3crvcw093zw2nv3kzs583i26ba6pbs8jyhqnnysl7llfc"
   },
   "stable": {
    "version": [
     1,
-    5,
+    6,
     0
    ],
-   "commit": "35f6826e435c3004dabf134d0f2ae2f31ea7b6a2",
-   "sha256": "1nd2h50yb0493wvf1h7fzplq45rmqn2w7kxpgnlxzhkvq99v8vzf"
+   "commit": "3273fcece5d9ab7edd4f15b2d6bce61f4e5a0666",
+   "sha256": "00qzn136d8cl3szbi44xf3iiv75r6n1m7wwgldmzn4i5mpz8dbq7"
   }
  },
  {
@@ -46040,20 +46179,20 @@
    "deps": [
     "go-mode"
    ],
-   "commit": "fa2693278637f56759480d2bf203bb8aad107230",
-   "sha256": "1dy96rgss19pwj3pp39wrm5kk933xbqmk79y6a599mnkiixdyaaz"
+   "commit": "08aa90d52f0e7d2ad02f961b554e13329672d7cb",
+   "sha256": "1zdyhjg3crvcw093zw2nv3kzs583i26ba6pbs8jyhqnnysl7llfc"
   },
   "stable": {
    "version": [
     1,
-    5,
+    6,
     0
    ],
    "deps": [
     "go-mode"
    ],
-   "commit": "35f6826e435c3004dabf134d0f2ae2f31ea7b6a2",
-   "sha256": "1nd2h50yb0493wvf1h7fzplq45rmqn2w7kxpgnlxzhkvq99v8vzf"
+   "commit": "3273fcece5d9ab7edd4f15b2d6bce61f4e5a0666",
+   "sha256": "00qzn136d8cl3szbi44xf3iiv75r6n1m7wwgldmzn4i5mpz8dbq7"
   }
  },
  {
@@ -46314,24 +46453,6 @@
    "sha256": "0kniznqdbaim9llf76zi0cbwpa21xcf07w970hrspffjpzkcadnv"
   }
  },
- {
-  "ename": "goldendict",
-  "commit": "e86bb7d511a5228c1e87d900993a2747b418bf03",
-  "sha256": "1hmycq4sv2pkjgqpryv7wd9zy5v4igbfz7d8ap4ah6g2v1r7jdxr",
-  "fetcher": "git",
-  "url": "https://repo.or.cz/goldendict.el.git",
-  "unstable": {
-   "version": [
-    20220210,
-    1401
-   ],
-   "deps": [
-    "cl-lib"
-   ],
-   "commit": "f3fbe658a8d31dc1bd0ca69e4d2ebaab59e92791",
-   "sha256": "0x38j3wpyaxggihkw3g1qcf0phfrcic555xyqy3vskhvvf5xgc5v"
-  }
- },
  {
   "ename": "golint",
   "commit": "34f22d829257456abbc020c006b92da9c7a7860e",
@@ -46430,8 +46551,8 @@
     20220210,
     1659
    ],
-   "commit": "e8808406eab41dab5dbfbaec0aee620d6c618365",
-   "sha256": "1136gsyzr59rxfp6qkq8agjbxb612bcda07fl7iv1kigbz1c0ggh"
+   "commit": "099770e27c0727d3e9489f4c4c5226f5e41affab",
+   "sha256": "089j2qg88f8ms3mv1mvbz3fc53vdlvavdjh99vvpp8afgn5vrlrz"
   }
  },
  {
@@ -46594,16 +46715,16 @@
   "repo": "nlamirault/gotest.el",
   "unstable": {
    "version": [
-    20220209,
-    1739
+    20220728,
+    750
    ],
    "deps": [
     "f",
     "go-mode",
     "s"
    ],
-   "commit": "78be56c0f210224b1e3a7d58239e2a32f8f84bf4",
-   "sha256": "0xkvw0wy4p8viib2s7anh322lvwm8p30g4hsjr9x0j8sqiq838ds"
+   "commit": "2ec82dcc70d5f6aa22f66b44f8b537be33bd7903",
+   "sha256": "0jm4i5axw19451z8m79iv1zqlhqpr8mn4r9mcli5j9hrvb7wczrd"
   },
   "stable": {
    "version": [
@@ -46727,8 +46848,8 @@
     20190525,
     1855
    ],
-   "commit": "7ea191df18ff4774cf1dc568e1726143dd54ea02",
-   "sha256": "1x8sr1xrarb7s7hxp4wg96ng7hb3li3ahixybkzcisz4ga9iwj8x"
+   "commit": "6218441a0e644c23e247594aece004e80775d307",
+   "sha256": "1rhf5llw9k6r05wrr870c2m1d6jalz7xz1rsgl1fp01pb4jwq82i"
   }
  },
  {
@@ -46772,8 +46893,8 @@
     "magit-popup",
     "s"
    ],
-   "commit": "87e10dea77313b470dd8cef2a7249db3c9794fbf",
-   "sha256": "0an2bp3vm6xna884dv8b873yjs8jzxgaxn99cz9gppwhmyvhrvai"
+   "commit": "f036314826293cb5df72f124a20b175d17e6daa4",
+   "sha256": "0g1s1rhndb35d9g3p2kbgj6pw022xqijhl61x8k4csgy0fyj1g9b"
   },
   "stable": {
    "version": [
@@ -47394,6 +47515,21 @@
    "sha256": "06rrbwb5ms2m3mhsg1l4hqnn7x379019kkdfm8gys5kxv4mfp22l"
   }
  },
+ {
+  "ename": "grey-paper-theme",
+  "commit": "e8849f6bab76eaeca1aa794b189db622f343fd4f",
+  "sha256": "0vzqwmprmkw80s88ri2gpzvbfjysv7dviyf81rwd4sq4vs03sk98",
+  "fetcher": "github",
+  "repo": "gugod/grey-paper-theme",
+  "unstable": {
+   "version": [
+    20220711,
+    2241
+   ],
+   "commit": "10e243316000e85a10b49729745ccd4262d21cda",
+   "sha256": "14hyq5hh4z6lmrh94hc07pdxarw4wy510p55vb7czfmh98z6nl5f"
+  }
+ },
  {
   "ename": "greymatters-theme",
   "commit": "d13621f3033b180d06852d90bd3ebe03276031f5",
@@ -47610,26 +47746,26 @@
   "repo": "greduan/emacs-theme-gruvbox",
   "unstable": {
    "version": [
-    20220625,
-    1642
+    20220808,
+    302
    ],
    "deps": [
     "autothemer"
    ],
-   "commit": "e88ee445b791b77078ab0be8aa972bfab3078ed0",
-   "sha256": "0amj785fd2j3xnqb26p363w2hhhn50kw44kfga7wyyljifv3lnjr"
+   "commit": "9c31dda03e386dbbf7ad206f401528261942fbb3",
+   "sha256": "108xr16kzfqsvwp07xwas93j6pmpwgsshdlj26l8qkfvqz1fvwj5"
   },
   "stable": {
    "version": [
     1,
-    28,
+    29,
     0
    ],
    "deps": [
     "autothemer"
    ],
-   "commit": "69a6ddf6c7e8c84174b94900ba71ddd08ec0237f",
-   "sha256": "00qq92gp1g55pzm97rh7k0dgxy44pxziridl8kqm4rbpi31r7k9p"
+   "commit": "5cc7e7354a778d5e9df5ee6850e2fdd8e02851d1",
+   "sha256": "0ydwr2l3jhqbs3gk5qajirl54vfb8i65qrlzrs04jnsj1pkzq5xa"
   }
  },
  {
@@ -48263,6 +48399,24 @@
    "sha256": "1njrpb1s2v9skyfbgb28clrxyvyp8i4b8kwa68ynvq3vjb4fnws6"
   }
  },
+ {
+  "ename": "hammy",
+  "commit": "a7bc17821460099de343145539629e97150978f7",
+  "sha256": "17yxydb4fa4fz9lyyj2zmr4r0wdp1slpbwr6h3ddskwhyqy65i5h",
+  "fetcher": "github",
+  "repo": "alphapapa/hammy.el",
+  "unstable": {
+   "version": [
+    20220808,
+    1841
+   ],
+   "deps": [
+    "ts"
+   ],
+   "commit": "0151ac98064f1b7d2dc542598cc0f6711c065800",
+   "sha256": "1mimgkfywpr9mqahj4r52sj3dp7p8xnb8wir514c3xc2frbgwkff"
+  }
+ },
  {
   "ename": "handle",
   "commit": "b95fa8694bd49595da9fb56454e6539e76feff97",
@@ -48836,28 +48990,28 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20220715,
-    1758
+    20220807,
+    734
    ],
    "deps": [
     "helm-core",
     "popup"
    ],
-   "commit": "c451a06123fc90f949b7f734944b80c44033db4f",
-   "sha256": "1cr78z6m99zyfps5zjfhcrkzk7mggrxwc78wdf7kmpb8yj4hg16k"
+   "commit": "1d066466feb786f3477f1e6b3278d6af54666177",
+   "sha256": "0rgwvav867k7y7nx850nzxq14y10bjf1344m8lk8qs9f4kzy2mnh"
   },
   "stable": {
    "version": [
     3,
     8,
-    6
+    7
    ],
    "deps": [
     "helm-core",
     "popup"
    ],
-   "commit": "99c0362c2bb879df44f224d0add69a7434447d48",
-   "sha256": "02z5jxjkqspj6f6j2a87l9bzl2b4mh1560bzl8ia72w2vxg15m8z"
+   "commit": "4ede199d5d1b7050486a0fdeecbbbf49fef31118",
+   "sha256": "1a8zkp00ahb84ww5072naxwllzbjhi7ccarkk2d7xsykn5lig54c"
   }
  },
  {
@@ -49203,26 +49357,26 @@
   "repo": "dragonwasrobot/helm-bitbucket",
   "unstable": {
    "version": [
-    20190422,
-    1102
+    20220722,
+    1538
    ],
    "deps": [
     "helm-core"
    ],
-   "commit": "c722016622ad019202419cca60c3be3c53e56130",
-   "sha256": "08i8d6b41n4sq3jb4gvxkiml73am82jzqkqvvdm9mdhibb8x08mx"
+   "commit": "9d07a274584ad364a2620c6389f86d90502f2640",
+   "sha256": "1xlzxdslbmhgiv1hd65jihnhfhq00442jh9a43f9cdb7hz42fm92"
   },
   "stable": {
    "version": [
     0,
     1,
-    3
+    4
    ],
    "deps": [
     "helm-core"
    ],
-   "commit": "632495036c4a6ac30e408fc74ee9f209fd5ac429",
-   "sha256": "0rbgk982jlbqh1rhns3zmndfr3lpw7m2j9z7qylghkll4k8fcjpl"
+   "commit": "9d07a274584ad364a2620c6389f86d90502f2640",
+   "sha256": "1xlzxdslbmhgiv1hd65jihnhfhq00442jh9a43f9cdb7hz42fm92"
   }
  },
  {
@@ -49305,8 +49459,8 @@
     "bufler",
     "helm"
    ],
-   "commit": "23132ffed65d78c0bf5ab2c4c6385d009db496ec",
-   "sha256": "15zam24zz4pb4zq20wzp3j31cg87fdwxn4bzn9mrm4q466rbldl7"
+   "commit": "5e8f02c3a454d6d43c18851023d6ac6ae470c31f",
+   "sha256": "1m7x5zksjfyh254mvsl9va5jqr76niyf54djjiacnrlpqnn3bf2s"
   },
   "stable": {
    "version": [
@@ -49742,26 +49896,26 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20220708,
-    343
+    20220809,
+    1446
    ],
    "deps": [
     "async"
    ],
-   "commit": "c451a06123fc90f949b7f734944b80c44033db4f",
-   "sha256": "1cr78z6m99zyfps5zjfhcrkzk7mggrxwc78wdf7kmpb8yj4hg16k"
+   "commit": "1d066466feb786f3477f1e6b3278d6af54666177",
+   "sha256": "0rgwvav867k7y7nx850nzxq14y10bjf1344m8lk8qs9f4kzy2mnh"
   },
   "stable": {
    "version": [
     3,
     8,
-    6
+    7
    ],
    "deps": [
     "async"
    ],
-   "commit": "99c0362c2bb879df44f224d0add69a7434447d48",
-   "sha256": "02z5jxjkqspj6f6j2a87l9bzl2b4mh1560bzl8ia72w2vxg15m8z"
+   "commit": "4ede199d5d1b7050486a0fdeecbbbf49fef31118",
+   "sha256": "1a8zkp00ahb84ww5072naxwllzbjhi7ccarkk2d7xsykn5lig54c"
   }
  },
  {
@@ -49824,16 +49978,16 @@
   "repo": "danlamanna/helm-ctest",
   "unstable": {
    "version": [
-    20191031,
-    1435
+    20220721,
+    400
    ],
    "deps": [
     "dash",
     "helm-core",
     "s"
    ],
-   "commit": "2a29cfb4ec583da247fa2ae7bac88790b1223e40",
-   "sha256": "11am95crkf409w3ph17x55v0xx2gy4spb4qc6z5f7vbxgwyaa4a6"
+   "commit": "48edc9fa862219da34feb423c06c33d8f6d43722",
+   "sha256": "14n8inbpg4abxnda8x06m5myy2l5ddcmicyl44ycmfaqbk379mih"
   }
  },
  {
@@ -50300,14 +50454,14 @@
   "repo": "jcs-elpa/helm-file-preview",
   "unstable": {
    "version": [
-    20220716,
-    850
+    20220720,
+    531
    ],
    "deps": [
     "helm"
    ],
-   "commit": "b6108fa3f2508087bb2e38085806b7a9d4802884",
-   "sha256": "07vqdzg9j94rw4vlyr5g0pmqv8knx9nlpa578x1inxlldlyv19a3"
+   "commit": "c7584ce5e75c7f1b7b31c820fcd30bde4614c663",
+   "sha256": "0spzwm0g2fq3f8fnr23l2vndlbbwa77s1554fmx7ck14qj7l9jfa"
   },
   "stable": {
    "version": [
@@ -50499,11 +50653,11 @@
   "repo": "chee/helm-frame",
   "unstable": {
    "version": [
-    20180604,
-    1005
+    20220803,
+    1528
    ],
-   "commit": "485e2a534b0de5e8dbeb144a9a60ceca00215a4a",
-   "sha256": "1hxqyyh8jzk83ppi1p5r9b9gy7k2hanh3xzp129iw9yqpmvwmsnq"
+   "commit": "1b5e895e9199deeea049010e5fe4de7a338f41f3",
+   "sha256": "0c7qb16yad5qfv40d419mgf4307mif46733ws1cnwxnhvz4dfxqd"
   }
  },
  {
@@ -50571,8 +50725,8 @@
     "flx",
     "helm"
    ],
-   "commit": "8b80a2d371f754c597bdbd30373a38490a2f1499",
-   "sha256": "0q5lbjhddarm16zhwbxc924k11694rk80vxh80np3j2fyzj4xba9"
+   "commit": "6098cee7fb274a814e539db85b7a4924d56493e8",
+   "sha256": "05mr4rxa84bpgkbq6yxjg51rffbcfph7q9377mcy1n1fmfxxm1hk"
   },
   "stable": {
    "version": [
@@ -51372,14 +51526,14 @@
   "repo": "emacs-helm/helm-ls-git",
   "unstable": {
    "version": [
-    20220707,
-    1048
+    20220727,
+    505
    ],
    "deps": [
     "helm"
    ],
-   "commit": "bbe111adc204b7dcfa0657e5f56d5b90d2286afd",
-   "sha256": "1xq2j6ynxjr24gbhqa7224a195skajlkfklg50pvz7bfawml0db0"
+   "commit": "9d91c25c7d1776d137fd126f241d0272b6e5f90e",
+   "sha256": "0bxmhi1dr553v1grspig5b16ldwl74dzflf6xqi8kk7wdpk1ir3k"
   },
   "stable": {
    "version": [
@@ -51850,7 +52004,7 @@
     "org-ql",
     "s"
    ],
-   "commit": "98b6049eccc4f3b19700d27a86f22d4428013501",
+   "commit": "06f1e1be6ff5ef7e2c8c05dc1954bcedcbb6eb0b",
    "sha256": "0qn3ww9hp08xbmjicd451zcqm3za84wvizjwlzmxi6hqsaxmzpfm"
   },
   "stable": {
@@ -51935,14 +52089,14 @@
   "repo": "emacs-jp/helm-orgcard",
   "unstable": {
    "version": [
-    20151001,
-    1524
+    20220721,
+    756
    ],
    "deps": [
     "helm-core"
    ],
-   "commit": "9655ac340d1ccc5f3d1c0f7c49be8dd3556d4d0d",
-   "sha256": "1zyjxrrda7nxxjqczv2p3sfimxy2pq734kf51j6v2y0biclc4bk3"
+   "commit": "d58d35627bb1714bb2cb095f696706b6881233ed",
+   "sha256": "05ah4ha9zg1fzs60hs2zdfnxwy7cbrn35c8r6rrryy59dn40jzxc"
   },
   "stable": {
    "version": [
@@ -52211,16 +52365,16 @@
   "repo": "bbatsov/helm-projectile",
   "unstable": {
    "version": [
-    20201217,
-    908
+    20220807,
+    350
    ],
    "deps": [
     "cl-lib",
     "helm",
     "projectile"
    ],
-   "commit": "58123f14c392021714fc5d23b9f95c7f95ce07f1",
-   "sha256": "0w8267l136l9ci9b0rz0mshh8wcj7za9izvm64ks17lr8avm2his"
+   "commit": "6dcc543815984f7f40e99050b1ee3b68a088e160",
+   "sha256": "0xhf56p3svl9bs2gc2sj1i3k6y3wrcbrrh3jfr09pxziffj0300z"
   },
   "stable": {
    "version": [
@@ -53171,14 +53325,14 @@
   "repo": "akirak/helm-tail",
   "unstable": {
    "version": [
-    20181124,
-    439
+    20220726,
+    947
    ],
    "deps": [
     "helm"
    ],
-   "commit": "1f5a6355aa3bdb00b9b0bc93db29c17f0d6701e3",
-   "sha256": "1ad0khw26m22xpdv0iyg5gac92i8m455sznsfh16vxaa98gq0c4q"
+   "commit": "8dc44a87fa1a52199e43b73b55c8ef8fe8069e79",
+   "sha256": "1gn3z14md9b20pkjk8gzjajjqdgb3nmnf10ylanlfh7gx5xjig77"
   }
  },
  {
@@ -53219,14 +53373,14 @@
   "repo": "emacsorphanage/helm-themes",
   "unstable": {
    "version": [
-    20200323,
-    712
+    20220721,
+    330
    ],
    "deps": [
     "helm-core"
    ],
-   "commit": "7b39adc0e80e791390f34aab866a963df317c235",
-   "sha256": "0jllvylilc81gxkdhy4cl0bma8jrkjhj8c1m7vzjdxr3mplnl1sj"
+   "commit": "12e856c0346fa69d13d941f27bd3cddb3a3deed2",
+   "sha256": "19wqdf4v8cacfyg709xcmczwbaal32290cbv933wc6ridc5576i7"
   },
   "stable": {
    "version": [
@@ -53775,11 +53929,11 @@
   "repo": "omajid/hgignore-mode",
   "unstable": {
    "version": [
-    20210314,
-    431
+    20220804,
+    1326
    ],
-   "commit": "2c5aa4c238848f5b4f2955afcfb5f21ea513653b",
-   "sha256": "0jn9rzhrmmv4lf7rdapdjclk6623d1mir2lq3c46428skhzjlph7"
+   "commit": "c65810347f39904b985187c5e2aaf27b184f3cae",
+   "sha256": "1nwrkyb2przdw9fam7b6y8jwgd36ma5pggiqf54xy9m6fdn2s8ac"
   }
  },
  {
@@ -53831,8 +53985,8 @@
     20210208,
     652
    ],
-   "commit": "b56ae0d5cd5ce3ef24ed13be5103e231c91ef4e2",
-   "sha256": "0cl84mlgrjwjxgk2kx4930rarxyc6n07lvy54gmb907i4l6flw61"
+   "commit": "c554f94e6aed2c755ed9e4391f5a090d6289b1ee",
+   "sha256": "1r3hxs37ak617sig8hl55s9bn71krb84aly3hh6cp1pzrsm39wjb"
   },
   "stable": {
    "version": [
@@ -54275,11 +54429,11 @@
   "repo": "fgeller/highlight-thing.el",
   "unstable": {
    "version": [
-    20220626,
-    831
+    20220726,
+    2237
    ],
-   "commit": "f122a40ef717602937a8e083813395d423963202",
-   "sha256": "0p01g89b3hxl2mx96mh3masii3zsbh2yih0bkp6a8i8zks3m04is"
+   "commit": "cdf429c41c13c22d25fe43493cc5d85cc480dba6",
+   "sha256": "1p3q0s96f2pgmf327zzwx11sdy24im3dy9qv53bk2nb5zysvklzm"
   }
  },
  {
@@ -54538,11 +54692,11 @@
   "url": "https://codeberg.org/ideasman42/emacs-hl-block-mode.git",
   "unstable": {
    "version": [
-    20220710,
-    933
+    20220731,
+    2352
    ],
-   "commit": "d3ff25a72269fef466c240388850f076eaf30039",
-   "sha256": "1kkaiwiknakc1h6fprlvx1hqf1pgjqj3q84p6w1qfw85d6ygl7na"
+   "commit": "a9e8e8cfd83972a448bdbb0a9967989d0aa1d05a",
+   "sha256": "0bdn9d28g2nmbxq0jhjrcpxadl18q0z231ciyqw2cvcc60i4n4rq"
   }
  },
  {
@@ -54589,11 +54743,11 @@
   "url": "https://codeberg.org/ideasman42/emacs-hl-prog-extra.git",
   "unstable": {
    "version": [
-    20220710,
-    1157
+    20220731,
+    2353
    ],
-   "commit": "286a4916ad4dd764ead07fb17000ad64cbcf11bd",
-   "sha256": "077yjk1vh47jgfdd2x680maz5mfgmb35rpq98dv6ivdsr7m1p1p9"
+   "commit": "6d419cc36936f3bb3c9c63a6f77cc88a80b0db9c",
+   "sha256": "19k1g8g0z9sllqjq2arp2fdcpn9xs8d73d7nx7bn12s1kpa7viv6"
   }
  },
  {
@@ -54940,11 +55094,11 @@
   "repo": "axelf4/hotfuzz",
   "unstable": {
    "version": [
-    20220626,
-    1704
+    20220731,
+    934
    ],
-   "commit": "a19395aca9eff0e31c51efbbe4c6e16229f3b380",
-   "sha256": "1hm7nd4736lq118b7626clk4371pd94dg9gvwxyjrpgbrf9qc5mv"
+   "commit": "5ccab77f7bfb1d4246aa01639e151ec9509c64bb",
+   "sha256": "0s353mpajdzr76bjj8b1qvfyzmy0kv9lmhwlvbcf8xmd05gi6ifn"
   }
  },
  {
@@ -55541,11 +55695,11 @@
   "repo": "Riyyi/emacs-hybrid-reverse",
   "unstable": {
    "version": [
-    20210806,
-    1955
+    20220807,
+    2029
    ],
-   "commit": "cb784a69e60938efe14b48130558f1bb1af92d3c",
-   "sha256": "06wibm3xc5mbpq2ha3ssiwczq7c2660dqwkmpbnsqarx2s4v2km5"
+   "commit": "4b5da51c78b319e16ada6b431bddbacb61d5f2c5",
+   "sha256": "0l85ng40sqyhgj2qh4cf66gjavl3cwwmd5gcl26p6cqzfsiiyr4w"
   }
  },
  {
@@ -55674,10 +55828,10 @@
  },
  {
   "ename": "hyperspace",
-  "commit": "0696a12acba676015640de63fc6e011128bca71c",
-  "sha256": "0ya41c9bxvspj81n5209p9b4c9p1i6jcp710n9i9jawpahwpqlkw",
-  "fetcher": "github",
-  "repo": "ieure/hyperspace-el",
+  "commit": "35549e5b484e68235520211081bd3352c219bb05",
+  "sha256": "034jnslh02cz0laql9nd0jycvalrdy1k2xg0bf1c8sp978qcsdf0",
+  "fetcher": "git",
+  "url": "https://codeberg.org/emacs-weirdware/hyperspace",
   "unstable": {
    "version": [
     20210603,
@@ -55735,6 +55889,21 @@
    "sha256": "17k41rah17l9kf7bvlm83x71nzz4aizgn7254cl5sb59mdhcm8pm"
   }
  },
+ {
+  "ename": "i3bar",
+  "commit": "85a075fdb9d80d01a04361c5c337623acc2dd83c",
+  "sha256": "0idgci46hx0m7lj2s7lhg9wj9dlkj18mgpcf5dffk9ql70kzj00d",
+  "fetcher": "github",
+  "repo": "Stebalien/i3bar.el",
+  "unstable": {
+   "version": [
+    20220808,
+    1551
+   ],
+   "commit": "7c182fef33578ae32f945758123601396de227d0",
+   "sha256": "184jqz9kgfszq00f0p48xm2plzhv3kww22mya0rgmrcfai13dyfm"
+  }
+ },
  {
   "ename": "i3wm",
   "commit": "2e12638554a13ef49ab24da08fe20ed2a53dbd11",
@@ -56127,11 +56296,11 @@
   "url": "https://codeberg.org/ideasman42/emacs-idle-highlight-mode.git",
   "unstable": {
    "version": [
-    20220710,
-    709
+    20220731,
+    2354
    ],
-   "commit": "dd07a8f465adb76c05d4712d03e093e9fdb79485",
-   "sha256": "08h274za9wn4rcjz0w2r5a8v4mxx1g3lagajcgjlkg266g4nr6ph"
+   "commit": "b3eed5553fe8d7b28bd95b5093e4174d859695ca",
+   "sha256": "1wp6mcj7j7hdwhdg29d6csma2v02g1w5z5kv5aa9lwmb3w7pfdq6"
   }
  },
  {
@@ -57087,14 +57256,14 @@
   "repo": "jcs-elpa/impatient-showdown",
   "unstable": {
    "version": [
-    20220704,
-    652
+    20220730,
+    1259
    ],
    "deps": [
     "impatient-mode"
    ],
-   "commit": "8f3e7ef41ea8fc43a747716a2c84c2708d5d4a2a",
-   "sha256": "0lhd8msnz6pfvvx29j80db0q0y0gbb80hlmhkvlb7ry5dvbkch3j"
+   "commit": "501d8eb255022d832bb30178db154d0004eac18c",
+   "sha256": "0qqg84yyfxc7kb1fxn0kpnsjgi7kphh7cvq9avabl1yiy1s51gq8"
   },
   "stable": {
    "version": [
@@ -57440,26 +57609,26 @@
   "repo": "clojure-emacs/inf-clojure",
   "unstable": {
    "version": [
-    20220715,
-    905
+    20220807,
+    2113
    ],
    "deps": [
     "clojure-mode"
    ],
-   "commit": "67b0403aa183d521e36545266100f1f62a34e783",
-   "sha256": "0446ip809xzyb4n1dz3sm5d90y0lwgvd661h3cjybakpphykzcb4"
+   "commit": "59a9f0695f3d97a593f8d5ea04b51ea5dcb2718a",
+   "sha256": "18kj3ds5sl4dmfqrsbvkd9hpwfyn5qh5nyx1bf7sljbcfjgildw2"
   },
   "stable": {
    "version": [
     3,
     2,
-    0
+    1
    ],
    "deps": [
     "clojure-mode"
    ],
-   "commit": "67b0403aa183d521e36545266100f1f62a34e783",
-   "sha256": "0446ip809xzyb4n1dz3sm5d90y0lwgvd661h3cjybakpphykzcb4"
+   "commit": "151b20ba9d3ae39b88f91aecbab98bd5a5215f1a",
+   "sha256": "179k3w67v1sx8dg5fjg6pf2pg9qdg48slbihcax033bm494kydq5"
   }
  },
  {
@@ -57500,20 +57669,20 @@
   "repo": "J3RN/inf-elixir",
   "unstable": {
    "version": [
-    20211202,
-    210
+    20220721,
+    1939
    ],
-   "commit": "acb948ca41a862c8c9b3f61ad576dec2c30d0052",
-   "sha256": "1rlc2sf8r1vzs13fa2kab93m2xr883ckywx1h1an2b4si73y5ddc"
+   "commit": "5b45f5bd346446d87c629794b3c3e586c3eefd9c",
+   "sha256": "19h3wxwv4yws2hw03pqw4574dvmywy36zr3rby6bd71sx8ljdbkl"
   },
   "stable": {
    "version": [
     2,
-    1,
-    2
+    2,
+    0
    ],
-   "commit": "acb948ca41a862c8c9b3f61ad576dec2c30d0052",
-   "sha256": "1rlc2sf8r1vzs13fa2kab93m2xr883ckywx1h1an2b4si73y5ddc"
+   "commit": "5b45f5bd346446d87c629794b3c3e586c3eefd9c",
+   "sha256": "19h3wxwv4yws2hw03pqw4574dvmywy36zr3rby6bd71sx8ljdbkl"
   }
  },
  {
@@ -57539,11 +57708,11 @@
   "repo": "nonsequitur/inf-ruby",
   "unstable": {
    "version": [
-    20220710,
-    959
+    20220804,
+    18
    ],
-   "commit": "24bf59caf03db3f24e02ba738df5dab88e57836f",
-   "sha256": "05sqznzmj4fyvlg5l24fi7bangxn7yh513afhgyhybfhni6nwx60"
+   "commit": "7dfc779dc6038125c516c7c7746994a54b96e409",
+   "sha256": "0jfc3slm0yxd7l533x5x575h8f6hzmzkf0iya6g1sdhw6kibs66h"
   },
   "stable": {
    "version": [
@@ -57891,11 +58060,11 @@
   "url": "https://codeberg.org/ideasman42/emacs-theme-inkpot.git",
   "unstable": {
    "version": [
-    20220710,
-    1022
+    20220731,
+    435
    ],
-   "commit": "f4ff574b8a7446205db0eb6b33090ec84c3024da",
-   "sha256": "1rm21gchjwc39mxf8d3d1pdlbs2wh6lchwmjc3d61s462anl3lp8"
+   "commit": "a8a09d1c4f9044f89b480fcfec9cc9cd868190e5",
+   "sha256": "0dd6w7ffhhj2z3p1y2gy14byyvhcd7cfg4bvjzbjfd3xq1zb8g0g"
   }
  },
  {
@@ -60251,8 +60420,8 @@
   "repo": "Emiller88/emacs-jest",
   "unstable": {
    "version": [
-    20220703,
-    1950
+    20220807,
+    2243
    ],
    "deps": [
     "cl-lib",
@@ -60262,8 +60431,8 @@
     "projectile",
     "s"
    ],
-   "commit": "398fcd7920dc3e9865574f5228baeaba03d1d297",
-   "sha256": "0xxv6ghhm6w4r1dr5pcnz8qm7bkk022v11lg71k56v168v55b2p1"
+   "commit": "c8145635c54bd7df9711000e889753d267afcdc4",
+   "sha256": "1b6mrr2vjbgmicxfbibysqllgbp09clxszppk9j0284ja6w2avmj"
   }
  },
  {
@@ -60274,11 +60443,11 @@
   "repo": "rymndhng/jest-test-mode",
   "unstable": {
    "version": [
-    20220131,
-    304
+    20220722,
+    1947
    ],
-   "commit": "e08326a467ccb1ec9ddf99c1f5d53f55c50e52b4",
-   "sha256": "1rgi5qwrd9pfz6yqmfgmx2inlxqykq615aay5vi7wajdiss36i3f"
+   "commit": "3126c5c5c5632da639ea34867a7342d4410d78aa",
+   "sha256": "16cfikwzysng8wm1ihs5dhv59dx5rz85fx9d57dba87gcs0bsvdf"
   }
  },
  {
@@ -61050,26 +61219,26 @@
   "repo": "taku0/json-par",
   "unstable": {
    "version": [
-    20220122,
-    352
+    20220723,
+    829
    ],
    "deps": [
     "json-mode"
    ],
-   "commit": "962e5a2221136aa07f512834925c381cfeed2d92",
-   "sha256": "0pxcya18gbgzx772sh68803dbhxpss4smh6ar9vlc87mqwg5cqnk"
+   "commit": "2c13ad1bc3c2a62141d3312501d2c2012555972b",
+   "sha256": "1f0aj6dl5f0gjsgkh12rk79akbrrf6whn79jpgmjc0pa22k1v66p"
   },
   "stable": {
    "version": [
-    2,
-    1,
+    3,
+    0,
     0
    ],
    "deps": [
     "json-mode"
    ],
-   "commit": "2bc383c4f88a111202b4d00303f3345b32e4b8e9",
-   "sha256": "1k1jv0m6mj772dkjzsy86k528lqljqmffcpz9l2lzrm6q1bqnw43"
+   "commit": "2c13ad1bc3c2a62141d3312501d2c2012555972b",
+   "sha256": "1f0aj6dl5f0gjsgkh12rk79akbrrf6whn79jpgmjc0pa22k1v66p"
   }
  },
  {
@@ -61407,8 +61576,8 @@
   "repo": "gcv/julia-snail",
   "unstable": {
    "version": [
-    20220523,
-    435
+    20220722,
+    547
    ],
    "deps": [
     "dash",
@@ -61418,8 +61587,8 @@
     "spinner",
     "vterm"
    ],
-   "commit": "326da9a7d0463ed2727f66dcbd4cb58b517ffe25",
-   "sha256": "0irspd2j644g1fwai51wwawmq5ni0fpwzby3j4yka2w0pwvqvg6w"
+   "commit": "d275f8a070431d2ce669a2844a28e5a65ee0c430",
+   "sha256": "0bzqgwhc2ks3gblbs78hgbyvxqc5qwvq426l3appx1srh52chizz"
   },
   "stable": {
    "version": [
@@ -61446,14 +61615,14 @@
   "repo": "shg/julia-vterm.el",
   "unstable": {
    "version": [
-    20220713,
-    216
+    20220720,
+    1410
    ],
    "deps": [
     "vterm"
    ],
-   "commit": "fef0df66e1de1733c4df706d76a4fc29788fe251",
-   "sha256": "1fk67c3cwv0iz0vkn9jaclvhzdsk3j5w13n51sigxgflhdpbr77h"
+   "commit": "698ca35da04d99f25c8f075e8342015434f6a662",
+   "sha256": "0n6nif6vci5dxq1s9vv2awf953pa2g5snpzg61jxbqsv533rn01y"
   },
   "stable": {
    "version": [
@@ -61887,10 +62056,10 @@
  },
  {
   "ename": "kaleidoscope",
-  "commit": "148d47626879be1608f35827ef82a28274ff4de3",
-  "sha256": "0nfz207rzpnni7jyzvdvz5lr0zcpzy278a86821cmw8d5l81a3yp",
-  "fetcher": "github",
-  "repo": "algernon/kaleidoscope.el",
+  "commit": "9412301a470716c84fd1f6886ae226f57ba905a3",
+  "sha256": "00sc2yldir0q2r3jv095dlm757b1vw9ys3aw722sv400x5bvq430",
+  "fetcher": "git",
+  "url": "https://git.madhouse-project.org/algernon/kaleidoscope.el",
   "unstable": {
    "version": [
     20170808,
@@ -62045,14 +62214,14 @@
   "repo": "kuanyui/kaomoji.el",
   "unstable": {
    "version": [
-    20171227,
-    440
+    20220721,
+    441
    ],
    "deps": [
     "helm-core"
    ],
-   "commit": "90a1490743b2a30762f5454c9d9309018eff83dd",
-   "sha256": "1jc796nyrck3k50x6jb1wsaawk396y4gk87gkwb8yd5qks7ci35q"
+   "commit": "fba0018a13eba70c2bffc6153dcfee99937fa3d6",
+   "sha256": "1zmi7q0vsyx5m50f34vr2fhij1id03dkj2l93hlqyz5037wij1ka"
   }
  },
  {
@@ -62846,8 +63015,8 @@
     20210318,
     2106
    ],
-   "commit": "a921b58baa9bb4b57025a68557a3630f9c018918",
-   "sha256": "1a6plr8w6c21lbmlg3jk0ig4xq9bbabf0ys54w4qyxyrqdxf9lhz"
+   "commit": "714f4935085d4ac0c220fdf7183fb35175f8bcad",
+   "sha256": "0kmsqg6z490sywvkqmiz13r6cikbzg20rnxhis7xv6swfncq7w6d"
   },
   "stable": {
    "version": [
@@ -63161,8 +63330,8 @@
   "repo": "abrochard/kubel",
   "unstable": {
    "version": [
-    20220509,
-    104
+    20220723,
+    1655
    ],
    "deps": [
     "dash",
@@ -63170,8 +63339,8 @@
     "transient",
     "yaml-mode"
    ],
-   "commit": "c45e19a215e8e7df80a61c10ca1fa26dcfd1de35",
-   "sha256": "03i6iyhiqhi2vxb8qvw99n6h6xg8jnxkazikw6sqnp0flnrgcf7q"
+   "commit": "161f8f60cfe7f59cacd38127f7fd21b08c516bc3",
+   "sha256": "18a2fwx3ylq5virxxyrizb00niyvd8hbk4h0hk87wp29blg9qvcs"
   },
   "stable": {
    "version": [
@@ -63203,8 +63372,8 @@
     "evil",
     "kubel"
    ],
-   "commit": "c45e19a215e8e7df80a61c10ca1fa26dcfd1de35",
-   "sha256": "03i6iyhiqhi2vxb8qvw99n6h6xg8jnxkazikw6sqnp0flnrgcf7q"
+   "commit": "161f8f60cfe7f59cacd38127f7fd21b08c516bc3",
+   "sha256": "18a2fwx3ylq5virxxyrizb00niyvd8hbk4h0hk87wp29blg9qvcs"
   },
   "stable": {
    "version": [
@@ -63337,26 +63506,26 @@
   "repo": "emacsfodder/kurecolor",
   "unstable": {
    "version": [
-    20220527,
-    829
+    20220808,
+    1456
    ],
    "deps": [
     "s"
    ],
-   "commit": "d17a77d9210b3e7b8141d03c04d1898bcab2b876",
-   "sha256": "0gnh0yzip0238ycprx03147xaclcbmiy4lkp6wqil2waavwrkwbf"
+   "commit": "e4f4ee32f54c0c71551dbe5e4419d2c2727130bf",
+   "sha256": "04rck57mri2r0w9i69fyhwql0ka9g8vcicqjz1k9pl7a5lb5f6vc"
   },
   "stable": {
    "version": [
     1,
-    2,
-    9
+    3,
+    2
    ],
    "deps": [
     "s"
    ],
-   "commit": "076de3e420210fc479675389acb3fed6ada9c8e0",
-   "sha256": "0a36bnnyg0ay60kpjwv6s5cl5m3cvygjgq7kfpj8wkjv1gf19q05"
+   "commit": "2016973e92651f25518e130405155bb8728339e3",
+   "sha256": "0n6lgh3y6qx8rym74ll1z26cc7hihdxb3qny4ymrcyycywh2kmnq"
   }
  },
  {
@@ -63517,25 +63686,25 @@
  },
  {
   "ename": "lacquer",
-  "commit": "c06360c9aeee408d144f756943a65cf465e41139",
-  "sha256": "1bi59x2l6xxayr4dqy2bpkfx4gd5sc9ban9dc2hykphvz560qmqn",
+  "commit": "48f62babdf14d79b3a5530d3df60d4395cfd7c4c",
+  "sha256": "1xk7qvwc3w7gsbhhhw6k4sr93xdmf9wmd2sz2kgcpp3sqyvm7azw",
   "fetcher": "github",
-  "repo": "dingansichKum0/lacquer",
+  "repo": "zakudriver/lacquer",
   "unstable": {
    "version": [
-    20220321,
-    720
+    20220809,
+    635
    ],
-   "commit": "0d7d09f7fe22fb0241e91228ce44568ed3e3e798",
-   "sha256": "1xfh4yi5r96vfy0zmr09lkvgzf7v82cs03y3jvflpz75acmbiryh"
+   "commit": "676919f5fc301451fcfb8553c3f8262a65c36192",
+   "sha256": "09irbdnw4crpp572hpv29hdcjp31l1a3rvhdz01v1i5hzbq59p9n"
   },
   "stable": {
    "version": [
     1,
     1
    ],
-   "commit": "6609581a58ae9c0124de785b056f4f5bbcec3b61",
-   "sha256": "12bav2dd0q6b47sxnqfv6ibrhzd6i74wwqz7zvm7lp9s4mpqscsa"
+   "commit": "71bf9e8464ae240db17204dd2b968260a9c4c305",
+   "sha256": "1y2vdypmr0bbmfm4xh6ss8r6rq41mpxgkrlrcfmxdlal1qzx93vy"
   }
  },
  {
@@ -63546,11 +63715,11 @@
   "repo": "HenryNewcomer/laguna-theme",
   "unstable": {
    "version": [
-    20220419,
-    1459
+    20220804,
+    227
    ],
-   "commit": "48d14ffad6f0ffb4bd60c341e618c47ddbb7a2d8",
-   "sha256": "0s2pm1ykkg4r39sigbpr5rjqv25dxpiz47jg3j38m2qpihgi03nw"
+   "commit": "680ab8c936cb1c249b5a6a07976bcc83ef217e25",
+   "sha256": "02ma47pmjavhfdswz3kp6s5icw93f1v9rkyirn0viz6pcxjn6ksd"
   }
  },
  {
@@ -63584,22 +63753,22 @@
     "highlight",
     "math-symbol-lists"
    ],
-   "commit": "2933ac40c75a53b773b421a7069741c5aa07c0a8",
-   "sha256": "07lcfi4c9jgk285g586zvmlkxhsyn9gwbk6si543qlnm760mlbfk"
+   "commit": "16644a4d9d0bcdd43c009c597dddb89f6a64a482",
+   "sha256": "0ji0gq9iww5bic9ggm6jwp59h485p1dwq27jamf25biqdqll0icl"
   },
   "stable": {
    "version": [
     2,
     2,
-    0
+    1
    ],
    "deps": [
     "eglot",
     "highlight",
     "math-symbol-lists"
    ],
-   "commit": "0476fbec66e99750abe9d60c3aa9cb9a52189bea",
-   "sha256": "0bpyzm71b1fh48yp73m4vh99c7q4sd69lynkww6c8yrjdqlwbb27"
+   "commit": "33348d8325916da440a4e96490fd20b0f6d313c5",
+   "sha256": "0aqqrmg5hj0323412l3qb566j1bcgff39ll7bzy4ghlrz14n6rm7"
   }
  },
  {
@@ -65012,8 +65181,8 @@
     20220209,
     755
    ],
-   "commit": "ff6f66193048893cafcde6985c0ac0c78f76a875",
-   "sha256": "04cl27697wp38h92p2qv3fq4aagai3vr5lq71xzsh363fmy7ls3p"
+   "commit": "5c772aac623b4216d06de5c73683402fd43f34ed",
+   "sha256": "1ly7p0503ydx364r2pnvwjwn4r86crmr8xmvlmifnwks79pb45hh"
   },
   "stable": {
    "version": [
@@ -65033,8 +65202,8 @@
   "repo": "emacs-vs/line-reminder",
   "unstable": {
    "version": [
-    20220704,
-    630
+    20220721,
+    451
    ],
    "deps": [
     "fringe-helper",
@@ -65042,8 +65211,8 @@
     "indicators",
     "ov"
    ],
-   "commit": "e0fa3c93ff7e422507812b6ac414766fe4d9b1e7",
-   "sha256": "09jv8zgskljn7bwmr6crm55g6kinfjlndjpzqqhz40z07n4kkpgh"
+   "commit": "1b2dfa899409f4af2896fce6b9acbe98072abd59",
+   "sha256": "1xxmvdgqfj3lv33vn4pw3rdrxjmqypf09hh5w1jr69xbyl2ahzzp"
   },
   "stable": {
    "version": [
@@ -65419,8 +65588,8 @@
   "repo": "abo-abo/lispy",
   "unstable": {
    "version": [
-    20220209,
-    1138
+    20220804,
+    1946
    ],
    "deps": [
     "ace-window",
@@ -65429,8 +65598,8 @@
     "swiper",
     "zoutline"
    ],
-   "commit": "df1b7e614fb0f73646755343e8892ddda310f427",
-   "sha256": "02pmnn9cqslahnvllqzawp2j5icmb3wgkrk4qrfxjds68jg7pjj4"
+   "commit": "cdb7d32f2195ca2ed8df237aa6826bbd177b2813",
+   "sha256": "000f87v26fdy3ydqiisa53xhrnpf8phkjqxr60wyr8s7r6ng69y9"
   },
   "stable": {
    "version": [
@@ -65576,11 +65745,11 @@
   "repo": "publicimageltd/lister",
   "unstable": {
    "version": [
-    20220118,
-    1322
+    20220802,
+    2128
    ],
-   "commit": "51581b53ecf8e68d67a2d85dde539533aa7199ee",
-   "sha256": "051wd9gnbr702qf3qz7ni8cmc6sxbxmxvlzipf03gga0n2dhrlas"
+   "commit": "f3e9748b3417184c36e301a381ec20ef4a88e511",
+   "sha256": "04y51ifjdnkczsvmv70py15p41gc8mhg6f568k3xwdg1791qhwr5"
   },
   "stable": {
    "version": [
@@ -65897,8 +66066,8 @@
     20220518,
     204
    ],
-   "commit": "0f8ff5d19ccfcc4326a4b7aebea2f8981e058c69",
-   "sha256": "1vd7sxcaksvl08apq9frbwl1gqgnay6jl47rw4axnmdhwmhi1jh1"
+   "commit": "a700f04e9865cbb6da498681a09d7ea607b3883c",
+   "sha256": "0wmaxghjq6vmky0spfdgynmpkz748j5q9lx9nlqqylp60gw334nc"
   },
   "stable": {
    "version": [
@@ -66528,15 +66697,15 @@
   "repo": "okamsn/loopy",
   "unstable": {
    "version": [
-    20220510,
-    323
+    20220731,
+    202
    ],
    "deps": [
     "map",
     "seq"
    ],
-   "commit": "a2dbc79bd33a1d194c4804c1157caf27e67b5066",
-   "sha256": "0ccwf2sh52689ajpx7zf0kz8win7nclhm70sc08wk44ygazywjfx"
+   "commit": "10a9be5f0b143dee454bb64d2b5146e4509553d6",
+   "sha256": "0khsnpr1x834zm453ff8ri2i7kyhgxrn782nkzhc4blk6bjljr5p"
   },
   "stable": {
    "version": [
@@ -66567,8 +66736,8 @@
     "dash",
     "loopy"
    ],
-   "commit": "a2dbc79bd33a1d194c4804c1157caf27e67b5066",
-   "sha256": "0ccwf2sh52689ajpx7zf0kz8win7nclhm70sc08wk44ygazywjfx"
+   "commit": "10a9be5f0b143dee454bb64d2b5146e4509553d6",
+   "sha256": "0khsnpr1x834zm453ff8ri2i7kyhgxrn782nkzhc4blk6bjljr5p"
   },
   "stable": {
    "version": [
@@ -66667,8 +66836,8 @@
   "repo": "emacs-lsp/lsp-dart",
   "unstable": {
    "version": [
-    20220620,
-    1516
+    20220717,
+    1834
    ],
    "deps": [
     "dap-mode",
@@ -66678,8 +66847,8 @@
     "lsp-mode",
     "lsp-treemacs"
    ],
-   "commit": "7868b87ab27cf96878ded35c390e15bb5bb588e6",
-   "sha256": "1p93bg44lz1wh5xap592kjfjvg0m599418qn7ybmbx7j1l68m15v"
+   "commit": "a312fe8cd941b641216d4654da2e8be82b16d611",
+   "sha256": "1mmfi32000917vw098ymkbc54f8kr3sap74i6ii51paqg5nmlpbn"
   },
   "stable": {
    "version": [
@@ -66799,14 +66968,14 @@
   "repo": "emacs-lsp/lsp-haskell",
   "unstable": {
    "version": [
-    20220307,
-    2312
+    20220809,
+    2129
    ],
    "deps": [
     "lsp-mode"
    ],
-   "commit": "daa51072e1718ca075987901fccbbc2357bca1fc",
-   "sha256": "0d2myk2906j0ngivca1yf4vdi8bfk5pz706nx279bf0pil7irdy0"
+   "commit": "485c1148ce4d27030bb95b21c7289809294e7d31",
+   "sha256": "0ygyvam8h59bhx785rwf4hs30d95xk5kb48inr1gs4313qc2lil2"
   }
  },
  {
@@ -67023,14 +67192,14 @@
   "repo": "emacs-languagetool/lsp-ltex",
   "unstable": {
    "version": [
-    20220704,
-    636
+    20220806,
+    1456
    ],
    "deps": [
     "lsp-mode"
    ],
-   "commit": "1e99307a49f88e92afc4245f3ddaa130b355ab3e",
-   "sha256": "188c3acqk8n54lrpbxq7h9djxwmri75z3r9szd5knfbc8x8crhns"
+   "commit": "18b0e8608408f9e913d89075e78c2b4e3f69cf1c",
+   "sha256": "1a0vlcnw7dzaz3ypav7ws5nfs8p8rg7rfjm302fbf8sz167rb2xq"
   },
   "stable": {
    "version": [
@@ -67055,8 +67224,8 @@
   "repo": "emacs-lsp/lsp-metals",
   "unstable": {
    "version": [
-    20220712,
-    1400
+    20220715,
+    2128
    ],
    "deps": [
     "dap-mode",
@@ -67068,8 +67237,8 @@
     "scala-mode",
     "treemacs"
    ],
-   "commit": "39cda6e693e5caad27453d10759897822678d573",
-   "sha256": "1j2vsvzsnqv8kc1x7ni3jimibn032yxxcf2wxx3ii3z0w97qpb3s"
+   "commit": "097d6021a4ff0eae704cc3074e064c9509c5cafc",
+   "sha256": "0ari87b4fxb38rldvvasw4bqxmwndqq1yj18jr1rhb42w367qqdx"
   },
   "stable": {
    "version": [
@@ -67099,8 +67268,8 @@
   "repo": "emacs-lsp/lsp-mode",
   "unstable": {
    "version": [
-    20220716,
-    814
+    20220808,
+    1239
    ],
    "deps": [
     "dash",
@@ -67110,8 +67279,8 @@
     "markdown-mode",
     "spinner"
    ],
-   "commit": "e4cc46d754bd0cd55e67eed56381bd525ee67fa9",
-   "sha256": "06dvaw4bdw1815nfzhk2vdcfqhgnpha1jb0l100h908qbbjr232m"
+   "commit": "ece9bcdc01953c794533b734b24931485c0070fb",
+   "sha256": "11xn75rxlgm9xfwbfb9mdk8snh9rnlvyyncvlb54mc3y7xdqhy9q"
   },
   "stable": {
    "version": [
@@ -67341,15 +67510,15 @@
   "url": "https://codeberg.org/rgherdt/emacs-lsp-scheme",
   "unstable": {
    "version": [
-    20220716,
-    808
+    20220809,
+    2014
    ],
    "deps": [
     "f",
     "lsp-mode"
    ],
-   "commit": "16fd04af47fb2168707ed0c455acfcd9c52839f8",
-   "sha256": "1zd7injh2h02k0z76d7rq4cjaq3krj6jbnnwdna1ngx2vfri16mm"
+   "commit": "02e56f4c4981bc5497cdd516969206418858a357",
+   "sha256": "00r2fcyvz94nydhzw41k0y6np7sx0gbcg36riq5fpq8j5zd3ky95"
   },
   "stable": {
    "version": [
@@ -67387,16 +67556,16 @@
   "stable": {
    "version": [
     0,
-    0,
-    2
+    1,
+    0
    ],
    "deps": [
     "dash",
     "ht",
     "lsp-mode"
    ],
-   "commit": "d2c0ffe736d6cda4cc524f62ac8b5c5c98490c04",
-   "sha256": "1x6m5j119qa45rqydq9svsrf16s0lw8zivfppzfiikyi405g75yz"
+   "commit": "a429be2aea7797369a3c751ef54e3554733117be",
+   "sha256": "11rgfn9sdwxsncc4xrchiqn9dbqi3zirjvbz91kc5rvjv436077b"
   }
  },
  {
@@ -67492,16 +67661,16 @@
   "repo": "emacs-lsp/lsp-ui",
   "unstable": {
    "version": [
-    20220714,
-    1453
+    20220723,
+    1213
    ],
    "deps": [
     "dash",
     "lsp-mode",
     "markdown-mode"
    ],
-   "commit": "9a8983d95d823ae62e5f842a4bd433c860131398",
-   "sha256": "1pd5lvjlmd6zq64py21yi5zxhcza9g5q48ngfivv7fi7pf3vsv00"
+   "commit": "8d4fa5a14f5b5c6f57bc69f454eba6861ed2ba9f",
+   "sha256": "1z3gfv6ca1ssyyaggzpaljybzrilh77lzqrixm9napzfv3aa795w"
   },
   "stable": {
    "version": [
@@ -67526,11 +67695,11 @@
   "repo": "immerrr/lua-mode",
   "unstable": {
    "version": [
-    20210809,
-    1320
+    20220801,
+    503
    ],
-   "commit": "5a9bee8d5fc978dc64fcb677167417010321ba65",
-   "sha256": "1w67k5wlyz9cyxgxka4ffgzszam45dxy4164xalwr16cgyhpnx05"
+   "commit": "d17a00ca50aee197cd017d573b83367eb241cc44",
+   "sha256": "0jib46v4g5f6p5whj45fmhr5q0a9472gzp3ys6az13q9qp6y149d"
   },
   "stable": {
    "version": [
@@ -67725,16 +67894,16 @@
   "repo": "SqrtMinusOne/lyrics-fetcher.el",
   "unstable": {
    "version": [
-    20220207,
-    1326
+    20220717,
+    1716
    ],
    "deps": [
     "emms",
     "f",
     "request"
    ],
-   "commit": "06bd0293dfa759df48faefd73be60d43d1febd17",
-   "sha256": "10lifif5nbbn172l6dyifm00q3ak91bp143ng3p2j5518vah2cb2"
+   "commit": "a3be34b0153c2c056dc4b55bbc5fbdc2d9f87549",
+   "sha256": "1nyajjxidp2acsbpkbv4whcph6bmwjn31nii2y87xsj8cdv0wrx7"
   },
   "stable": {
    "version": [
@@ -67759,14 +67928,14 @@
   "repo": "phillord/m-buffer-el",
   "unstable": {
    "version": [
-    20170407,
-    2141
+    20220719,
+    1850
    ],
    "deps": [
     "seq"
    ],
-   "commit": "8681342aaffa187e5c54945ab91b812965a96d19",
-   "sha256": "040g7l0r4bxz4ynp4zxy80jsa6x2f48z8rylc41fqxiblasmh0af"
+   "commit": "ecdc61282155739acd6b03233d5733e1ad57da1b",
+   "sha256": "06aiz6k751apgjrr3g2jhpdncqaqnxz96yib6csf6qg06vx8777l"
   },
   "stable": {
    "version": [
@@ -67836,14 +68005,14 @@
   "repo": "amake/macports.el",
   "unstable": {
    "version": [
-    20220708,
-    1127
+    20220808,
+    41
    ],
    "deps": [
     "transient"
    ],
-   "commit": "b88a924e8e1036e6066a81273c38a8da36b5b4c8",
-   "sha256": "1vx1s9lpmpaxb3xscrkkjn75rn4dnijj42sdqs289j3hczsb1x29"
+   "commit": "4e5e80721df474d1a4fa8c8ad4123d6435b8b4ac",
+   "sha256": "1wb56g1xd0avby1hqxk7q71fbdnaxqhaq1gmc8zcxlr3adip4lna"
   }
  },
  {
@@ -68030,8 +68199,8 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20220706,
-    148
+    20220806,
+    702
    ],
    "deps": [
     "compat",
@@ -68041,8 +68210,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "acd26dd9f3708602d4c721395d790a4af7937eed",
-   "sha256": "05xfkk4dssqcf1kgxjlr74nya7nbkjmvqhqj6rmxbq89yb46nim5"
+   "commit": "8a0cc83eff98489d3685b8585afdcebbb47c1393",
+   "sha256": "0hf3zyxwhknnkgcms5phwf5qrbzjkj5c8kpmynzb9bwr6ba8yf6p"
   },
   "stable": {
    "version": [
@@ -68121,14 +68290,14 @@
   "url": "https://codeberg.org/ideasman42/emacs-magit-commit-mark.git",
   "unstable": {
    "version": [
-    20220708,
-    211
+    20220809,
+    625
    ],
    "deps": [
     "magit"
    ],
-   "commit": "c7008bf9fff5e94060a7483ca68d0627d52f4460",
-   "sha256": "14fd3xz56liah973cm9mmbwp3ml8zs14dpmfbypxs2mcx5nsjbk7"
+   "commit": "9367f7e4038792073f090b2c881cdbde1ab47f40",
+   "sha256": "16cn28730q52fwfhv1x9z7ky9qngf4jr761qdn8pxi6b8x92c6xf"
   }
  },
  {
@@ -68408,8 +68577,8 @@
     "libgit",
     "magit"
    ],
-   "commit": "acd26dd9f3708602d4c721395d790a4af7937eed",
-   "sha256": "05xfkk4dssqcf1kgxjlr74nya7nbkjmvqhqj6rmxbq89yb46nim5"
+   "commit": "8a0cc83eff98489d3685b8585afdcebbb47c1393",
+   "sha256": "0hf3zyxwhknnkgcms5phwf5qrbzjkj5c8kpmynzb9bwr6ba8yf6p"
   },
   "stable": {
    "version": [
@@ -68557,15 +68726,15 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20220615,
-    1159
+    20220803,
+    2341
    ],
    "deps": [
     "compat",
     "dash"
    ],
-   "commit": "acd26dd9f3708602d4c721395d790a4af7937eed",
-   "sha256": "05xfkk4dssqcf1kgxjlr74nya7nbkjmvqhqj6rmxbq89yb46nim5"
+   "commit": "8a0cc83eff98489d3685b8585afdcebbb47c1393",
+   "sha256": "0hf3zyxwhknnkgcms5phwf5qrbzjkj5c8kpmynzb9bwr6ba8yf6p"
   },
   "stable": {
    "version": [
@@ -69343,11 +69512,11 @@
   "repo": "minad/marginalia",
   "unstable": {
    "version": [
-    20220707,
-    914
+    20220721,
+    1833
    ],
-   "commit": "4fe73f5724d1e7e61b2e0abf4a530d8a2cdadcb8",
-   "sha256": "0ini275pkw5dy7y6jhrsddaq2z1lb744b8mdlyfssy0hs53abszg"
+   "commit": "69442c2d9472b665f698f67426cd255f6c0620a3",
+   "sha256": "088hl9swh8ns4249cb2vapchbynxmy06njb7y4mvj1da493wp6az"
   },
   "stable": {
    "version": [
@@ -69537,29 +69706,30 @@
   "repo": "jasonm23/markdown-soma",
   "unstable": {
    "version": [
-    20220716,
-    347
+    20220802,
+    956
    ],
    "deps": [
     "dash",
+    "f",
     "s"
    ],
-   "commit": "f78ffe4ef3e2f4ce8af818c719148b17acf51097",
-   "sha256": "1l0dahrd9dlimja1m0l9qxjynpmy27aic0xmn29jgca949c0qj8z"
+   "commit": "e604b9e4a65bbd2057befbfaebfa73d00bd9826a",
+   "sha256": "1rz96x42g5cigzhmpvimxh8c9hb576kyzgnnbkd0jbn8ag0aw4zw"
   },
   "stable": {
    "version": [
     0,
-    2,
-    0,
-    2
+    3,
+    1
    ],
    "deps": [
     "dash",
+    "f",
     "s"
    ],
-   "commit": "507ca274e901aca86cdf84b03218dac3df920812",
-   "sha256": "1skb7dkpn5s2kv114qysj7h7cwff7diqhfzc322wmj5lbwdicxv5"
+   "commit": "e604b9e4a65bbd2057befbfaebfa73d00bd9826a",
+   "sha256": "1rz96x42g5cigzhmpvimxh8c9hb576kyzgnnbkd0jbn8ag0aw4zw"
   }
  },
  {
@@ -69738,8 +69908,8 @@
    "deps": [
     "ht"
    ],
-   "commit": "490496d974d03906f784707ecc2e0ac36ed84b96",
-   "sha256": "13yf61sw5rmqb8dshk1v9j348jkdfqql55dqvs9srb3ypj8b02v9"
+   "commit": "bc00044d9073482f589aad959e34d563598f682a",
+   "sha256": "0v5ncg88bghn4rpqw6fnvxpd0276mwn2bh6fpch7s1ibpaj2bsp0"
   },
   "stable": {
    "version": [
@@ -69792,15 +69962,15 @@
   "url": "https://codeberg.org/martianh/mastodon.el",
   "unstable": {
    "version": [
-    20220627,
-    1644
+    20220808,
+    1410
    ],
    "deps": [
     "request",
     "seq"
    ],
-   "commit": "04d35c7e28b8f50b47f2b86d5c4765f4f091d2a4",
-   "sha256": "17d8srxaqwxar9gd768a82q56xlvkkjkx05pzbhj87zdh788vsic"
+   "commit": "3ff8f250c3a0e0ab0670cf7af72a2607950e4b5e",
+   "sha256": "1w3mk7y37jw8m69c1vsjx7z0d4qvzsys1022x070dfjxvis1s8r7"
   },
   "stable": {
    "version": [
@@ -70015,15 +70185,15 @@
   "stable": {
    "version": [
     0,
-    7,
-    6
+    8,
+    1
    ],
    "deps": [
     "s",
     "test-simple"
    ],
-   "commit": "8d643a1776523ef1a6e0bff0bb0a390772fcc77d",
-   "sha256": "1r04mbn33y515b9fwr2x9rcbkvriz753dc0rasb8ca59klp1p5cv"
+   "commit": "1334f44725bd80a265de858d652f3fde4ae401fa",
+   "sha256": "1h1lqrl3p9qgkicds8v44vdry19g53rya56hdj3cz5q8xj1nisn1"
   }
  },
  {
@@ -70391,16 +70561,16 @@
   "repo": "skangas/mentor",
   "unstable": {
    "version": [
-    20220113,
-    2136
+    20220729,
+    1756
    ],
    "deps": [
     "async",
     "seq",
     "xml-rpc"
    ],
-   "commit": "afab3a14a4bfb5117f8e25417fdf151611b3df0b",
-   "sha256": "0wcmgynshjk9xdiv4y86d5qb7ncxkswim2gp34hkhslhvfmhfh8f"
+   "commit": "a820c8492392d2e3480845af4f6573c942996de8",
+   "sha256": "1b3mskakbgb65pf576fxryc92h4ycc85ck371kzm2my9vj6pdh21"
   },
   "stable": {
    "version": [
@@ -70426,11 +70596,11 @@
   "repo": "meow-edit/meow",
   "unstable": {
    "version": [
-    20220715,
-    47
+    20220727,
+    2104
    ],
-   "commit": "6083e746f7c009b16d2178b7a4eddb309f50d738",
-   "sha256": "0yapr0aj6yvkfkijnl79nnhqxm5ibhb1z5dqh4kj1h31ng90gry1"
+   "commit": "7471762ec043fa85a91398b2b5b05859da544200",
+   "sha256": "1i7smdmryn8irhn2s7gkym3xkmimkvfkqm2cjal0jgb7z6rg3mkj"
   },
   "stable": {
    "version": [
@@ -70603,14 +70773,14 @@
   "repo": "abrochard/mermaid-mode",
   "unstable": {
    "version": [
-    20220715,
-    2021
+    20220716,
+    1705
    ],
    "deps": [
     "f"
    ],
-   "commit": "938f8ed7e6deea7c255414ab62d1478afa1ac07b",
-   "sha256": "1vydm5vfqnqr4m7fvd18pcqwy9jajcxs1d6rrhvg8ba1r06ka91r"
+   "commit": "a98a9e733b1da1e6a19e68c1db4367bf46283479",
+   "sha256": "1xhvjng4av3k9n96p3gi0v9i47ya23rz02pwzgp7xxvhflbas4ph"
   }
  },
  {
@@ -70906,8 +71076,8 @@
   "repo": "danielsz/meyvn-el",
   "unstable": {
    "version": [
-    20220521,
-    17
+    20220723,
+    1800
    ],
    "deps": [
     "cider",
@@ -70917,8 +71087,8 @@
     "projectile",
     "s"
    ],
-   "commit": "ae02f9e3b93730672f2f0a476a4e32bf1a024937",
-   "sha256": "0j0p3s4n0z873191w8z27p2fl77ybpb958v0wzjdi1alq0rl1bdf"
+   "commit": "20878c2c059d1302b169f6c0252641a176a3f327",
+   "sha256": "1lhds8k74rcqqd71j02y4n2ci3sh4xyc6d0475qj8sam3j6f329w"
   },
   "stable": {
    "version": [
@@ -70937,11 +71107,11 @@
   "repo": "purpleidea/mgmt",
   "unstable": {
    "version": [
-    20210131,
-    2152
+    20220806,
+    306
    ],
-   "commit": "00f6045b1292d23a0579208521a470d685bdc59f",
-   "sha256": "05w41l2n7y2xrckx95hxa3m96py42m2wnzw2h1278zzbwpn5w1fm"
+   "commit": "3cea4223657cdbb32fcb0afc54bb736388dfbd5e",
+   "sha256": "018spmlvb30x8qxvsr8avbngvcn0qcvzyh5520jwrm0q0yhnvb4x"
   },
   "stable": {
    "version": [
@@ -71111,11 +71281,11 @@
   "repo": "erikbackman/mindre-theme",
   "unstable": {
    "version": [
-    20220711,
-    2253
+    20220725,
+    1404
    ],
-   "commit": "06e7e2401a79425b9c02bb44cb995a8e79077d68",
-   "sha256": "0rw8m675n7fvk6gplcs72yf63h8ik4x1kpywlq4rwzw5izf58d16"
+   "commit": "b8a2942524c75aa94505ee05c82ecfb803f04f7f",
+   "sha256": "0svnmxmr1wip6f6aq6j8mg4w155znmkm8mmk70k4kl92dc9l2f6i"
   }
  },
  {
@@ -71777,11 +71947,11 @@
   "repo": "sigma/mocker.el",
   "unstable": {
    "version": [
-    20210115,
-    157
+    20220727,
+    1452
    ],
-   "commit": "5b01b3cc51388faf1ba823683c3600790099c84c",
-   "sha256": "0nmi6bsbbgcxihjb865bmm2zrirnzi1lq02d6cl1df57k47md4ny"
+   "commit": "e455599f48bad7d73fd445e70a3acf4b44c2f5c1",
+   "sha256": "1mdw08rgdfdxwai38ff3c5r884vhw15shrc67x5yh02jfqzbkkfq"
   },
   "stable": {
    "version": [
@@ -71801,11 +71971,11 @@
   "repo": "mrkkrp/modalka",
   "unstable": {
    "version": [
-    20210318,
-    1748
+    20220802,
+    1450
    ],
-   "commit": "3d7f652d06c8e39cfe252ece804868a20730df07",
-   "sha256": "1ysfr02mc11sfcxngcki74zbyj4sa9mlk4v0liqk2bv1wx2cpdb5"
+   "commit": "414b3e89937495b36fd8897adc6443eca98df78c",
+   "sha256": "0x859mslpfqxg38728jf603mgpl4nw9bvx5fdgbjcp9isla7bim0"
   },
   "stable": {
    "version": [
@@ -71905,11 +72075,11 @@
   "url": "https://codeberg.org/ideasman42/emacs-mode-line-idle.git",
   "unstable": {
    "version": [
-    20220710,
-    702
+    20220731,
+    2355
    ],
-   "commit": "4c309f0890bc888f95c8be31bae6fe5a5d4164a9",
-   "sha256": "1y94dm0nphdsfrsg236zbkxz2gmy788a0926m2imip7b06a09hwk"
+   "commit": "11877416ef391dffa38eb1433ce2f337405c7ddc",
+   "sha256": "13vaxj7hy7zp7zy2g5vfgd4mrkhw6r3bi4hfn1h1h2ijf9hln3am"
   }
  },
  {
@@ -72025,20 +72195,20 @@
   "url": "https://git.sr.ht/~protesilaos/modus-themes",
   "unstable": {
    "version": [
-    20220714,
-    1115
+    20220809,
+    1644
    ],
-   "commit": "abe2047067fe4be527a1dc0ddca27035e19980ca",
-   "sha256": "1lyvjrc49s0fnkkavysj0dxgw2178hi95n6776s3a3mxianiygzl"
+   "commit": "2b0c31b94ddb82307181dcf0078cee2f3c187aec",
+   "sha256": "14lm9vn2w3nm5iszi2ghsdzw6krf3lp28l91hn2xhijv8364v3pd"
   },
   "stable": {
    "version": [
     2,
-    4,
-    1
+    5,
+    0
    ],
-   "commit": "467aab71377a6e1476dcab7ab5f2c55d1ffc28fe",
-   "sha256": "0b4y8dzyc9qwwaf2ngqiwyfcnhwlr49kxhc96laqk20lvjlfsrnx"
+   "commit": "64f9378a5114399f3a47c9d23136af677c25e513",
+   "sha256": "0ng85240zabw87ac53xnrlrafp10ns5wn6dgv9d1jxvnq40p7zqz"
   }
  },
  {
@@ -72399,11 +72569,11 @@
   "repo": "takaxp/moom",
   "unstable": {
    "version": [
-    20210324,
-    825
+    20220724,
+    808
    ],
-   "commit": "f94cf84138a81212ffe856599834f7824a1b6e95",
-   "sha256": "0rdvcv8hwrxxbb9s8sfx5331a08kdk28x8chnnq3pj58pxqvagy3"
+   "commit": "808952a934d0459829422b3417ca23926c1ceabf",
+   "sha256": "0llkf7f7cq4ydql8ynqvslmnmbkxx7bdpawxm10cv44n1qyv8s7h"
   },
   "stable": {
    "version": [
@@ -72681,8 +72851,8 @@
     20210306,
     1053
    ],
-   "commit": "9da52ff96e9ecc33b38612f17a6e9abb60c81bf0",
-   "sha256": "04i0wg8y4qchq2mskbcrmqf80svssxbbnkximjsm8ihxkq4w0s13"
+   "commit": "d1f5657f9b43fdf06852424cfb4f1a6fe2bc5171",
+   "sha256": "0hwdas1njbf8iy5shhr4ijblq2ksznby83mz8q793qrbfxi1d2dy"
   },
   "stable": {
    "version": [
@@ -72900,16 +73070,11 @@
   "repo": "kljohann/mpv.el",
   "unstable": {
    "version": [
-    20211228,
-    2043
-   ],
-   "deps": [
-    "cl-lib",
-    "json",
-    "org"
+    20220801,
+    1917
    ],
-   "commit": "4fd8baa508dbc1a6b42b4e40292c0dbb0f19c9b9",
-   "sha256": "03zziy1lcvpf1wq15bsxwy0dhdb2z7rrdcj6srgrmgykz2wf33q7"
+   "commit": "2e0234bc21a3dcdf12d94d3285475e7f6769d3e8",
+   "sha256": "0mvzg2wqpycny2dmiyp8jm0fflvll7ay6scvsb9rxgfwimr2vbw5"
   },
   "stable": {
    "version": [
@@ -73810,17 +73975,25 @@
  },
  {
   "ename": "my-repo-pins",
-  "commit": "597e8b0041643c9945f387e5ad76183434c8e647",
-  "sha256": "0kq03s7aidhi27nv57wqwiv39v8ywamc89ldxdyqj11i1i179vbn",
+  "commit": "71668cffda630ca39d6f606ee61fc1dc47d70978",
+  "sha256": "10kapw38sq850599axqpmkvr4cn6pmqy2r1cw07ks6f423bxrlh9",
   "fetcher": "github",
-  "repo": "ninjatrappeur/my-repo-pins",
+  "repo": "NinjaTrappeur/my-repo-pins",
   "unstable": {
    "version": [
-    20220711,
-    1300
+    20220726,
+    813
    ],
-   "commit": "6ba60541656d6f0088fddab6753ddbde7a5f911c",
-   "sha256": "1hfsm4hs200mlp1mfxwcwv0xrs99h7yh62yh0g3471b2wvp1g7ax"
+   "commit": "f460f17c524db2c815966a0b1ffe86ac450d4908",
+   "sha256": "1ma1fgnka7v03jf0vn0fxn137k0gj4i9c58a34d7gqf6i2j7wajn"
+  },
+  "stable": {
+   "version": [
+    0,
+    2
+   ],
+   "commit": "3a85c415b2fd6c9146de9de6cc99fe5de629cd07",
+   "sha256": "1ndn17jqlcgp7k7qwli67i23hvbcvgp0jyj967hfisbd553x9964"
   }
  },
  {
@@ -73849,8 +74022,8 @@
     20220715,
     615
    ],
-   "commit": "6c35dd44369930b039a37f6174617bb6ab93be27",
-   "sha256": "04kljxzzja1hb2lr45vik8x7v3l32xmbyl5vq85s0p74qmm5pcxi"
+   "commit": "de4c0e694ed3e8fcebb1854b5d3fc3f0d98b0767",
+   "sha256": "043liypx7s8jpk8jgxfprvpgs2wcia4n84dnr2rp25aagr09h58q"
   },
   "stable": {
    "version": [
@@ -74019,11 +74192,11 @@
   "repo": "kenranunderscore/emacs-naga-theme",
   "unstable": {
    "version": [
-    20220715,
-    1017
+    20220724,
+    2023
    ],
-   "commit": "44204a9d0dabe1553c28310f6d2d78f144c08990",
-   "sha256": "0ba20v82m5sy4ya7aiwldvnsnlkfw71grgfrw4cn5xwz6qihl809"
+   "commit": "c5ef0baf1d2e95bc613e99700c38a1227cabe187",
+   "sha256": "133d871a1rrapnkjv5nhll1gc14ih3n045v5brmmr642w97ri9dh"
   }
  },
  {
@@ -74403,11 +74576,11 @@
   "repo": "rolandwalker/nav-flash",
   "unstable": {
    "version": [
-    20210906,
-    1942
+    20220726,
+    1117
    ],
-   "commit": "2e31f32085757e1dfdd8ec78e9940fd1c88750de",
-   "sha256": "0wzk6nqky5zjpds9mmi1dcwn00d3044l7a0giawqycsa4zcybdlk"
+   "commit": "5d4b48567862f6be0ca973d6b1dca90e4815cb9b",
+   "sha256": "0l6zamrh3n3416pgr2jhqabldl180zg0n4651g42jn8xcbwg4w6c"
   },
   "stable": {
    "version": [
@@ -74605,17 +74778,17 @@
     20220514,
     2039
    ],
-   "commit": "b290da108cbaa9b9ef4e92d742f14d74c08e6baf",
-   "sha256": "0i4nm0y49bs20jggqb7gp622jyn652j2llnr1j2jbcbq5ghvavrc"
+   "commit": "77f33fc765decce01d5ad7905e908ccbf2233307",
+   "sha256": "1cz04p6lh4wrr8b8f09qfp98mghvzw9bbabd73xqhiyzx969948c"
   },
   "stable": {
    "version": [
     0,
-    0,
-    33
+    1,
+    43
    ],
-   "commit": "b290da108cbaa9b9ef4e92d742f14d74c08e6baf",
-   "sha256": "0i4nm0y49bs20jggqb7gp622jyn652j2llnr1j2jbcbq5ghvavrc"
+   "commit": "fb9b9a0a432089b5c93868b45e898646ce74504e",
+   "sha256": "0j5y07aswcjix4ijbh4qnvm4djsh97c54k11qzb3ldkw0kn053x0"
   }
  },
  {
@@ -74823,8 +74996,8 @@
   "repo": "felko/neuron-mode",
   "unstable": {
    "version": [
-    20210227,
-    1737
+    20220718,
+    827
    ],
    "deps": [
     "company",
@@ -74832,8 +75005,8 @@
     "markdown-mode",
     "s"
    ],
-   "commit": "a968a923aad07ab15fb35deb79ac95581a427b4c",
-   "sha256": "1mb55bbsb32gxms488pjw9fsqiic2qfmwkhm3pwcgy194723vcaa"
+   "commit": "33bc73f9a2ef1c6855bb12fec08e15a8cf4a6c6e",
+   "sha256": "0pkwnrqyf1h6cdrkh1351qmds9pzr3rka3d8gyf5h3k9prg67rfl"
   },
   "stable": {
    "version": [
@@ -75243,15 +75416,15 @@
   "repo": "NixOS/nix-mode",
   "unstable": {
    "version": [
-    20220505,
-    1706
+    20220719,
+    505
    ],
    "deps": [
     "magit-section",
     "transient"
    ],
-   "commit": "8fe2ccf0b01f694a77d2528e06c10f06057784f6",
-   "sha256": "08kz9qp4gp55z1i87ig0ysq6pgqgwlgr765g1vp8gsh6lp3myh36"
+   "commit": "b3f71c75f7d43a32e7cbc632e9be80f2a03788d4",
+   "sha256": "14vcjjyvjdxpzrcd6arq6lrjqgmbbsibx73h0v34fdzfpi4wfx08"
   },
   "stable": {
    "version": [
@@ -75305,11 +75478,11 @@
   "repo": "jwiegley/nix-update-el",
   "unstable": {
    "version": [
-    20190124,
-    1935
+    20220809,
+    412
    ],
-   "commit": "fc6c39c2da3fcfa62f4796816c084a6389c8b6e7",
-   "sha256": "01cpl4w49m5dfkx7l8g1q183s341iz6vkjv2q4fbx93avd7msjgi"
+   "commit": "1dd1434a2fcc054ad0046cca0563a292e890d59b",
+   "sha256": "10h6q8j6p9pvhja6ldpbh1s57lq0wpzy11wcbqknsyv0wpbrcpwk"
   }
  },
  {
@@ -75585,15 +75758,16 @@
   "repo": "thomp/noaa",
   "unstable": {
    "version": [
-    20220711,
-    445
+    20220803,
+    1427
    ],
    "deps": [
+    "kv",
     "request",
     "s"
    ],
-   "commit": "c7e42920c2db19428c1b30402aaf99bd65bcac7e",
-   "sha256": "1fabx74caj6q5a5hhw5yyg68j415qhadarliwfp2n071pf4dickw"
+   "commit": "beacb05f7298228dce4d494fb41c73d26991e15c",
+   "sha256": "1ak7c2qy80idk1izs3xjw7nlsd9hjvig5qxqf1bwmiqrrdbcqsgs"
   }
  },
  {
@@ -75882,11 +76056,11 @@
   "url": "https://git.notmuchmail.org/git/notmuch",
   "unstable": {
    "version": [
-    20220714,
-    1551
+    20220807,
+    1005
    ],
-   "commit": "349987668ae1da3ee30cdbe3a4acc11bb2219e0d",
-   "sha256": "0hgzzq0wc9l2kd4cxdmn3ssin635m2ag8dg37fqps996cfsddw0a"
+   "commit": "6d6d2a5fe7a04cc8de43d6b27844c50f02d749ed",
+   "sha256": "0rv19isfggcxzwd7d071i1rh4mix4hf7bnj21w20c6kvryfpfr2b"
   },
   "stable": {
    "version": [
@@ -76057,14 +76231,14 @@
   "url": "https://depp.brause.cc/nov.el.git",
   "unstable": {
    "version": [
-    20220428,
-    1417
+    20220805,
+    2031
    ],
    "deps": [
     "esxml"
    ],
-   "commit": "8f5b42e9d9f304b422c1a7918b43ee323a7d3532",
-   "sha256": "0xnzwmv44pfqrh7rhqw8v6rd39kshxfah6d9fxrrbv33vlqy8kpl"
+   "commit": "cb5f45cbcfbcf263cdeb2d263eb15edefc8b07cb",
+   "sha256": "1fm65d39505kcgqaxnr5nkdilan45gpb1148m15d7gc5806n0sdz"
   },
   "stable": {
    "version": [
@@ -77069,8 +77243,8 @@
    "deps": [
     "frimacs"
    ],
-   "commit": "978665a47314f385850097442a3838ad7f3b688d",
-   "sha256": "1bvjk3g0rcjxn4anwvkd72r4phd534md350h1ryxr0frvgrpkcd1"
+   "commit": "b35fdefb60ead4d7559131601c43761973762a9a",
+   "sha256": "034x3b471xfn1ih95az59h34ad2qvb9qpav29ng5z0ry2hqcq0za"
   }
  },
  {
@@ -77978,6 +78152,46 @@
    "sha256": "00w5by87igi5l72xqkg6dn5zh7rk1lxc9p6m0c885ylp9giwalqj"
   }
  },
+ {
+  "ename": "obsidian",
+  "commit": "2c2a69a670206a4f06f69654278026564de6d5cd",
+  "sha256": "0v3fc7pcgpdbpmcp6fp3lwc581jrr19agw2lnx8v72ca260vrvi2",
+  "fetcher": "github",
+  "repo": "licht1stein/obsidian.el",
+  "unstable": {
+   "version": [
+    20220808,
+    2351
+   ],
+   "deps": [
+    "company",
+    "dash",
+    "elgrep",
+    "markdown-mode",
+    "org",
+    "s"
+   ],
+   "commit": "49b4712b407a3542bbba50d3f74e1bb45025e255",
+   "sha256": "1x9y6mq72f3p53fcp6p2jv48xjph1i704d7q46gn1hvxbpryvhzz"
+  },
+  "stable": {
+   "version": [
+    1,
+    1,
+    0
+   ],
+   "deps": [
+    "company",
+    "dash",
+    "elgrep",
+    "markdown-mode",
+    "org",
+    "s"
+   ],
+   "commit": "ef5f4174acdc8c6ef38707103f2a05223ad4481b",
+   "sha256": "1l88ixp3nyi7j4302pdkgi02vmyqm7amk46cz5pkwh8lf74pk9jc"
+  }
+ },
  {
   "ename": "obsidian-theme",
   "commit": "e90227252eb69d3eac81f5a6bd5e3a582d33f335",
@@ -78004,17 +78218,17 @@
     20220707,
     751
    ],
-   "commit": "fd908d7b21a88c0f1cd6e9acdd50e83076b3fd17",
-   "sha256": "0mdwmxv48v67nn4zjljvps18w8snhiddvlzh2jx1g9gs6fdamc4v"
+   "commit": "9cbd8150c28f70ba6315c347a833a4ac8c85c481",
+   "sha256": "071fsdl67c0wis521i2w7mw85ijavxc7c458minanwqamabjvsck"
   },
   "stable": {
    "version": [
     0,
     24,
-    0
+    1
    ],
-   "commit": "fd908d7b21a88c0f1cd6e9acdd50e83076b3fd17",
-   "sha256": "0mdwmxv48v67nn4zjljvps18w8snhiddvlzh2jx1g9gs6fdamc4v"
+   "commit": "86938aa4435b251af1a3b081f7fbed90f982cf62",
+   "sha256": "0y1j5mwwrliy6a78cmpi6j8gw425shghqg9ylyl3qw5fx4b088pp"
   }
  },
  {
@@ -78198,26 +78412,26 @@
   "repo": "oer/oer-reveal",
   "unstable": {
    "version": [
-    20220706,
-    1759
+    20220804,
+    1019
    ],
    "deps": [
     "org-re-reveal"
    ],
-   "commit": "f25b51fc4370fedaebb52d82ff72a597bf44ccc4",
-   "sha256": "1d5v2wmvfgffi6jmkz8mkfy547d5amis64i756cah0kv2km6zdw6"
+   "commit": "099a6b85097bcd7830cd8919030d7f2d8b8b06ff",
+   "sha256": "09pk03njc4mk7r0brccch6ajnz182gxxh5d78yiqx4d5kgjj39pm"
   },
   "stable": {
    "version": [
     4,
-    5,
+    7,
     0
    ],
    "deps": [
     "org-re-reveal"
    ],
-   "commit": "48884ade629af4c366092e68f08dd5cb626cfaa4",
-   "sha256": "1d5v2wmvfgffi6jmkz8mkfy547d5amis64i756cah0kv2km6zdw6"
+   "commit": "099a6b85097bcd7830cd8919030d7f2d8b8b06ff",
+   "sha256": "09pk03njc4mk7r0brccch6ajnz182gxxh5d78yiqx4d5kgjj39pm"
   }
  },
  {
@@ -79051,15 +79265,15 @@
   "repo": "spegoraro/org-alert",
   "unstable": {
    "version": [
-    20210922,
-    125
+    20220721,
+    1721
    ],
    "deps": [
     "alert",
     "org"
    ],
-   "commit": "c039d0121d21e4558c0f5433135c839679b556d7",
-   "sha256": "0xalf5bbawnxm61askvldg2g93gvf6i1bpxqk55bglnl2cdq6g2i"
+   "commit": "f1801e061722843329b95409957c7dbd5cc223e9",
+   "sha256": "0k8rc820s57rxb74xzk6w838887x3swbvaya3k7xfkwm6yshfg6z"
   },
   "stable": {
    "version": [
@@ -79225,14 +79439,14 @@
   "repo": "yilkalargaw/org-auto-tangle",
   "unstable": {
    "version": [
-    20220715,
-    329
+    20220809,
+    1711
    ],
    "deps": [
     "async"
    ],
-   "commit": "bce665c79fc29f1e80f1eae7db7e91c56b0788fc",
-   "sha256": "0gj3sqzg5zzqb84vbf08wyqkynyz0zzs4hy5q83zgz02mwwjbv01"
+   "commit": "69c4aa39f33c157f124db81050928838aee54704",
+   "sha256": "04i7clcsalq56raw356cn5fis5ghc3dlcrmvs375pd6gwv85rlks"
   },
   "stable": {
    "version": [
@@ -79357,23 +79571,22 @@
   "repo": "alphapapa/org-bookmark-heading",
   "unstable": {
    "version": [
-    20200103,
-    514
-   ],
-   "deps": [
-    "f"
+    20220805,
+    2357
    ],
-   "commit": "38a2813f72ff65f3ae91e2ebb23e0bbb42a8d1df",
-   "sha256": "09rfp0zf68gnhiwh61wc10kgqk75ypkbk0hawrw1rhida1bi2wb1"
+   "commit": "fac3edac3b70a00f5412e3e7e2830a5cfee84432",
+   "sha256": "1wr442hqiih6ygcwcww1k56fkw5afn5rlcd49hs4qwqg4cchvgc0"
   },
   "stable": {
    "version": [
     1,
-    0,
-    0
+    1
    ],
-   "commit": "70b014e09977371a8c9bad03085c116693062b19",
-   "sha256": "0j765rb2yfwnc0ri53jb8d6lxj6knpmy495bk3sd63492kdrxf93"
+   "deps": [
+    "f"
+   ],
+   "commit": "d71c6c96b878fb5d57fea0200a8c19e8d897b857",
+   "sha256": "0d5w8a3j1mkds9513v659flmq0ci178qd8wynz56wvcz3sqqw4h3"
   }
  },
  {
@@ -80195,8 +80408,8 @@
   "repo": "kidd/org-gcal.el",
   "unstable": {
    "version": [
-    20220708,
-    611
+    20220809,
+    1955
    ],
    "deps": [
     "alert",
@@ -80205,8 +80418,8 @@
     "request",
     "request-deferred"
    ],
-   "commit": "396a30cf256c8b32a69fd73a081364937b43a1c7",
-   "sha256": "19d6v06bks41anyisv4sjlsbw4yndi51ccn6hr767y9wyhn1337l"
+   "commit": "40291bec0cd0bf8a2f5db656e4d3077b256092ae",
+   "sha256": "00ais9k2qc9ib7ihh38hwz3gmkn9zcb2x5n7x8cllhdq8zmy00a6"
   },
   "stable": {
    "version": [
@@ -80439,16 +80652,16 @@
   "repo": "marcIhm/org-index",
   "unstable": {
    "version": [
-    20220228,
-    1651
+    20220801,
+    928
    ],
    "deps": [
     "dash",
     "org",
     "s"
    ],
-   "commit": "9671cf059b681fac39ce910dd8847b5c7bfad170",
-   "sha256": "1zygrmihzdsciqnm5kl3j4wgmm796q8ppv7nvgn3d8rv6xky5mx3"
+   "commit": "9ca02c4e7a38c788b70a1f5364ab505695335bd3",
+   "sha256": "0j7c775vx9a25qh3485xlnd3j070cq4d9yyrlq1d6j5r6i5iwhjj"
   },
   "stable": {
    "version": [
@@ -80551,30 +80764,30 @@
   "repo": "ahungry/org-jira",
   "unstable": {
    "version": [
-    20220702,
-    709
+    20220725,
+    1808
    ],
    "deps": [
     "cl-lib",
     "dash",
     "request"
    ],
-   "commit": "97e9535e0f9410dc92eab4330dff061bfde00155",
-   "sha256": "0awfz4c70pxfj401p4h4j1lxic4pqpgigkldy9wvdkcyhqbphswj"
+   "commit": "93629335727d855e8795470e78282c9dc532c839",
+   "sha256": "050sf6i8y28hl0d90y0hr4p5gzmsf3v728ghrj7y0hfvq0r3bhwj"
   },
   "stable": {
    "version": [
     4,
-    3,
-    2
+    4,
+    0
    ],
    "deps": [
     "cl-lib",
     "dash",
     "request"
    ],
-   "commit": "df45be17fb66490f625b60c99d9954e614885101",
-   "sha256": "1hsfkkm3ykdf7n8a6k0mpzilhjpy7vllwrl2s4rfb9mhnaq5yb8y"
+   "commit": "9510f2010750c5c74b6c1be7e06939afd64aa39b",
+   "sha256": "1s91l4ibjvvc7rfvd8gldxqrcgjq00q83fdww217ck2ps5yrzyjl"
   }
  },
  {
@@ -80630,21 +80843,21 @@
   "repo": "SqrtMinusOne/org-journal-tags",
   "unstable": {
    "version": [
-    20220416,
-    1507
+    20220805,
+    1001
    ],
    "deps": [
     "magit-section",
     "org-journal",
     "transient"
    ],
-   "commit": "ca6327161f4994ea0e98d7c6c3f662222e2650bf",
-   "sha256": "1pg7wxjlhbh3fls17zgh9wdzk0mjc3sfi873207kc5rcd4araq89"
+   "commit": "66b4dcd6084242008a430aedb27e5834671b5f99",
+   "sha256": "1l352pqpmhld74qgkzq9i6inkppgiy145cmr0zyjk0803gry0g67"
   },
   "stable": {
    "version": [
     0,
-    3,
+    4,
     0
    ],
    "deps": [
@@ -80652,8 +80865,8 @@
     "org-journal",
     "transient"
    ],
-   "commit": "ca6327161f4994ea0e98d7c6c3f662222e2650bf",
-   "sha256": "1pg7wxjlhbh3fls17zgh9wdzk0mjc3sfi873207kc5rcd4araq89"
+   "commit": "d2375f42c80799ad7fb2324247315169bedc4c19",
+   "sha256": "0i0gvah8pvlksi2ph9hl09plk6ddvqsvklzx5z0yfpamh870077k"
   }
  },
  {
@@ -80664,30 +80877,30 @@
   "repo": "gizmomogwai/org-kanban",
   "unstable": {
    "version": [
-    20220510,
-    2150
+    20220723,
+    1216
    ],
    "deps": [
     "dash",
     "org",
     "s"
    ],
-   "commit": "1d3234359fa52fce5ac1006e2c51f14c760d275e",
-   "sha256": "1kvmr1sz3jcd4wc4gybazpigb9yv5wl246axbr7z4m6wjiq0k5nv"
+   "commit": "e78deb03880ae89d6bceae6563ef1383526233a1",
+   "sha256": "006y8glnd3h5nmcb0fdq650xnknhi5n74v7adk1maf26r8rpc6vy"
   },
   "stable": {
    "version": [
     0,
     6,
-    4
+    5
    ],
    "deps": [
     "dash",
     "org",
     "s"
    ],
-   "commit": "1d3234359fa52fce5ac1006e2c51f14c760d275e",
-   "sha256": "1kvmr1sz3jcd4wc4gybazpigb9yv5wl246axbr7z4m6wjiq0k5nv"
+   "commit": "e78deb03880ae89d6bceae6563ef1383526233a1",
+   "sha256": "006y8glnd3h5nmcb0fdq650xnknhi5n74v7adk1maf26r8rpc6vy"
   }
  },
  {
@@ -80890,11 +81103,11 @@
   "repo": "org-mime/org-mime",
   "unstable": {
    "version": [
-    20220521,
-    1422
+    20220722,
+    242
    ],
-   "commit": "cf96f585c68ad14751a3f73d937cbfcb890171b9",
-   "sha256": "17380kpf08j5ai30nn5iks0k3x8sm3kmz8lkyr1v0qvpr5a8s70b"
+   "commit": "5c19b458f8dbd61f8a40c8b94ba843833ba90a77",
+   "sha256": "0j8h9wqk0ca551ynfx9wliy92ddhgiq4gw8idhq4l1lkdykpnb11"
   },
   "stable": {
    "version": [
@@ -80985,11 +81198,11 @@
   "repo": "minad/org-modern",
   "unstable": {
    "version": [
-    20220625,
-    1302
+    20220730,
+    827
    ],
-   "commit": "239c02aa99dc52755edf38d5e9c9e986683c4249",
-   "sha256": "0d6871y4n4mz4h13lx9a2q2jyx8gpii0fal9s6rjflx3wnld8fsn"
+   "commit": "c82b50a61d04571e11c242fb91944753d8bf945c",
+   "sha256": "0x6i69balwp5gzalgfcnb0m6gz78ca6vdj7qlx354awnxsd70nhz"
   },
   "stable": {
    "version": [
@@ -81063,14 +81276,14 @@
   "repo": "jeremy-compostella/org-msg",
   "unstable": {
    "version": [
-    20220331,
-    1707
+    20220809,
+    1736
    ],
    "deps": [
     "htmlize"
    ],
-   "commit": "60e22e446325a9b3387396459d98be7c1c52579d",
-   "sha256": "077g7gvn1k6i2x4m2kd3dkrznc89f5a5pd916wsmpy703pv0aca5"
+   "commit": "e0174324ac37a63ed36869c7632dd7139f1b2419",
+   "sha256": "1ks5hcadgzaa81ii71flnna8kbchk8x3kf7dz3h31yk95hx3jjf8"
   }
  },
  {
@@ -81457,23 +81670,23 @@
   "repo": "rlister/org-present",
   "unstable": {
    "version": [
-    20220108,
-    1802
+    20220806,
+    1847
    ],
    "deps": [
     "org"
    ],
-   "commit": "c0f1f36b2384b58b00a2000f2e30895a6230bb6b",
-   "sha256": "0rjaxg6ha5r8bj7ry63g1mnz0bk57738k9hbq7y30l3l77ab1mkg"
+   "commit": "4ec04e1b77dea76d7c30066ccf3200d2e0b7bee9",
+   "sha256": "0bcrgwc80968zx52lwg71cs7v2yrygynzbnrakxdja1l5a6h3xy6"
   }
  },
  {
   "ename": "org-present-remote",
-  "commit": "66b092084565634cac8dd07b7b1694d0ddb236ba",
-  "sha256": "06xxxa8hxfxx47bs6wxi8nbgqc8nm82c3h0yv1ddlm35qfscggks",
+  "commit": "f95c49abe614778010041269c05db8de0ad81966",
+  "sha256": "0nlcj1bxp4a22hjq408201gdlny629cb3ifcvx9rfd4j79xixjrj",
   "error": "Not in archive",
-  "fetcher": "gitlab",
-  "repo": "duncan-bayne/org-present-remote"
+  "fetcher": "git",
+  "url": "https://git.sr.ht/~duncan-bayne/org-present-remote"
  },
  {
   "ename": "org-pretty-tags",
@@ -81507,14 +81720,14 @@
   "repo": "jakebox/org-preview-html",
   "unstable": {
    "version": [
-    20220713,
-    151
+    20220809,
+    1033
    ],
    "deps": [
     "org"
    ],
-   "commit": "220d7ea93945581a9ab9fa7b43c67070bb5680a4",
-   "sha256": "15z6hijfg28p5siz9iqyknpfs77j5c9hvmxmmdhazisb99v0iq0k"
+   "commit": "785e1f5c99c0f2d76a9a6611a06b4552a343e221",
+   "sha256": "113nzbwpirbzbff6193rmn2ardzs9bi9if6b9l4qz7aa42ff4zr7"
   }
  },
  {
@@ -81619,8 +81832,8 @@
   "repo": "alphapapa/org-ql",
   "unstable": {
    "version": [
-    20220715,
-    1850
+    20220718,
+    1844
    ],
    "deps": [
     "dash",
@@ -81634,7 +81847,7 @@
     "transient",
     "ts"
    ],
-   "commit": "98b6049eccc4f3b19700d27a86f22d4428013501",
+   "commit": "06f1e1be6ff5ef7e2c8c05dc1954bcedcbb6eb0b",
    "sha256": "0qn3ww9hp08xbmjicd451zcqm3za84wvizjwlzmxi6hqsaxmzpfm"
   },
   "stable": {
@@ -81735,28 +81948,28 @@
   "repo": "oer/org-re-reveal",
   "unstable": {
    "version": [
-    20220622,
-    642
+    20220808,
+    734
    ],
    "deps": [
     "htmlize",
     "org"
    ],
-   "commit": "f184e66e398e1cfdfd55894c67392805ae531a39",
-   "sha256": "180dn5iywarljbmx8lm61y30n2d800kg96psrvc8ghfglnvp6964"
+   "commit": "6f78a0a2287e7eecd4d22aebdb597ebadcc3eab3",
+   "sha256": "0mn7qn80289gizvnxyjjs00b7qmlf0692kai7qgzgfj6i87pjc38"
   },
   "stable": {
    "version": [
     3,
-    14,
-    1
+    15,
+    0
    ],
    "deps": [
     "htmlize",
     "org"
    ],
-   "commit": "f184e66e398e1cfdfd55894c67392805ae531a39",
-   "sha256": "180dn5iywarljbmx8lm61y30n2d800kg96psrvc8ghfglnvp6964"
+   "commit": "6f78a0a2287e7eecd4d22aebdb597ebadcc3eab3",
+   "sha256": "0mn7qn80289gizvnxyjjs00b7qmlf0692kai7qgzgfj6i87pjc38"
   }
  },
  {
@@ -81911,8 +82124,8 @@
   "repo": "jkitchin/org-ref",
   "unstable": {
    "version": [
-    20220715,
-    1202
+    20220808,
+    1445
    ],
    "deps": [
     "avy",
@@ -81927,8 +82140,8 @@
     "parsebib",
     "s"
    ],
-   "commit": "ebe3bb6f58350ac10da73e583d3ad1078f0690e2",
-   "sha256": "03z215lmca2xcsfcdb1vfhnhdh178rm0hfbhp89qpxa3hrmx92i5"
+   "commit": "4c9128f8cff3f5393efecf9c7547c630331a0299",
+   "sha256": "10kmkwyrfklzllgq5a5j5531whsjlq2mba2mh1cd14fvha5dwvd9"
   },
   "stable": {
    "version": [
@@ -82004,28 +82217,28 @@
   "repo": "akirak/org-reverse-datetree",
   "unstable": {
    "version": [
-    20220702,
-    511
+    20220731,
+    1246
    ],
    "deps": [
     "dash",
     "org"
    ],
-   "commit": "bd8bc9b4c15783debcec132c79835e37b03626c8",
-   "sha256": "004nhqkcv6a9gcnxpkmpr15bzzrx7nn376cbcsxryzyz3z13lx31"
+   "commit": "e53d0fde875d137eeb03eddd6b50d3c827f9947f",
+   "sha256": "1syksy6c914d1z57zjiyqfmfpi6lpw2nfyw321mc4fr3m2l8wzzv"
   },
   "stable": {
    "version": [
     0,
     3,
-    12
+    13
    ],
    "deps": [
     "dash",
     "org"
    ],
-   "commit": "bd8bc9b4c15783debcec132c79835e37b03626c8",
-   "sha256": "004nhqkcv6a9gcnxpkmpr15bzzrx7nn376cbcsxryzyz3z13lx31"
+   "commit": "e53d0fde875d137eeb03eddd6b50d3c827f9947f",
+   "sha256": "1syksy6c914d1z57zjiyqfmfpi6lpw2nfyw321mc4fr3m2l8wzzv"
   }
  },
  {
@@ -82075,8 +82288,8 @@
   "repo": "org-roam/org-roam",
   "unstable": {
    "version": [
-    20220621,
-    527
+    20220804,
+    437
    ],
    "deps": [
     "dash",
@@ -82085,8 +82298,8 @@
     "magit-section",
     "org"
    ],
-   "commit": "c3867619147175faf89ed8f3e90a1e67a4fd9655",
-   "sha256": "18a1sx3z9gvg32kqhg760351nf9w4d81jnzl6y9izsb5p539iqpp"
+   "commit": "7f453f3fffb924ca4ae3f8d34cabc03fbcae0127",
+   "sha256": "10a7f10wfvpcyvjha6rwgpxz20qf045fsmbw8649f75hf1vjg0ny"
   },
   "stable": {
    "version": [
@@ -82139,10 +82352,10 @@
  },
  {
   "ename": "org-roam-timestamps",
-  "commit": "5141a8f5505427e8d5cb898015587972c2eb2f34",
-  "sha256": "060sjq9icpabdvi5dz0im7acdc8k21iprhpa6mga6zynpqhshsjs",
+  "commit": "817320c7a52e78f89746694b62fead6260175c3f",
+  "sha256": "17yi95pdfk9z1zhiz8338mjpvbh7n0pfbdw7i50i5b3gifl2sfnh",
   "fetcher": "github",
-  "repo": "ThomasFKJorna/org-roam-timestamps",
+  "repo": "tefkah/org-roam-timestamps",
   "unstable": {
    "version": [
     20220111,
@@ -82163,16 +82376,16 @@
   "repo": "org-roam/org-roam-ui",
   "unstable": {
    "version": [
-    20220713,
-    1144
+    20220803,
+    1024
    ],
    "deps": [
     "org-roam",
     "simple-httpd",
     "websocket"
    ],
-   "commit": "2cd93bfa517d51b4c97d42817713ca5ce61cb0df",
-   "sha256": "10p9fyk4y5qsg06y2mw0lacjpf1kkjgwrvc8cjcj4xcyka2lz9jf"
+   "commit": "c75fc7506ee7f03840a9a93ed9336d7ed24551aa",
+   "sha256": "0mkcd2622np8s5qz2zvx7lch6dc586xqmn6914gi4ym7nvklf3zy"
   }
  },
  {
@@ -82730,15 +82943,15 @@
   "url": "https://repo.or.cz/org-tag-beautify.git",
   "unstable": {
    "version": [
-    20220712,
-    123
+    20220723,
+    758
    ],
    "deps": [
     "all-the-icons",
     "org-pretty-tags"
    ],
-   "commit": "7a6aec1b28416fb4bdda5611f1ca30c77d18a854",
-   "sha256": "0c40c2g80jy9yw93ahjkm43hfjrv29hkpspx72yfzmnynkv49bg6"
+   "commit": "b9c6ffcc206ffaeafbe6e3ef9561ce6a8e0f30ad",
+   "sha256": "1apxxhjmz04myl99fm88la941n69a5sw6pkcxaz7svga1cnpdj9l"
   }
  },
  {
@@ -83330,14 +83543,14 @@
   "repo": "ymherklotz/emacs-zettelkasten",
   "unstable": {
    "version": [
-    20220503,
-    1357
+    20220727,
+    859
    ],
    "deps": [
     "org"
    ],
-   "commit": "9eb18ecd93895a9894970fa85b68257da647812d",
-   "sha256": "0nmbbrw36bkxygh5pllfa9i1z20b0wzrax7bcz049syjkfl3l621"
+   "commit": "edba7bcfdc054ad0ff1952bb525f5709a687db25",
+   "sha256": "06rb7frgw1vja7azsd9cxzkbvlr7xpzapgqypsc777szncz06xhi"
   },
   "stable": {
    "version": [
@@ -83754,8 +83967,8 @@
     20220715,
     16
    ],
-   "commit": "f4df67e94926f9d389f4a456a9cbf721c9b22b89",
-   "sha256": "1jcqkk3rpw128a0x5cwwwkpfj9q2ypzjg1ck49lhadlf09y4bqm8"
+   "commit": "9fba876c51d070832e15c888bf81609c4145f233",
+   "sha256": "0pck6pgyr55xf8g0kwrshal7jm64nxclhdm9ys8wx6vi7mvdqnb7"
   },
   "stable": {
    "version": [
@@ -83774,11 +83987,11 @@
   "repo": "tbanel/orgaggregate",
   "unstable": {
    "version": [
-    20220127,
-    1502
+    20220726,
+    1241
    ],
-   "commit": "36d7aec5549655174467db45d1dba6647b9e19b1",
-   "sha256": "0cg8rxl8wrcgm910jm0m61wbxk5i9f8cxcb289p7ip5bjbijmic9"
+   "commit": "cfdddd6700c7c0e8850aecfaae6f0bb4345ea5d0",
+   "sha256": "047ys7qlg7s35drp5izz13gknri2hbsms2f57kf76w2qlp6i5ijv"
   }
  },
  {
@@ -83804,14 +84017,14 @@
   "repo": "tbanel/orgtbljoin",
   "unstable": {
    "version": [
-    20220127,
-    1516
+    20220726,
+    1235
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "f5254db6ae78e30c2786c53991e98e86ed344ac6",
-   "sha256": "1l63bcvlnqnj5z10cyanybc5jz9yimf53vffycf9wbsph5lpfs12"
+   "commit": "4b09436de15545ce73dd40e938176a98254109f8",
+   "sha256": "0k7z3d24k4nqz13xj0a7l79idar3kdl022r4jm3f9hjkxlddsbfk"
   }
  },
  {
@@ -83973,8 +84186,8 @@
     20220702,
     2218
    ],
-   "commit": "1c5e825fbec4c22ae3a649dec84d51803768b44a",
-   "sha256": "0p19vcv32pm27vxm33gdggzggac5hb0ji75fhs4g5va69kv1nxyw"
+   "commit": "808baabecd9882736b240e6ea9344047aeb669e2",
+   "sha256": "13kd3zf6vbhsrnrcxwjpk5nk69869ph57wfj7y58asdkdk7ks0lx"
   },
   "stable": {
    "version": [
@@ -84048,14 +84261,14 @@
   "repo": "xuchunyang/osx-dictionary.el",
   "unstable": {
    "version": [
-    20210703,
-    1152
+    20220801,
+    1542
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "1a4479d9f44ef1e6e5f7643c172c32f6fe6cce21",
-   "sha256": "1714bh7gx1limy8zs1sbxyr9an7gj7viq8sf4cr6wnxz44v237fb"
+   "commit": "0715e5a3ac659df32a0f0fabfbbeef0228fbd9a9",
+   "sha256": "0q4swp25bp0q2aqr8d8wszhcwy738m1brbv52r6hj787pg4wjhvl"
   },
   "stable": {
    "version": [
@@ -84249,14 +84462,14 @@
   "repo": "tarsius/outline-minor-faces",
   "unstable": {
    "version": [
-    20220613,
-    1341
+    20220720,
+    1144
    ],
    "deps": [
     "compat"
    ],
-   "commit": "f83db95e07c55b9a7e69df23a6291171d4697e15",
-   "sha256": "09ji0z1mmn2ihf759i2h21bqr52bfy4axhi6zgkj4dkhjpzrdwi8"
+   "commit": "9cc3fed195e0a1f960a971880287856c148b4861",
+   "sha256": "1k3nislsc47k7sf24vyv4krj2nldcibxwq0j33bzq5sxg8q2rz8i"
   },
   "stable": {
    "version": [
@@ -86490,19 +86703,19 @@
   "repo": "joostkremers/parsebib",
   "unstable": {
    "version": [
-    20220620,
-    2207
+    20220730,
+    2341
    ],
-   "commit": "1ec276bb26371b686d6c57ffd38ca222cf42e8db",
-   "sha256": "0vb1lqi3m3c4p8lw4lznr4cllkd46bq09lyky2ib37wbb7qddnn7"
+   "commit": "175a1bdac1eabc7415116c8722795a1155e2d2c9",
+   "sha256": "1di24gklkg4ri1glyimwnc8i06aj7y38mjia9iifm19qn7gqv9dl"
   },
   "stable": {
    "version": [
     4,
-    1
+    2
    ],
-   "commit": "185239020f878cfbe1036270e6c3d1026ba8f255",
-   "sha256": "1bsxhizwhri8ayryfq59ghkybrql611q2bnjd45hpj7armwq3s8m"
+   "commit": "ca7f5fcbbdfb38e84fd1740e14dad32a7081c69e",
+   "sha256": "0da4b6d65bq9xhyhq7h9g315zg6g5q9435vz870la966rgav5szd"
   }
  },
  {
@@ -87024,11 +87237,11 @@
   "repo": "sigma/pcache",
   "unstable": {
    "version": [
-    20201226,
-    634
+    20220724,
+    1841
    ],
-   "commit": "893d2a637423bae2cc5e72c559e3a9d1518797c9",
-   "sha256": "1xxbi4lp4ygvciqmy8lp6zn47k954ziz5d95qz1l7a2jix3rxf1p"
+   "commit": "507230d094cc4a5025fe09b62569ad60c71c4226",
+   "sha256": "1fjdn4g9ww70f3x6vbzi3gqs9dsmqg16isajlqlflzw2716zf2nh"
   },
   "stable": {
    "version": [
@@ -87222,8 +87435,8 @@
     20200419,
     1237
    ],
-   "commit": "2f4099aa1330f87df4e9cd526de057ee9b71de6c",
-   "sha256": "0fdzhsz3784lf50mdabz9h2b6992cab2nnn4xv7rx2a8hsyyq1mq"
+   "commit": "31602ccab53aa7dcf26a1af222c7da2bcc1390ed",
+   "sha256": "0x2pg03csf25vj8y2zb5sv493dk3n0s4xbkihii2mzhkx82vgpxg"
   }
  },
  {
@@ -87249,16 +87462,16 @@
   "repo": "vedang/pdf-tools",
   "unstable": {
    "version": [
-    20220714,
-    2356
+    20220723,
+    2329
    ],
    "deps": [
     "let-alist",
     "nadvice",
     "tablist"
    ],
-   "commit": "386dca5b2d078ba691eefe230478a440ee1f7b16",
-   "sha256": "0gav9fg6x7gbbvpnjs5l5hdmvb7ynhdr4jkdhxr4s4mz1ba6mp2w"
+   "commit": "bb0b71f5bafd81d0b5647c4ec48fafa0bb6f6c21",
+   "sha256": "1j6aj6sxw82n8pvwylwcnrgi95d6n5fpa0g75lphfgkaqk9nbgmw"
   },
   "stable": {
    "version": [
@@ -88306,14 +88519,14 @@
   "repo": "emacs-php/phpstan.el",
   "unstable": {
    "version": [
-    20220710,
-    942
+    20220723,
+    1451
    ],
    "deps": [
     "php-mode"
    ],
-   "commit": "4f990bf51cc65b3bdc63f4991e007d03b76932a2",
-   "sha256": "07iqv6jd7a49vmfp4fz9dwvxhhl50wkpyisazr2rxwfs9i72n00m"
+   "commit": "e229e990e36a2bfb88503bfe2bb6f2836eaa2874",
+   "sha256": "1235m8q85rijgx9a5jn3p812hdffjlnalh7nvdl3qgxjsf2c4bd0"
   },
   "stable": {
    "version": [
@@ -88724,11 +88937,11 @@
   "url": "https://git.zamazal.org/pdm/pip-frame",
   "unstable": {
    "version": [
-    20220706,
-    810
+    20220802,
+    1914
    ],
-   "commit": "7a75e73f884f294c979d19a520268f2a4371861b",
-   "sha256": "0wssm2rrm53hg2gvg7y926zgca2r8hvjib0dbgg6lz6bflshv8bp"
+   "commit": "8c396a11f532a1beb594b65e99e594f1e9f1c2c8",
+   "sha256": "0qx7529i6hscy230rpx6gxk03gapa017pm65cjxvm2cj2lg0f68v"
   }
  },
  {
@@ -88780,6 +88993,21 @@
    "sha256": "1ak9dvjqhdm12i7yamgbqjmc4zmvy2f0gd1nia1q9dy3n6576ryq"
   }
  },
+ {
+  "ename": "pipewire",
+  "commit": "9e5fc9c71e12ed4b1f4e0b1d2e021bd894b2d5a8",
+  "sha256": "17wj4vjgn6fan48kqgsghba2ip13j3fyp587ijwy97l7m18nwhad",
+  "fetcher": "git",
+  "url": "https://git.zamazal.org/pdm/pipewire-0",
+  "unstable": {
+   "version": [
+    20220725,
+    1858
+   ],
+   "commit": "ae7a95230f102e7430a80acb02850bc24430c3b2",
+   "sha256": "1f4hbjh5jb1skk104s52brq9mgsl275g1l631x07yffdps310axr"
+  }
+ },
  {
   "ename": "pippel",
   "commit": "45459106a88b5bb8ce5afdef9a7cb95a0fb447bf",
@@ -88894,11 +89122,11 @@
   "repo": "juergenhoetzel/pkgbuild-mode",
   "unstable": {
    "version": [
-    20220428,
-    556
+    20220802,
+    1951
    ],
-   "commit": "8faee70e4640bd6ec1857651ec64e139e4dc2833",
-   "sha256": "1a18kc2rjkgdm8s816pf3nrdjxkwi9yrvkvwwqbxg915rzyv9858"
+   "commit": "9525be8ecbd3a0d0bc7cc27e6d0f403e111aa067",
+   "sha256": "03rhhmwwigvych4qfn0hly0z2hihs57yjapvfinbkrmw8ajgnl01"
   },
   "stable": {
    "version": [
@@ -90635,11 +90863,11 @@
   "repo": "jschaf/powershell.el",
   "unstable": {
    "version": [
-    20220402,
-    643
+    20220805,
+    1712
    ],
-   "commit": "77b27faf8a292f1dc9f54c872241dc53b6791bf1",
-   "sha256": "0i66gq5pzgnh4x2y05vsd54cnb8v3adp7gxljwzzljm2jpwmb8hn"
+   "commit": "f2da15857e430206e215a3c65289b4058ae3c976",
+   "sha256": "00q0qdrdj1rsi6lc1mdmn0nnxklpp2wjp73q12dwav37ymv9cj4w"
   }
  },
  {
@@ -91478,11 +91706,11 @@
   "repo": "fritzgrabo/project-mode-line-tag",
   "unstable": {
    "version": [
-    20211013,
-    1954
+    20220720,
+    2110
    ],
-   "commit": "69d44e5495185587ee8577f8b9d616063d6bd7f8",
-   "sha256": "1rv5zgbg003zhhjvikyv92pwjgl191ja14sba7hncs0pk580v075"
+   "commit": "509ac9a01cd344ee9bfa1bfebed6565dd4cfedd7",
+   "sha256": "0a256hcjyl7qlx08bfqcsacl3kpwgzdf458p4r1sxrwd0b1lz1g9"
   }
  },
  {
@@ -91580,11 +91808,11 @@
   "repo": "fritzgrabo/project-tab-groups",
   "unstable": {
    "version": [
-    20220331,
-    918
+    20220720,
+    2109
    ],
-   "commit": "837267a23fa57199599b96af94c2db2e80a859d3",
-   "sha256": "1yrypgykgvvfq0qpkv4arc766r5kq1cidpmkk6ymlj376rviivvf"
+   "commit": "2d348279876f3073176048d903f9672f3c933ca5",
+   "sha256": "05in97rym6nc91nyshbdk4i1g013gsgzgs5r5nhsshpa9glwpv55"
   }
  },
  {
@@ -91595,11 +91823,11 @@
   "repo": "bbatsov/projectile",
   "unstable": {
    "version": [
-    20220710,
-    959
+    20220804,
+    1530
    ],
-   "commit": "00fce5a62cab56873c37629bef653bb2a1e4a4c1",
-   "sha256": "1qa5xir20x6qrs3cj79pykp5cpb74y4s23n8664p6kjyhmg7l5cs"
+   "commit": "94273611c95b6718c41018be2657f6982a325f60",
+   "sha256": "17819s97qrmq96rvnnwa29hblrnbajqyd8q16dvj28m7366gq90q"
   },
   "stable": {
    "version": [
@@ -92001,11 +92229,11 @@
   "repo": "ProofGeneral/PG",
   "unstable": {
    "version": [
-    20220714,
-    1137
+    20220803,
+    1702
    ],
-   "commit": "e06a7704a53ee43c4695681c0e40edfdf9b1124d",
-   "sha256": "1yyprdnfhp5rpax8qsag3szmkgn5f0m4g83pbbp2f33dxxvvx767"
+   "commit": "c304d73e09daec54dd8f8cef90df10c0b3d2c2ef",
+   "sha256": "1vik42pn9gd1kvz2mvnslsg3xy0zsgy8cck1m412ffl8f6rlsgqx"
   },
   "stable": {
    "version": [
@@ -92108,16 +92336,16 @@
     20220303,
     1716
    ],
-   "commit": "eb6cc788493dd22582df752641307348ae40d173",
-   "sha256": "1gx99pyvf2248kz07sx4kx0pzinj65bbxkn2679wjqbvg19lcd9w"
+   "commit": "e83492d94a8ce8ef529b829da0df4e458ee05908",
+   "sha256": "1b42aaj76vdhangx9awwi8lv1vr5kh4m956mzzcbn0ydgml7zxp5"
   },
   "stable": {
    "version": [
     21,
-    2
+    5
    ],
-   "commit": "839b18b1ba42639fedecfd751102afcc5736b5d4",
-   "sha256": "0arri4vlj6qrkxr251kz9iil6grv8clxi0746pimwrd2jppg8jqd"
+   "commit": "ab840345966d0fa8e7100d771c92a73bfbadd25c",
+   "sha256": "0q4xcpnixbalyry444b9ykzq477hmfhpy2rgcyyaix1rm42zcr3d"
   }
  },
  {
@@ -92516,11 +92744,11 @@
   "repo": "AmaiKinono/puni",
   "unstable": {
    "version": [
-    20220702,
-    1336
+    20220730,
+    1556
    ],
-   "commit": "e1c4cac260ac0aae5328e9378bec70baa5102e4c",
-   "sha256": "06b66xz0yfx0jp50i94hand8rhzizbg4h9af7vc3644g0sjvwsl8"
+   "commit": "28836e98d5566172b1a94d7b38290d07b49201b2",
+   "sha256": "1z35nzsqcp8q9nnka0d5gpiidl07qfqmd2giwnd3b3v7h3v1kwpz"
   }
  },
  {
@@ -92700,11 +92928,11 @@
   "url": "https://codeberg.org/ideasman42/emacs-py-autopep8.git",
   "unstable": {
    "version": [
-    20220522,
-    1152
+    20220802,
+    1154
    ],
-   "commit": "cf2daa75aee75d4dec772103c577c614c85409ad",
-   "sha256": "1sr64n1cg1pdxfa3n8ckq3hy92asnwi2b5nl88qy3jy1mybah4d2"
+   "commit": "4e5a8d5ddd77b45841f0e55d7c5326854f565830",
+   "sha256": "1k1yvf5n5ygzf170bfb6wjhw3jrk3wsycb9bf39k53p8gzanh435"
   },
   "stable": {
    "version": [
@@ -92926,26 +93154,6 @@
    "sha256": "1y3q1k195wp2kgp00a1y34i20zm80wdv2kxigh6gbn2r6qzkqrar"
   }
  },
- {
-  "ename": "pyenv-mode-auto",
-  "commit": "f3fcb707356bd16fd0b573c176023534cd69d0d7",
-  "sha256": "1l7h4fas1vshkh4skxzpw7v2a11s1hwnb20n6a81yh701pbikqnd",
-  "fetcher": "github",
-  "repo": "ssbb/pyenv-mode-auto",
-  "unstable": {
-   "version": [
-    20180620,
-    1252
-   ],
-   "deps": [
-    "f",
-    "pyenv-mode",
-    "s"
-   ],
-   "commit": "347b94cd5ad22e33cc41be661c102d4548767858",
-   "sha256": "1gz7145jnjcky1751pqrlhh3pq02ybsmz49ngx4ip2589nry7iyv"
-  }
- },
  {
   "ename": "pygen",
   "commit": "e761724e52de6fa4d92950751953645dd439d340",
@@ -93010,15 +93218,15 @@
   "repo": "tumashu/pyim",
   "unstable": {
    "version": [
-    20220709,
-    519
+    20220724,
+    1211
    ],
    "deps": [
     "async",
     "xr"
    ],
-   "commit": "3d9d16b578a1136ef344b61db5f0d55cefcf4164",
-   "sha256": "032an8d6mr67q4xip9x6imw7ljslnck8s1mx44gxdrz94zi2rk4h"
+   "commit": "4d6323389665c0c30e737143832d17feb71e9199",
+   "sha256": "0krsa8ch14f84i4ckizrg3q3i2lciq05l1fxjk4y7jfdmdys5svg"
   },
   "stable": {
    "version": [
@@ -93178,11 +93386,11 @@
   "repo": "it-is-wednesday/pyinspect.el",
   "unstable": {
    "version": [
-    20211102,
-    1415
+    20220805,
+    918
    ],
-   "commit": "36cf624236c8b4cce852dd52b64d058d4d4a32fd",
-   "sha256": "0g2k9fgjvcq2jc3j2k2x2v1vghaf0hyarzvdby5vzycsp7jlzcjm"
+   "commit": "df5959e699157d757c16ce11efdf3045a5b58d23",
+   "sha256": "15xbs4g5agp700ajqrfcz6fgmridj55v8hhg1jmhqn1aacvh6zas"
   }
  },
  {
@@ -93196,17 +93404,17 @@
     20210411,
     1931
    ],
-   "commit": "40c9e66e4756e76318469f1484602ca92d505d3f",
-   "sha256": "1pg5xr14kskkfl9qmvzdwgd4lr2njzv9ai9f22faw4xs2kkqfr7l"
+   "commit": "50f369047078810311f11c7d8cc2ad98fad7ea67",
+   "sha256": "1mpdn680jrg783857xdrcrvjc6hcw502b92jqf8hfywa12qcylm8"
   },
   "stable": {
    "version": [
     2,
     14,
-    4
+    5
    ],
-   "commit": "bf29a5520e8d0e432ca715e0614a62052b3809e2",
-   "sha256": "05vfjxb5gbc1wwarqmbm55kbqp5623xwk47ny5xh5ng8qchw9drn"
+   "commit": "566ffca72a1a08c9e7ec14383c4710d64165c592",
+   "sha256": "0ljfvyzr2i07pi7m19kbshlc3cfnwr53mjhcpydaa0w8bak4cc95"
   }
  },
  {
@@ -93496,8 +93704,8 @@
    "deps": [
     "reformatter"
    ],
-   "commit": "339814df22b87eebca02137e581f65d6283fce97",
-   "sha256": "094nqaf60cw3kch2hka5jbbrc5b6v3z6np98w3y6690yxwx7wmz4"
+   "commit": "8b4948b7fcad90fc9b72f69f4653260bd21f62c3",
+   "sha256": "1s9f1yvgnls3pscq9yzjzq7awx4cia7d200280cznq57bfrx2zdf"
   },
   "stable": {
    "version": [
@@ -93544,11 +93752,11 @@
   "repo": "python-mode-devs/python-mode",
   "unstable": {
    "version": [
-    20220709,
-    1619
+    20220726,
+    1741
    ],
-   "commit": "cf4c7be22343032e00c7bcf24071aba63ad14f01",
-   "sha256": "0w33wl6chl02kgr427c8rxcgdyfa6agm7fh8926grc29hzcjjhzd"
+   "commit": "23f8f55d3e5ce34b19f74c78928a43914df38696",
+   "sha256": "1ar1x8k3pl05zffbz6aj239j22523vgxiiikdxj5515w0rddk06k"
   },
   "stable": {
    "version": [
@@ -93568,8 +93776,8 @@
   "repo": "wbolster/emacs-python-pytest",
   "unstable": {
    "version": [
-    20220714,
-    1951
+    20220720,
+    1918
    ],
    "deps": [
     "dash",
@@ -93577,8 +93785,8 @@
     "s",
     "transient"
    ],
-   "commit": "d031fa91e21bb2112635ef048955ef44e23695a8",
-   "sha256": "1i08xfbwfig3lshkww6k7c5vf2qcapipcmpb2x66jkwdq0n97g0n"
+   "commit": "9bf8db38bf18feb0484931877210cecfaa96bfc6",
+   "sha256": "09mk486fp5brw67aa4w9jyrq6g6i7ssd3y2mprhy5953q3w5s8fk"
   },
   "stable": {
    "version": [
@@ -93666,15 +93874,15 @@
   "repo": "pythonic-emacs/pythonic",
   "unstable": {
    "version": [
-    20210122,
-    1247
+    20220723,
+    1741
    ],
    "deps": [
     "f",
     "s"
    ],
-   "commit": "fe75bc17baae314bf8f5e0b12aad3fccfc6c5397",
-   "sha256": "1g5mfn37d01259s2xii2d41027xpif4czxipq4sa7d6sfyq50h7h"
+   "commit": "c18a5bd8cb2ba59014b6b29b5bf1903bd2476a07",
+   "sha256": "11fps8ah3xmacfd9bglq8yaafzh37i1qpiyhfdphhsy0jqy990wz"
   },
   "stable": {
    "version": [
@@ -93854,8 +94062,8 @@
   "repo": "quarto-dev/quarto-emacs",
   "unstable": {
    "version": [
-    20220602,
-    1714
+    20220802,
+    2041
    ],
    "deps": [
     "markdown-mode",
@@ -93863,8 +94071,8 @@
     "polymode",
     "request"
    ],
-   "commit": "3cf4546a01766775d56b92e1c974c850ec35d5a9",
-   "sha256": "0r2f4m5vqxhb6jpkciywj86mxvw9zw5wxpmh56d1znids4jyypxz"
+   "commit": "769a4ec178f8ad3e0c87b1ee23e64616ee161b02",
+   "sha256": "1xi47d32mlpi80ylg9wj50amxiysbmigzpvf4xwivl181yn7cikl"
   }
  },
  {
@@ -93898,11 +94106,11 @@
   "repo": "quelpa/quelpa",
   "unstable": {
    "version": [
-    20211228,
-    248
+    20220730,
+    230
    ],
-   "commit": "54fc5b951f103fadba25dde38274964737815883",
-   "sha256": "0ckbl69d4xk64gzvy2mmgqa9v3z76nm673k3an937gnnh0l4xssx"
+   "commit": "59bd9bf760f2fdf70c81c220f2875dbee0c29d5c",
+   "sha256": "1lv8q6rs61qijrfj40fwy89gyhf9dgbp44z3p6clbhlq9kqf55jw"
   },
   "stable": {
    "version": [
@@ -94226,11 +94434,11 @@
   "repo": "greghendershott/racket-mode",
   "unstable": {
    "version": [
-    20220705,
-    1452
+    20220809,
+    1724
    ],
-   "commit": "9dae07533f0fde32c12af5260055a2c3cc199312",
-   "sha256": "1wbrxfmagp1v7wyhhwiv6yplw8bnpyjzs4bd7nqgsvvjgf3lk2h4"
+   "commit": "194fe14888fb653219ed6e605377884673fb6308",
+   "sha256": "1simri1lrg32qpxhzpxgj7g6zms6j5l442pdk9yf95x6fxxwc24i"
   }
  },
  {
@@ -94913,6 +95121,21 @@
    "sha256": "1mbnyp2xknymfs2nrcw572plrwxgjacrysxaf5szr75vn2vh11nl"
   }
  },
+ {
+  "ename": "readable-numbers",
+  "commit": "2e26cb5c394b0114985fb2ae5cc807733428b894",
+  "sha256": "1hhqly2f5jr4xk1x6pd26w9m2qznwklkjygval5kdrjwbhbx2ylp",
+  "fetcher": "github",
+  "repo": "Titan-C/cardano.el",
+  "unstable": {
+   "version": [
+    20220711,
+    911
+   ],
+   "commit": "40d04a0baf5c3d1087b18cc03595c573a1b5891d",
+   "sha256": "1z2kvv5im24h7hqmz2yhpar6d6cp4hzhzk6kxgrdrwgywpaf0bdx"
+  }
+ },
  {
   "ename": "readline-complete",
   "commit": "0cf3b56dae7669b34df9d2abe2d78164cbf064c9",
@@ -95420,11 +95643,11 @@
   "url": "https://codeberg.org/ideasman42/emacs-recomplete.git",
   "unstable": {
    "version": [
-    20220708,
-    211
+    20220731,
+    2328
    ],
-   "commit": "541e98dad23c019b62af37cf4971ed17226c8713",
-   "sha256": "02mc088551sj5iyd41ra3vfp6a5m9j22yg44w5axa9539klv0i98"
+   "commit": "3ed522a234bced2d2ba1d069fd00e715359ac29a",
+   "sha256": "18195hq4m5mk95k72q6m4hrircvh29v47w2qv47pw0gplpx0fa47"
   }
  },
  {
@@ -96038,11 +96261,11 @@
   "repo": "karthink/repeat-help",
   "unstable": {
    "version": [
-    20220706,
-    1225
+    20220718,
+    1742
    ],
-   "commit": "47fd9041bfb33af6a24a49db37e174c96b7f8fe4",
-   "sha256": "168g6av6llbyns2x4i8djv8x4h6k0391l8cmnxm4b4c2mw53qfn5"
+   "commit": "bdc21d9a8846b4adf63dd9317860666da5ade478",
+   "sha256": "1bvgq9amnawyv3k1vbalvlfw2r2z1yqilwllcsanlrdcz95awcv2"
   }
  },
  {
@@ -96624,17 +96847,20 @@
    "deps": [
     "seq"
    ],
-   "commit": "50b8376f152916bc200635a112db9439bc3cc9b5",
-   "sha256": "12lk6k0jwz3y9bjyxyl14g8qys4zcacb80mkc0hgz0bb7797hp3z"
+   "commit": "41f47d5ccab77d42cc2e1a89a09d0dc2410e9eb4",
+   "sha256": "1h4gpyqir0kqf6a7ni8dbqwd4mr33imay0fmprrpfpfqxj0lj7c1"
   },
   "stable": {
    "version": [
     0,
     0,
-    7
+    8
    ],
-   "commit": "90add9a1f8c4a3c78029d38087ff4d22fe5372d3",
-   "sha256": "05k2zp2hldzq5h6nl8gx79dd8lvfn507ad4x3naichdqgn2013nn"
+   "deps": [
+    "seq"
+   ],
+   "commit": "41f47d5ccab77d42cc2e1a89a09d0dc2410e9eb4",
+   "sha256": "1h4gpyqir0kqf6a7ni8dbqwd4mr33imay0fmprrpfpfqxj0lj7c1"
   }
  },
  {
@@ -96668,11 +96894,11 @@
   "url": "https://codeberg.org/ideasman42/emacs-revert-buffer-all.git",
   "unstable": {
    "version": [
-    20220710,
-    706
+    20220731,
+    2351
    ],
-   "commit": "7fe7fd335542e76c5099e51b17ea29614482faa1",
-   "sha256": "1a0xvk3cwfy0j09nbrhmpijjnpimaz1dpld9ny7ldypy6hlwjlhy"
+   "commit": "c07996fcf3e8f7ee156055327522586f32582ce1",
+   "sha256": "16288519g1q07rkg8j3kmxv6lssjl04kw7ni4mj44jfgzimm6vn6"
   }
  },
  {
@@ -96683,11 +96909,11 @@
   "repo": "kmuto/review-el",
   "unstable": {
    "version": [
-    20220215,
-    842
+    20220809,
+    1250
    ],
-   "commit": "f08ef20d9ff4f03a00a8c24dae9ce416da0d9d1c",
-   "sha256": "0wyjh9ymj62rlvvhahcqy48xjw768x6pkvhrwp8sp8pyb64ghkj3"
+   "commit": "d0ec3357ae80e745e3a2b00012dd577e276b88d0",
+   "sha256": "13lcwhy47p4d6fk6x0xh726q8ka5l41hzqri00rbdafz0dzflbj4"
   }
  },
  {
@@ -96764,6 +96990,30 @@
    "sha256": "1nxzplpk5cf6hhr2v85bmg68i6am96shi2zq7m83fs96bilhwsp5"
   }
  },
+ {
+  "ename": "rgb",
+  "commit": "a6207f5129ffd2bedbc83aa8a41d83fe4f6e41be",
+  "sha256": "0ff7wmcmcqbr7n7z5xm15a1x67c6ifacx8fcbhx97hvlgsxgi9qx",
+  "fetcher": "gitlab",
+  "repo": "cwpitts/rgb.el",
+  "unstable": {
+   "version": [
+    20220717,
+    1940
+   ],
+   "commit": "c83388c134e5ed207170b97cf55eb69cec1d2857",
+   "sha256": "1zq4nnp3yqv46129kazm76bvdqvjjhlrfg95bkdxvkd7qrdjc9a3"
+  },
+  "stable": {
+   "version": [
+    2,
+    0,
+    0
+   ],
+   "commit": "4aab5a5be16b69b47ef5e67d02782df5e41dbd7b",
+   "sha256": "1zq4nnp3yqv46129kazm76bvdqvjjhlrfg95bkdxvkd7qrdjc9a3"
+  }
+ },
  {
   "ename": "rhq",
   "commit": "7538e3b243c20552f73d9a3c7524f0a106a62cb7",
@@ -97144,11 +97394,11 @@
   "repo": "jgkamat/rmsbolt",
   "unstable": {
    "version": [
-    20220526,
-    1719
+    20220729,
+    1809
    ],
-   "commit": "9c56c62993b9644a3c8bf6fc0a3a6599c0956707",
-   "sha256": "035cbj2ppxrjx8fdyjq3w7zjznzljxkcnr5pg61xw2vigd9mcjva"
+   "commit": "f3c56ba6949934758e79a371eb5a29d8e832a828",
+   "sha256": "0xv7f0hsnjm3zcqqsvmrihh5ik59n16pjd0a1vcbabamcd59yq37"
   }
  },
  {
@@ -97159,14 +97409,14 @@
   "repo": "dgutov/robe",
   "unstable": {
    "version": [
-    20211208,
-    205
+    20220731,
+    2016
    ],
    "deps": [
     "inf-ruby"
    ],
-   "commit": "11207bd549a5a78e3a4d70265c3715990dcdab71",
-   "sha256": "0hcyvvv4y78fmwprlxgmpzb81lzip9y1hjskmv8x7l0q1a6a3dsz"
+   "commit": "993ae13791ba882076b644b0c8054b6e89e22dad",
+   "sha256": "1a4sdhrmaswi5h5wwqabiyqfz6lfgn0iq68j6qrbn1lwdmcf71d2"
   },
   "stable": {
    "version": [
@@ -97181,6 +97431,30 @@
    "sha256": "1xbj7wi389n6pxfvxrakvhylkdlqg8ll9ad2zmxggcchygwah6nl"
   }
  },
+ {
+  "ename": "robot-log",
+  "commit": "8d2581ed84fec78ad68cfaa91f34f7a56427e9e7",
+  "sha256": "0v01fxhkmwxr4j6q6qd15acfzdhpb4c0x49s7dbcqiy2xc9nawin",
+  "fetcher": "git",
+  "url": "https://git.sr.ht/~apteryx/emacs-robot-log",
+  "unstable": {
+   "version": [
+    20220719,
+    1301
+   ],
+   "commit": "26da47597aa97be9649cb60f4da6d94d47d0c0ac",
+   "sha256": "1l9yxryrhvylh2x17cczd8v8978w1nv8173d4l9hv0cr26kp5b68"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    4
+   ],
+   "commit": "26da47597aa97be9649cb60f4da6d94d47d0c0ac",
+   "sha256": "1l9yxryrhvylh2x17cczd8v8978w1nv8173d4l9hv0cr26kp5b68"
+  }
+ },
  {
   "ename": "robot-mode",
   "commit": "51cc7ea77a8f782ff5f1fb2415c337abb805e410",
@@ -97384,15 +97658,15 @@
   "repo": "pezra/rspec-mode",
   "unstable": {
    "version": [
-    20220622,
-    909
+    20220809,
+    150
    ],
    "deps": [
     "cl-lib",
     "ruby-mode"
    ],
-   "commit": "778c76a6a4bd93faf137d5ca47e7823e1665051c",
-   "sha256": "0gpw0yf1rc65qv2n51fwjms0ihbhsbdy5akwh69hcq7wmrlr75fj"
+   "commit": "484f0bab468674852aaf3e0ad0c3b3d4335d4316",
+   "sha256": "15skhq2skmwmp0z7zq1z2lb0s67bgxaigf068c7s6giz4k4zgxal"
   },
   "stable": {
    "version": [
@@ -97890,8 +98164,8 @@
   "repo": "semenInRussia/emacs-run-command-recipes",
   "unstable": {
    "version": [
-    20220604,
-    1330
+    20220801,
+    1851
    ],
    "deps": [
     "dash",
@@ -97900,8 +98174,8 @@
     "run-command",
     "s"
    ],
-   "commit": "6cff6fff2c3ac23384d044a9c64d0e4b80721d4c",
-   "sha256": "1bg1ha4mlbxr13w3v7xkbdi9mqp3amljikbnkfcc5wijx572c396"
+   "commit": "4e7846ea4174fa6f56f5c1173e72fc9743812245",
+   "sha256": "11pq39zmr1ihwg5rkdkgvb2j304fsi1md450s4dirhzjqd4lbn1b"
   }
  },
  {
@@ -98644,16 +98918,16 @@
   "repo": "teeann/scholar-import",
   "unstable": {
    "version": [
-    20220504,
-    1101
+    20220730,
+    431
    ],
    "deps": [
     "org",
     "request",
     "s"
    ],
-   "commit": "cd0b42e5026426af2bfad57b692760bcb5d05dbb",
-   "sha256": "1kda2yrpm2c8c8p9lg183hf8limc4b2ay5gdssfhc7r29nvvagpv"
+   "commit": "7cb04af45f1ed1db30d6e7788803e578c641b3b6",
+   "sha256": "00v9zl25vs71qsjxq54rcyj10b6m8nxvzfy8x6anxmis0r5g4f8k"
   }
  },
  {
@@ -98768,10 +99042,10 @@
  },
  {
   "ename": "scratch",
-  "commit": "b46813f928eadfa08a1d4bf94ceeb96dbc2a7c72",
-  "sha256": "1an30pr64fz13s6lghlcb36b7hn3961vv0yipfp9s140ccygdvh7",
-  "fetcher": "github",
-  "repo": "ieure/scratch-el",
+  "commit": "5948edd0bbc5635dfa309dee6585142ebea4b191",
+  "sha256": "0hlsbm0xn1dr9hs7dcq0ingx66crx5blyz0cfx8hwwhp42aqwbnv",
+  "fetcher": "git",
+  "url": "https://codeberg.org/emacs-weirdware/scratch",
   "unstable": {
    "version": [
     20220319,
@@ -99466,15 +99740,15 @@
   "repo": "wanderlust/semi",
   "unstable": {
    "version": [
-    20220503,
-    1449
+    20220720,
+    1346
    ],
    "deps": [
     "apel",
     "flim"
    ],
-   "commit": "b1c245b81715b0430f7593cee2339e6264104f3d",
-   "sha256": "1s1qvhxklzhmq9h62cn95iaxacvmp7c2hn6jh9bhymx4x9afqagh"
+   "commit": "ac3e726ca94ed245c25881ec8d7177d0d834ea6a",
+   "sha256": "1bg07y6svvg1mmlr455x3j1anjp3wbv27s6b2inp294rbwprm41n"
   }
  },
  {
@@ -99618,15 +99892,15 @@
   "repo": "twlz0ne/separedit.el",
   "unstable": {
    "version": [
-    20220501,
-    1539
+    20220715,
+    2343
    ],
    "deps": [
     "dash",
     "edit-indirect"
    ],
-   "commit": "454c9a3561acca3d57cce6ddb356f686b3d8cbee",
-   "sha256": "0i7d4cig64lz27vq8rf6kqnpm5k7shzj34d6pg56pphf0xs26zyk"
+   "commit": "9af0c1f417c460352f77de88b5b4432d6b955858",
+   "sha256": "1hy5z965hs06pbwsg9blvrqmkdcp4iv1y9l9zy5wxd9ii65cfr8w"
   },
   "stable": {
    "version": [
@@ -99695,15 +99969,15 @@
   "repo": "MaximeWack/seriestracker",
   "unstable": {
    "version": [
-    20220704,
-    1713
+    20220731,
+    2330
    ],
    "deps": [
     "dash",
     "transient"
    ],
-   "commit": "ce8b86a9eee175de513d00ce3e1aa754adbf5c8a",
-   "sha256": "1324lz9xibxfiridfkkfdb01dp51sm3rva5hq63wd72z0ai51ilr"
+   "commit": "1b4fe12d2fff15e3646a2d7cbe528ad1f95c4f19",
+   "sha256": "1ib5vxsm292b0ivp3bwm638qshcf6gr8gs24pywm7mimy8y1nplc"
   }
  },
  {
@@ -100059,8 +100333,8 @@
     20210512,
     1625
    ],
-   "commit": "dbcef650b906fec62608d5e4e3075bf251e675e1",
-   "sha256": "0qnqp06vb2ikkwy0p10x3s7mil6c948w42mx4c72cdz36m116zc0"
+   "commit": "bcdce40b906c848727dbb55176262a9f03f8abb4",
+   "sha256": "1v9gvl2d5sy7crhmpryrpb8zyf4ib7386rf60b1n8lbvvrbna4v0"
   }
  },
  {
@@ -100176,10 +100450,10 @@
  },
  {
   "ename": "shell-here",
-  "commit": "88df6e04614547a59aefbeae88c301f3b8394039",
-  "sha256": "0csi70v89bqdpbsizji6c5z0jmkx4x4vk1zfclkpap4dalmxxcsh",
-  "fetcher": "github",
-  "repo": "ieure/shell-here",
+  "commit": "13942be7200938f70a38044da64dfd78499de27f",
+  "sha256": "0dymv34gqlnamxpq9y8mhszqkbh3rq2x9wrhbslkx7828lawsnmh",
+  "fetcher": "git",
+  "url": "https://codeberg.org/emacs-weirdware/shell-here",
   "unstable": {
    "version": [
     20220102,
@@ -100315,8 +100589,8 @@
     20220629,
     817
    ],
-   "commit": "3f051e42288ddfe4cd7cd0ee62efad90227de24b",
-   "sha256": "1v0p8f5m1i3sm15q4mi687wk9gx5bv8yx38n15ap36vwkrybxzad"
+   "commit": "173e4d632c94af6670869729c09bfb8ba484d257",
+   "sha256": "1934mh3kngpnxg12akpr10fb9x7j27f7v5jlxifa2w3iyxqckry6"
   },
   "stable": {
    "version": [
@@ -100429,20 +100703,20 @@
   "repo": "redguardtoo/shenshou",
   "unstable": {
    "version": [
-    20220709,
-    654
+    20220808,
+    604
    ],
-   "commit": "f3f991f9773283f3834e8518eb6910aa29e88f9e",
-   "sha256": "0gmih585vb1qlcz152gkx8q9xdfjg456w43d4bd0q363ysqjfd70"
+   "commit": "25903d642e81f33abea84573979af2a373f5b5b0",
+   "sha256": "197gs31nb8aa47q1jv6zfrrbbi09n4kbjsdlvi7zviy6xi2723c7"
   },
   "stable": {
    "version": [
     0,
     0,
-    5
+    9
    ],
-   "commit": "f3f991f9773283f3834e8518eb6910aa29e88f9e",
-   "sha256": "0gmih585vb1qlcz152gkx8q9xdfjg456w43d4bd0q363ysqjfd70"
+   "commit": "25903d642e81f33abea84573979af2a373f5b5b0",
+   "sha256": "197gs31nb8aa47q1jv6zfrrbbi09n4kbjsdlvi7zviy6xi2723c7"
   }
  },
  {
@@ -100524,11 +100798,11 @@
   "repo": "emacs-w3m/emacs-w3m",
   "unstable": {
    "version": [
-    20220707,
-    40
+    20220809,
+    115
    ],
-   "commit": "e3ca74f62602e69af5ff3271bd98977bd490e9de",
-   "sha256": "0jznj2zh2bb32sy7cgwkb8sy4x9w63y8f929nq6271s6ljg8akc2"
+   "commit": "a8e2e5c7b7576afd7b097b40c6ca39e5717f97a5",
+   "sha256": "0vqq69jkx11d8m9g9v2m4zvpq3khkdhvgzvpcszvic4fvaa65jpc"
   }
  },
  {
@@ -100992,11 +101266,11 @@
   "repo": "emacs-sideline/sideline",
   "unstable": {
    "version": [
-    20220706,
-    720
+    20220806,
+    401
    ],
-   "commit": "32c2c9f8d752073c2b637ea8f0b4473804339f64",
-   "sha256": "1n1diyz95d0g1gq0yzf86a94fcgsqvh834ww7pblgq1yk7ld9hzd"
+   "commit": "3e1889daa10ea6950b130e29991296d150fd9679",
+   "sha256": "0579qmb3sspk438v2qrp3gkfn0cwydp3x7s3lvya7lfs4ywmqcpv"
   },
   "stable": {
    "version": [
@@ -101008,6 +101282,38 @@
    "sha256": "1rnzyhkqbihp8j0g8nfg1wdzvyldks162wapr48lis74xjzzavdk"
   }
  },
+ {
+  "ename": "sideline-blame",
+  "commit": "d77ea6e08a13021e42ee7013f01dedbb6fa7945d",
+  "sha256": "1kq5x6l2x09hjgk0mgi7zfgqg2gkgcpak37g2j3y9324468ca8a9",
+  "fetcher": "github",
+  "repo": "emacs-sideline/sideline-blame",
+  "unstable": {
+   "version": [
+    20220629,
+    801
+   ],
+   "deps": [
+    "sideline",
+    "vc-msg"
+   ],
+   "commit": "574592a8ecc171112d4ac2575f9cac51ff5eb184",
+   "sha256": "08msa23fgwhfwnyl8dmakv32qa8fkzqfspcgc0bliqrxh6dpcjr5"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    0
+   ],
+   "deps": [
+    "sideline",
+    "vc-msg"
+   ],
+   "commit": "c3721eeb01cea8acc520c60b9c0a802c39114c6e",
+   "sha256": "1rbb7sazdrp3ixvr5plby8i033j34ww52f6igljvzyclpv8w9rqi"
+  }
+ },
  {
   "ename": "sideline-flycheck",
   "commit": "3aad0e0d246dca4166dd273219f8223153561e9f",
@@ -101041,6 +101347,74 @@
    "sha256": "1lrjrp47h2crj7df4npvwpmd53amz37z37byp13nczxcq1yzw806"
   }
  },
+ {
+  "ename": "sideline-flymake",
+  "commit": "929f2a0947487db761cee10f420d23a482bc0cb1",
+  "sha256": "1p1yzxkznrr19hl0bky1l4zx13nvxcrvm4dchrgzc11w19kpimrk",
+  "fetcher": "github",
+  "repo": "emacs-sideline/sideline-flymake",
+  "unstable": {
+   "version": [
+    20220629,
+    802
+   ],
+   "deps": [
+    "sideline"
+   ],
+   "commit": "a6c6e9e4e64a12040adadaf351f3e83a0e2954e6",
+   "sha256": "1gf0jfs4gnvp2n4d1nix84sqr3a8np0hf05f1prhk0z2sr4ils8k"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    0
+   ],
+   "deps": [
+    "sideline"
+   ],
+   "commit": "97d6922b3101eb97fdca4c5516d3dc4c4ccd75a5",
+   "sha256": "11cy2yxdsjxa5np6hh6vk9rc8mfghsly1j7q28l8zz4990w2g27a"
+  }
+ },
+ {
+  "ename": "sideline-lsp",
+  "commit": "944b211053299e32737051e69e9e5685d1648379",
+  "sha256": "0zzwnnm7hhw4rvans71s3bhbyqp21sbmpdf1c42mk2kmvb2ik5z1",
+  "fetcher": "github",
+  "repo": "emacs-sideline/sideline-lsp",
+  "unstable": {
+   "version": [
+    20220629,
+    757
+   ],
+   "deps": [
+    "dash",
+    "ht",
+    "lsp-mode",
+    "s",
+    "sideline"
+   ],
+   "commit": "b340c1e9a6d26ad4b3afe6aa660d62e8cebd66c8",
+   "sha256": "00y2jsvk0a1jjp0jw6r49pqmcbmrgrsrrhjkxvh13765i89x3fck"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    0
+   ],
+   "deps": [
+    "dash",
+    "ht",
+    "lsp-mode",
+    "s",
+    "sideline"
+   ],
+   "commit": "afe8995e27a71b0e7355c40cbd3137ca26939dfc",
+   "sha256": "0623g071fv4zg31g90vrmkmgvz16788qavizgdp8y1wavi0gy8qx"
+  }
+ },
  {
   "ename": "sift",
   "commit": "855ea20024b606314f8590129259747cac0bcc97",
@@ -101447,14 +101821,14 @@
   "repo": "laishulu/emacs-smart-input-source",
   "unstable": {
    "version": [
-    20220628,
-    1545
+    20220721,
+    1600
    ],
    "deps": [
     "terminal-focus-reporting"
    ],
-   "commit": "be84587cfc443aacfde728f290a2cd6ea690da29",
-   "sha256": "18jwg0amk6lsj7xj7kh173wc2kqqj6ax9xr6rf6iai2z9yyn9im5"
+   "commit": "d7a415b00bb1ddcf940d82afdd01e8b793d5466b",
+   "sha256": "1vj1yr6likmsapr6nrkbr3sf2bk9w16jxa8hra0328b3q8afh21f"
   }
  },
  {
@@ -101942,8 +102316,8 @@
     20180831,
     459
    ],
-   "commit": "b93ad77f9fc1d14e080d7d64864fc9cb222248b6",
-   "sha256": "1s4yk6w9fqf6hmimjcq8r7b54v7f2hz3isihiaidj3sv5zclhflw"
+   "commit": "b89b4fbddb4b6b95fcc7301ec543ea535b2cc4d7",
+   "sha256": "06gr15dlz910azxzlwwbqimy2pvpncw2p3iixm6r4kbb41ycpn87"
   }
  },
  {
@@ -103945,11 +104319,11 @@
   "repo": "condy0919/spdx.el",
   "unstable": {
    "version": [
-    20220715,
-    157
+    20220803,
+    148
    ],
-   "commit": "052b0c908ccb387f50ab8a80befa6a1443ba5b70",
-   "sha256": "0ddxsggg5i4ncr40wxlqlsn1x0390l7lqj61hy55pk64c0pzrz2q"
+   "commit": "cefebe6215b4065827553f2e0cb87c31c5893e5e",
+   "sha256": "060nbh6bq55d1vv0ln67kdp6am7fad6i6zpjvfdf5252gsz63lds"
   }
  },
  {
@@ -103996,20 +104370,17 @@
  },
  {
   "ename": "speed-type",
-  "commit": "d6c33b5bd15875baea0fd2f24ee8ec9414a6f7aa",
-  "sha256": "0lsbi3b6v7fiwpvydgwcqx3y5i7bysfjammly22qpz3kcjmlvi06",
+  "commit": "859938e040ad9ec57aa851e06435fc1a492608f7",
+  "sha256": "0rqq13604v7qxnwwybdfh1jv43biydyabpqsmb5vblb8vlfdrwfd",
   "fetcher": "github",
-  "repo": "parkouss/speed-type",
+  "repo": "dakra/speed-type",
   "unstable": {
    "version": [
-    20191204,
-    1107
-   ],
-   "deps": [
-    "cl-lib"
+    20220809,
+    1119
    ],
-   "commit": "5ef695f7159aa1f20c7c9e55f0c39bcdacce8d21",
-   "sha256": "17xh7f1ps6bfs55a08d0jjma2hs117fv4j90w4xif0n2h49m4pjp"
+   "commit": "e2fda90683945d9fff9f5b48ee080eebe3994fb9",
+   "sha256": "0cngw8v8n7byskiyyjq2lxz95kz34xr5gb5z8m42rwk780mn6hz2"
   },
   "stable": {
    "version": [
@@ -104076,11 +104447,11 @@
   "url": "https://codeberg.org/ideasman42/emacs-spell-fu.git",
   "unstable": {
    "version": [
-    20220710,
-    1038
+    20220802,
+    1151
    ],
-   "commit": "dd35cffc34d2d3714865a5b1194edd242d8d50bf",
-   "sha256": "19j24y5i6xllfbca3z7223xxk9fy9avgfway5wi2x9ncxj1vgjbf"
+   "commit": "bfd017fd1985418a1b101c1e497510ce24bb0348",
+   "sha256": "1gv2596kq06x90cscc5bhwsisrm3pipiwh5gmq11j28dj0mih3pf"
   }
  },
  {
@@ -104400,6 +104771,30 @@
    "sha256": "1j77h761vf74y9sfjpidgaznail95hsg9akjs55sz1xiyy7hkgyw"
   }
  },
+ {
+  "ename": "sq",
+  "commit": "fabbef64cedf120781b7ab4866956512bb439f30",
+  "sha256": "12n4di8rb24h6cks4ncplks8a8xyla2spbwqc75gn3ivvh1kkyx7",
+  "fetcher": "gitlab",
+  "repo": "sequoia-pgp/sqel",
+  "unstable": {
+   "version": [
+    20220717,
+    2039
+   ],
+   "commit": "bb0d1756bb9c62bb999fa21e15949e28650c663e",
+   "sha256": "1ih91f58spn1225x6a8mlpikxqg2ga4xbln6aalrcjk6pk84s69d"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    2
+   ],
+   "commit": "bb0d1756bb9c62bb999fa21e15949e28650c663e",
+   "sha256": "1ih91f58spn1225x6a8mlpikxqg2ga4xbln6aalrcjk6pk84s69d"
+  }
+ },
  {
   "ename": "sql-clickhouse",
   "commit": "cdd1f8002636bf02c7a3d3d0a075758972eaf228",
@@ -104660,11 +105055,11 @@
   "repo": "srfi-explorations/emacs-srfi",
   "unstable": {
    "version": [
-    20220526,
-    2233
+    20220724,
+    11
    ],
-   "commit": "3e5fbaef46126634c58d0f39be4bc522c05de1f9",
-   "sha256": "1wahhk2fssjasiz691pkh61qd6x8dbabv4vrwzvc32r9vy8xpyg5"
+   "commit": "10c36b101cadfdded4d7b78d920fc2919a7d674e",
+   "sha256": "0y2rc30k1dn4w3s2s75789f33vn6r9v1g2i7agkihjyp4sc4zmsa"
   },
   "stable": {
    "version": [
@@ -104726,10 +105121,10 @@
  },
  {
   "ename": "ssh",
-  "commit": "855ea20024b606314f8590129259747cac0bcc97",
-  "sha256": "1wlzagcg2fxqcbpd3z02wsil2n224kzmhcd54df80jypgq5fa6k3",
-  "fetcher": "github",
-  "repo": "ieure/ssh-el",
+  "commit": "c02f4a8dc51ffa240cef1e9b5395c2e80214fab2",
+  "sha256": "09p8cn7594ap99i1sqg57xlz6981nml7gk4ch9n49zms1pb3njp0",
+  "fetcher": "git",
+  "url": "https://codeberg.org/emacs-weirdware-abandoned/ssh",
   "unstable": {
    "version": [
     20120904,
@@ -104815,34 +105210,14 @@
   "repo": "death/ssh-tunnels",
   "unstable": {
    "version": [
-    20220606,
-    1229
+    20220721,
+    1242
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "191013b83f3ec3214394a1ed698c4cf38e4d9047",
-   "sha256": "0l50d8vkfc5hv1j5j807a398ghv4ap19mpiv75c8l5k1mbrysald"
-  }
- },
- {
-  "ename": "stack-mode",
-  "commit": "1328a676140e4b8d01af126c4043bcfa8d1b2a8c",
-  "sha256": "0s0m2lj40php7bc2i3fy9ikd5rmx4v7zbxfkp9vadmlc5s7w25gf",
-  "fetcher": "github",
-  "repo": "commercialhaskell/stack-ide",
-  "unstable": {
-   "version": [
-    20150923,
-    1523
-   ],
-   "deps": [
-    "cl-lib",
-    "flycheck",
-    "haskell-mode"
-   ],
-   "commit": "f3481e239dde9817152ec00e32bfc3ebf5aaf2cb",
-   "sha256": "1f2dxlc3dsf9ay417h1l43fxjkrb0a4gg96zd3asx9v2alpzgcim"
+   "commit": "5010d779edef33f869065231b99d74723c9c7eaf",
+   "sha256": "15pwgc9s7f5fjmx2savjrpwr6qcpp0s9iy0y10abpy63np4krc62"
   }
  },
  {
@@ -105118,8 +105493,8 @@
     20200606,
     1308
    ],
-   "commit": "9ce680a52bd90ce9bac568a6a182b1b3c00577e5",
-   "sha256": "0ab9ri7bdhq0w0hn7ady3xf5rvsvni3j1l9lr6y3nqf6kfrbhzhf"
+   "commit": "1d829904702be42f057e89686cfc07e7051d7b05",
+   "sha256": "1vcbjg0hrndrcs6mmdnynv2ly9cl4gwp3zqbp2av9w95lx8ynqif"
   },
   "stable": {
    "version": [
@@ -105168,11 +105543,11 @@
   "repo": "motform/stimmung-themes",
   "unstable": {
    "version": [
-    20220705,
-    1627
+    20220808,
+    1150
    ],
-   "commit": "d09863f13a1a32906d962e55abd5b13ca7e844a5",
-   "sha256": "15im06zbg87mqgxiqpj70hkki2iqhpdy10nwjcs8kxnrp1vz6vxw"
+   "commit": "9c8391cbc69bb44576b333af5caec84221d7b596",
+   "sha256": "1fwmns83vlbin272zy4nnwbbjlr3zjlh0shb661jlxvbqbi25p9p"
   }
  },
  {
@@ -105673,14 +106048,14 @@
   "repo": "nflath/sudo-edit",
   "unstable": {
    "version": [
-    20210706,
-    534
+    20220801,
+    1317
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "23b78a39053088839f281bc0c3134203d7e04e50",
-   "sha256": "1c8rrrxq8i287a7r1qwrqhfyrl84jfcpnjxiqczwjmc95r510yyz"
+   "commit": "74eb1e6986461baed9a9269566ff838530b4379b",
+   "sha256": "11wbmprz4c1rp66v19qk9yavzbcbvhvv684b31zpgfcpy7hx45w5"
   },
   "stable": {
    "version": [
@@ -105860,18 +106235,19 @@
   "repo": "tlikonen/suomalainen-kalenteri",
   "unstable": {
    "version": [
-    20220101,
-    718
+    20220804,
+    657
    ],
-   "commit": "30103e6c6fa5dcbae70a636b007afdaad2fbcac0",
-   "sha256": "1b4isqymawq3srcgz4qf5ghdq5074iajwqxsb25jky4niki0kgfz"
+   "commit": "8a41d16371ffaface70739ec861709f674b4a94a",
+   "sha256": "0rpkwns05aa4d5ix0ffkh2gzag75dvqb78gqhihq560jb83qhc5z"
   },
   "stable": {
    "version": [
-    2022
+    2022,
+    8
    ],
-   "commit": "30103e6c6fa5dcbae70a636b007afdaad2fbcac0",
-   "sha256": "1b4isqymawq3srcgz4qf5ghdq5074iajwqxsb25jky4niki0kgfz"
+   "commit": "8a41d16371ffaface70739ec861709f674b4a94a",
+   "sha256": "0rpkwns05aa4d5ix0ffkh2gzag75dvqb78gqhihq560jb83qhc5z"
   }
  },
  {
@@ -106496,8 +106872,8 @@
   "repo": "vermiculus/sx.el",
   "unstable": {
    "version": [
-    20191229,
-    1746
+    20220804,
+    1419
    ],
    "deps": [
     "cl-lib",
@@ -106505,8 +106881,8 @@
     "let-alist",
     "markdown-mode"
    ],
-   "commit": "e9d1093c97507a6d7b4f4710ef65200dae725e5f",
-   "sha256": "0m90ddwm8j0y6d1ppqhd2gil1107k202blw6mzm5bdambn4nfqkf"
+   "commit": "c58405f9ff27b9740997ea837a1f6fd173d1edc5",
+   "sha256": "1rybhwzvbd6y8p4gshiaw8i5v8ankav4wc4v1viag2j7ay0ygjxz"
   },
   "stable": {
    "version": [
@@ -107059,11 +107435,11 @@
   "repo": "ajrosen/tab-bar-buffers",
   "unstable": {
    "version": [
-    20220628,
-    45
+    20220722,
+    1937
    ],
-   "commit": "7da11a70ca0aa6287b4f0cd629db0f1b70420938",
-   "sha256": "09j8xdhgdl1vwargf2dn1sdscc6jim26f7fvi46fm7f6xrs3a0zs"
+   "commit": "243a55685a2000a2cbe9d49d04bf9efa8cda210b",
+   "sha256": "1mjz3cz26bfi06iild3rnc35kay9kp0c2b17a2dzsy0hklnm935y"
   }
  },
  {
@@ -107362,6 +107738,21 @@
    "sha256": "01q6c2k9lkz1zpi816b9s99lwrnlf4ni9r0z45jx4fljsy59c0i3"
   }
  },
+ {
+  "ename": "tangonov-theme",
+  "commit": "a9595a5239a1f1003a269e7c7b52804ccb692d30",
+  "sha256": "13dlllb7j03sigydwm3j6p4fh5dp7pi9bywvrarhnxrhh6wmdizv",
+  "fetcher": "github",
+  "repo": "trev-dev/tangonov-theme",
+  "unstable": {
+   "version": [
+    20220808,
+    1727
+   ],
+   "commit": "fdef90a7795549181276d51d679eacb6e8e74e74",
+   "sha256": "09izx2k8kpcck63qpwjpsbb5952zzynsa9cdbh3irmkkck9i3bnp"
+  }
+ },
  {
   "ename": "tangotango-theme",
   "commit": "ebfcfa3ba4ca77443667a9478d59214810cd8cc2",
@@ -107721,11 +108112,11 @@
   "repo": "minad/tempel",
   "unstable": {
    "version": [
-    20220709,
-    816
+    20220804,
+    1453
    ],
-   "commit": "ff9756b0646b1d06443eb4bdc64db443f1aa6c40",
-   "sha256": "0iyh6wxchqg83gpwvg6lz4qy4c2qh25iqjpjm56kif52346a99d2"
+   "commit": "dac7e7bcbda97560532c854888a3d51ac01829ae",
+   "sha256": "06sxz9p86q4hzdwdi0jdnq6gc4chh3kh4c2dbi0wm3fyndbviqwh"
   },
   "stable": {
    "version": [
@@ -108282,10 +108673,10 @@
  },
  {
   "ename": "test-case-mode",
-  "commit": "d2e0bf342713cbdf30cf98d0bbc7476b0abeb7f5",
-  "sha256": "1iba97yvbi5vr7gvc58gq2ah6jg2s7apc9ssq7mdzki823n8z2qi",
-  "fetcher": "github",
-  "repo": "ieure/test-case-mode",
+  "commit": "09745b15620c661a418cf7e997f2a53ef2d7ed53",
+  "sha256": "15i13h4j6w4255aidns668rncjj8abq5jiqqz5wr97kardwwrmb2",
+  "fetcher": "git",
+  "url": "https://codeberg.org/emacs-weirdware-abandoned/test-case-mode",
   "unstable": {
    "version": [
     20130525,
@@ -108764,18 +109155,18 @@
     20200212,
     1903
    ],
-   "commit": "74238342142e0ad93141c9654fea285110223753",
-   "sha256": "0dwinv4jg87vhnlgfy5z1hsgsjlkgsb993221jqah031rsnpkh30"
+   "commit": "8d346673d83b8019c1637e8396ed4635d5c2ddb0",
+   "sha256": "06zhd2v80j6flxiqdavpyq87v8yvnixjv98agpsabh1lrvl4cday"
   },
   "stable": {
    "version": [
     2022,
-    7,
-    11,
+    8,
+    8,
     0
    ],
-   "commit": "a7f17c88d6977bb26e574d0df0dd911002b22975",
-   "sha256": "08fgd03z3kkbl50rqlczs53yzvp3s3z18d39015szgc6riw80z6j"
+   "commit": "68ac4169a6e95bb94540f222cd6b3f9f2ed3f868",
+   "sha256": "1nb9waad0ijgd1ah2d9jipwjplx9mdn61bsxcpvqcpswy326ymad"
   }
  },
  {
@@ -108825,14 +109216,14 @@
   "repo": "tidalcycles/Tidal",
   "unstable": {
    "version": [
-    20210211,
-    1531
+    20220808,
+    1553
    ],
    "deps": [
     "haskell-mode"
    ],
-   "commit": "c9df210748d3a3d00c16c880e901cc03bd9f2362",
-   "sha256": "1j3inr3v1jrl7sp845pxdi9qcsjmz0ifmh18m9wkq8j0nsb27i0y"
+   "commit": "4356f6309a3686cbb5e4d298f265baadb855b945",
+   "sha256": "07syq66z3b4nnxf67zljsvnmmd0im76vd24kw660qcls5fj4k3ps"
   },
   "stable": {
    "version": [
@@ -108865,8 +109256,8 @@
     "s",
     "typescript-mode"
    ],
-   "commit": "96bfc5da11a9b83b32368c38e933a405270652de",
-   "sha256": "1py0z8nrkgh3lzsmgxq62bi2nbdx3c97194frjyb5wl81kh4pbbp"
+   "commit": "4cf6a0d89da7f946565a425a632ee2410a40c7da",
+   "sha256": "1gjchqdrwjpnlkn0zzppx81mgvbnlzyh81dxcad41h6n1xadpbg8"
   },
   "stable": {
    "version": [
@@ -109080,11 +109471,11 @@
   "repo": "aimebertrand/timu-rouge-theme",
   "unstable": {
    "version": [
-    20220525,
-    1239
+    20220717,
+    2158
    ],
-   "commit": "5c6f406bf5815e6b72b09093b651b09c7c6769fc",
-   "sha256": "04wjz4xzbb5ps16bfvwd39ifh7y880g4n1di76kn9mylc445a0kq"
+   "commit": "bbfc8bbba01e5caa9d11628f0bc2276605c75901",
+   "sha256": "0r2647yll9yx9i5i1j2gqr8ammxll5pc367prs9jz8il6nd4irpa"
   },
   "stable": {
    "version": [
@@ -109103,11 +109494,11 @@
   "repo": "aimebertrand/timu-spacegrey-theme",
   "unstable": {
    "version": [
-    20220604,
-    1042
+    20220808,
+    2051
    ],
-   "commit": "1051753f371535c0af2008a372a456b3769c7f69",
-   "sha256": "1nfl9r99w5gfdf7z00f4kha4b9z3zw4x9nv0qnbph4xb6milc4dj"
+   "commit": "65fd97f36cfcf64be721297ee596fc9c5adf5c9b",
+   "sha256": "1pfn1pzm6cn7z3nmzbfk8pzxliqp07b5snvxiv2j09r81wsfl4jm"
   },
   "stable": {
    "version": [
@@ -109159,11 +109550,11 @@
   "repo": "aaronbieber/tiny-menu.el",
   "unstable": {
    "version": [
-    20161213,
-    1235
+    20220725,
+    1748
    ],
-   "commit": "05563b94537b6eb22aeddedef2a6e59e3f88d073",
-   "sha256": "0k0djq60mwhjiwy9dpy9m9bs507b9p19pdl3g2s8sd9i2fk53rfy"
+   "commit": "17eacfd1d44cd4d5482d32eac63229230c3cd3fc",
+   "sha256": "1yds5881r6yqpy3smhj57wlm5aadlk70ai8s2x2pf4gma5mvnh2j"
   }
  },
  {
@@ -109207,11 +109598,11 @@
   "url": "https://codeberg.org/acdw/titlecase.el",
   "unstable": {
    "version": [
-    20220516,
-    1909
+    20220728,
+    2253
    ],
-   "commit": "ca79d9b25e8bab5eef92b13dc69ac0c38ac39172",
-   "sha256": "179h6pzz2nw6b7zbp6w67xckhh12fibk02wh1jyv1i8nic32sfr1"
+   "commit": "1fc48a505a0bf7d0e8b1bb25425993212576a3ef",
+   "sha256": "1hvkcf2crpf23p241mcaack6mr43p1p18772gckg56iw8bw8n14f"
   },
   "stable": {
    "version": [
@@ -109295,11 +109686,11 @@
   "repo": "dalanicolai/toc-mode",
   "unstable": {
    "version": [
-    20211229,
-    1334
+    20220723,
+    1725
    ],
-   "commit": "4c9ce0f54d1e3e0c7c75c7f3c2d9a4d50287ca18",
-   "sha256": "06r0p0lc851g2dmvc2mxhq2kqwqyvhdc8436x3blgdb59cyh9ash"
+   "commit": "0671d11654db7f7f33d023006d0d2f3d60e85147",
+   "sha256": "19n3xmln6wk0v4i5inc574qw3d68kn0rjv6qqxs753my2ahd2vq4"
   }
  },
  {
@@ -109465,11 +109856,11 @@
   "url": "https://git.sr.ht/~tok/tok-theme",
   "unstable": {
    "version": [
-    20220713,
-    748
+    20220718,
+    1215
    ],
-   "commit": "3c88eca01a7978c8e425b714346631227e68f3e1",
-   "sha256": "0bnmx2iaa9sgkaxlv5dd2kmfrwli5zdnq1f8fi45yqqnfy9nxxnz"
+   "commit": "f6d036b3213f277b0da86eb0e0f333f469eca643",
+   "sha256": "1nwkw002ah3p9ss7dpkq35q49k8bf4z06qb5yf4hr37w4dc75dg1"
   }
  },
  {
@@ -109486,8 +109877,8 @@
    "deps": [
     "magit-section"
    ],
-   "commit": "08db7ef62b3bcab5e1e1abf0a427d478db04420b",
-   "sha256": "01zyk465w5j74jal1nqcn00ppn093mg227zj5glgx21qvym0lms2"
+   "commit": "181021cd881eecd604a546d4a717866a81c7a511",
+   "sha256": "0gcjlcfxd4bg123gjf7d0vfvfd6zpd0da8svynglca1qhp77jkx1"
   },
   "stable": {
    "version": [
@@ -109599,11 +109990,11 @@
   "repo": "trevorpogue/topspace",
   "unstable": {
    "version": [
-    20220702,
-    609
+    20220803,
+    2258
    ],
-   "commit": "0399f73f9b976737f51ad8079ad620673eb0106c",
-   "sha256": "0rprfg1gjd7bxhlhjan715035bxakjf9m44i76d614g6vc158zs1"
+   "commit": "fa67b67e1ae41adb44de0e5180a6cab922da6bb0",
+   "sha256": "1v78pmv6554qb9b4s2i19vvxncsp914qblyyv95zbq8id3k3v606"
   },
   "stable": {
    "version": [
@@ -109946,11 +110337,11 @@
   "repo": "cuspymd/tramp-term.el",
   "unstable": {
    "version": [
-    20220412,
-    1546
+    20220725,
+    1441
    ],
-   "commit": "e2e5375a444d4eb5d144bef12e066c02befd1352",
-   "sha256": "1jdjf2m4kdq13ipx1mn57bj28n2wfnjd89xvxbw3cn4im61j7iyw"
+   "commit": "ed75189122737d301f716a30a8013205aa3736f1",
+   "sha256": "1629qsl2xsz5qwmvwl2wdfnlj6wlhvrb34wc33dd11n8szrvbk6h"
   }
  },
  {
@@ -109979,14 +110370,14 @@
   "repo": "magit/transient",
   "unstable": {
    "version": [
-    20220527,
-    2213
+    20220806,
+    2224
    ],
    "deps": [
     "compat"
    ],
-   "commit": "a583d2b2f5f8963f08cb5a15a4d4dd55faa13585",
-   "sha256": "1dgwyqkl86nqqyjv8fqipyb61if6gkd2awm572smybh3k3z3w0rn"
+   "commit": "3b267425c0fe93a518a703d814cff3cf6a304a97",
+   "sha256": "04xdaap7hqx42mpwwxdvlmmsffbdv107jqkvy6pifwjl2mmz2p5v"
   },
   "stable": {
    "version": [
@@ -110319,16 +110710,16 @@
   "repo": "ShuguangSun/tree-sitter-ess-r",
   "unstable": {
    "version": [
-    20220710,
-    515
+    20220801,
+    1453
    ],
    "deps": [
     "ess",
     "tree-sitter",
     "tree-sitter-langs"
    ],
-   "commit": "2781d18303110549b4e61cb6b465b1dcbe3635f8",
-   "sha256": "0zxy9263v5sp0sv9l10ps7i7czsjr3vj27kl09wf92mhykxqcjx9"
+   "commit": "52fcf9a83dc3ec1cbd0b662794a59cfc23eaa204",
+   "sha256": "08mr4scy3pw45hghbss71akdy08qqdsphwfw59pmdjs36m65ik1r"
   }
  },
  {
@@ -110454,8 +110845,8 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20220622,
-    2016
+    20220801,
+    1910
    ],
    "deps": [
     "ace-window",
@@ -110467,8 +110858,8 @@
     "pfuture",
     "s"
    ],
-   "commit": "e80c3020270720ff114f7a2ad62c85e1fb627678",
-   "sha256": "0c91awhg02awbhmz632s0d0b9h4sn6adn22lgj52b9fddv9nq77r"
+   "commit": "aa3f4547c3cb32b0b6b25bfab215228d9d848162",
+   "sha256": "0srm2gnhakng4sfi5yz8iikbijxpfxgqjhdxwgc5sybdnn2dkqha"
   },
   "stable": {
    "version": [
@@ -110504,8 +110895,8 @@
     "all-the-icons",
     "treemacs"
    ],
-   "commit": "e80c3020270720ff114f7a2ad62c85e1fb627678",
-   "sha256": "0c91awhg02awbhmz632s0d0b9h4sn6adn22lgj52b9fddv9nq77r"
+   "commit": "aa3f4547c3cb32b0b6b25bfab215228d9d848162",
+   "sha256": "0srm2gnhakng4sfi5yz8iikbijxpfxgqjhdxwgc5sybdnn2dkqha"
   },
   "stable": {
    "version": [
@@ -110535,8 +110926,8 @@
     "evil",
     "treemacs"
    ],
-   "commit": "e80c3020270720ff114f7a2ad62c85e1fb627678",
-   "sha256": "0c91awhg02awbhmz632s0d0b9h4sn6adn22lgj52b9fddv9nq77r"
+   "commit": "aa3f4547c3cb32b0b6b25bfab215228d9d848162",
+   "sha256": "0srm2gnhakng4sfi5yz8iikbijxpfxgqjhdxwgc5sybdnn2dkqha"
   },
   "stable": {
    "version": [
@@ -110565,8 +110956,8 @@
    "deps": [
     "treemacs"
    ],
-   "commit": "e80c3020270720ff114f7a2ad62c85e1fb627678",
-   "sha256": "0c91awhg02awbhmz632s0d0b9h4sn6adn22lgj52b9fddv9nq77r"
+   "commit": "aa3f4547c3cb32b0b6b25bfab215228d9d848162",
+   "sha256": "0srm2gnhakng4sfi5yz8iikbijxpfxgqjhdxwgc5sybdnn2dkqha"
   },
   "stable": {
    "version": [
@@ -110596,8 +110987,8 @@
     "pfuture",
     "treemacs"
    ],
-   "commit": "e80c3020270720ff114f7a2ad62c85e1fb627678",
-   "sha256": "0c91awhg02awbhmz632s0d0b9h4sn6adn22lgj52b9fddv9nq77r"
+   "commit": "aa3f4547c3cb32b0b6b25bfab215228d9d848162",
+   "sha256": "0srm2gnhakng4sfi5yz8iikbijxpfxgqjhdxwgc5sybdnn2dkqha"
   },
   "stable": {
    "version": [
@@ -110629,8 +111020,8 @@
     "persp-mode",
     "treemacs"
    ],
-   "commit": "e80c3020270720ff114f7a2ad62c85e1fb627678",
-   "sha256": "0c91awhg02awbhmz632s0d0b9h4sn6adn22lgj52b9fddv9nq77r"
+   "commit": "aa3f4547c3cb32b0b6b25bfab215228d9d848162",
+   "sha256": "0srm2gnhakng4sfi5yz8iikbijxpfxgqjhdxwgc5sybdnn2dkqha"
   },
   "stable": {
    "version": [
@@ -110662,8 +111053,8 @@
     "perspective",
     "treemacs"
    ],
-   "commit": "e80c3020270720ff114f7a2ad62c85e1fb627678",
-   "sha256": "0c91awhg02awbhmz632s0d0b9h4sn6adn22lgj52b9fddv9nq77r"
+   "commit": "aa3f4547c3cb32b0b6b25bfab215228d9d848162",
+   "sha256": "0srm2gnhakng4sfi5yz8iikbijxpfxgqjhdxwgc5sybdnn2dkqha"
   },
   "stable": {
    "version": [
@@ -110694,8 +111085,8 @@
     "projectile",
     "treemacs"
    ],
-   "commit": "e80c3020270720ff114f7a2ad62c85e1fb627678",
-   "sha256": "0c91awhg02awbhmz632s0d0b9h4sn6adn22lgj52b9fddv9nq77r"
+   "commit": "aa3f4547c3cb32b0b6b25bfab215228d9d848162",
+   "sha256": "0srm2gnhakng4sfi5yz8iikbijxpfxgqjhdxwgc5sybdnn2dkqha"
   },
   "stable": {
    "version": [
@@ -110725,8 +111116,8 @@
     "dash",
     "treemacs"
    ],
-   "commit": "e80c3020270720ff114f7a2ad62c85e1fb627678",
-   "sha256": "0c91awhg02awbhmz632s0d0b9h4sn6adn22lgj52b9fddv9nq77r"
+   "commit": "aa3f4547c3cb32b0b6b25bfab215228d9d848162",
+   "sha256": "0srm2gnhakng4sfi5yz8iikbijxpfxgqjhdxwgc5sybdnn2dkqha"
   },
   "stable": {
    "version": [
@@ -111071,14 +111462,14 @@
   "repo": "ocaml/tuareg",
   "unstable": {
    "version": [
-    20220713,
-    1857
+    20220719,
+    148
    ],
    "deps": [
     "caml"
    ],
-   "commit": "978acff45e99f011896b7f4718b289dd5ea12998",
-   "sha256": "0zf4snd235sfifa2k6qdifmp3ai5j2yqagxjh1shlzw1i17f9q2k"
+   "commit": "ad8a688b7e2aeeafc320a845f86cdd9aa7c971ce",
+   "sha256": "0vma9ylyaxrl21a3g4vlzd9iqpwallchaar3p7v0dyp5cf8xxvfw"
   },
   "stable": {
    "version": [
@@ -111353,11 +111744,11 @@
   "repo": "emacs-typescript/typescript.el",
   "unstable": {
    "version": [
-    20220705,
-    2151
+    20220805,
+    2008
    ],
-   "commit": "83bf47e406761d951bd9eab2f0674e4fa3874a1b",
-   "sha256": "1f9wnmw6dz22nd5liyadjic2na8zlqflzvqdmrhlaj575k2fr56g"
+   "commit": "d1123e0e96da3535a22380e9345249730e756966",
+   "sha256": "0lp2mbfzpvcr08kgk2mgrlmpzxkq4kbaj53qsv6jbkfdcbv48x3i"
   },
   "stable": {
    "version": [
@@ -111828,11 +112219,11 @@
   "url": "https://codeberg.org/ideasman42/emacs-undo-fu.git",
   "unstable": {
    "version": [
-    20220710,
-    351
+    20220731,
+    2326
    ],
-   "commit": "2c00eff32487e90d40588dcc69dc0e8d40a99f61",
-   "sha256": "1p4bg3c9ph5hcdwwx9h0qpm415vfi0frisi49zac3q60q90bqx9m"
+   "commit": "b0d6eba024ac87a0aaf7fa66ae76d76f6c764d46",
+   "sha256": "1h68p5dy11mmmn680smhh748gxk3ch11lsjfp10wskrhahvfix7y"
   }
  },
  {
@@ -111843,11 +112234,11 @@
   "url": "https://codeberg.org/ideasman42/emacs-undo-fu-session.git",
   "unstable": {
    "version": [
-    20220710,
-    1043
+    20220731,
+    2356
    ],
-   "commit": "c95d1fbb28cb38fc68f3ba7cb5ef0e0136055118",
-   "sha256": "0ylbapnrn2n7piblsf0vafj99na2jbhzgw721mdvy25qmaiz59vd"
+   "commit": "48544cb102fd3d761acf92598076b20bbb4075f9",
+   "sha256": "1qyb9ssglg0wnrrpkaqdkrc01f88i976c9fg7hyd7pknfjg7glrf"
   }
  },
  {
@@ -112539,14 +112930,14 @@
   "repo": "jwiegley/use-package",
   "unstable": {
    "version": [
-    20210207,
-    1926
+    20220809,
+    42
    ],
    "deps": [
     "bind-key"
    ],
-   "commit": "0ad5d9d5d8a61517a207ab04bf69e71c081149eb",
-   "sha256": "112g1944iirjlvfw8fxwd1iy6z8yfawf4qz5jv3aj087cxli55ww"
+   "commit": "e5f64cc6d9d0df3721b319eeecca1f4f49ea86a3",
+   "sha256": "1108x07jf9cfgi5wyy18v0dr6vjpssl19032q9g0vci5mpi5k123"
   },
   "stable": {
    "version": [
@@ -112569,8 +112960,8 @@
   "repo": "jwiegley/use-package",
   "unstable": {
    "version": [
-    20181024,
-    2322
+    20220807,
+    1556
    ],
    "deps": [
     "bind-chord",
@@ -112578,8 +112969,8 @@
     "key-chord",
     "use-package"
    ],
-   "commit": "0ad5d9d5d8a61517a207ab04bf69e71c081149eb",
-   "sha256": "112g1944iirjlvfw8fxwd1iy6z8yfawf4qz5jv3aj087cxli55ww"
+   "commit": "e5f64cc6d9d0df3721b319eeecca1f4f49ea86a3",
+   "sha256": "1108x07jf9cfgi5wyy18v0dr6vjpssl19032q9g0vci5mpi5k123"
   },
   "stable": {
    "version": [
@@ -112634,15 +113025,15 @@
   "repo": "jwiegley/use-package",
   "unstable": {
    "version": [
-    20180913,
-    1501
+    20220807,
+    1558
    ],
    "deps": [
     "system-packages",
     "use-package"
    ],
-   "commit": "0ad5d9d5d8a61517a207ab04bf69e71c081149eb",
-   "sha256": "112g1944iirjlvfw8fxwd1iy6z8yfawf4qz5jv3aj087cxli55ww"
+   "commit": "e5f64cc6d9d0df3721b319eeecca1f4f49ea86a3",
+   "sha256": "1108x07jf9cfgi5wyy18v0dr6vjpssl19032q9g0vci5mpi5k123"
   },
   "stable": {
    "version": [
@@ -112764,14 +113155,14 @@
   "repo": "diml/utop",
   "unstable": {
    "version": [
-    20210607,
-    1941
+    20220719,
+    2111
    ],
    "deps": [
     "tuareg"
    ],
-   "commit": "a779b0515c98819cadec8e2e5ffc580f12df9bf1",
-   "sha256": "04gqc4c71k6vy7n9haghni9yh5ky621ynrvpsml9iph6akrabga8"
+   "commit": "bbd9a6ed45c8de8d50adcd5d4d845bdba212db63",
+   "sha256": "1r82434cdzls98f06xlwamnwf8xp9yv933jsq8j8cvir4qiq84hw"
   },
   "stable": {
    "version": [
@@ -112922,11 +113313,11 @@
   "repo": "ottbot/vagrant.el",
   "unstable": {
    "version": [
-    20211206,
-    1634
+    20220730,
+    302
    ],
-   "commit": "a232b7385178d5b029ccc5274dfa9b56e5ba43a1",
-   "sha256": "1i345jyhh1g10hlcvs3c34glk5r09k1i4dxmmrwfhpy1f759h10m"
+   "commit": "eb4ec2053955eda1ac9e5ff92ded88f1919e13f2",
+   "sha256": "1gdscbsbaiz84hk1izn2yr29glvyy4ld6msbck38pn41zkbdz9b2"
   },
   "stable": {
    "version": [
@@ -113181,8 +113572,8 @@
    "deps": [
     "popup"
    ],
-   "commit": "720c6f0e699f25463cd37642ee23adb4e23bc60b",
-   "sha256": "0pn4gpxzgxlz12h4yymqdfmvic51jc5s3b973wl3qjizv1j1062l"
+   "commit": "153f493a50e64263bcfd5210c47bbeeac8a68a01",
+   "sha256": "0q8zgrh7c8zginq44vqckbv24as7h8r4hcmw2pyqy1hdgxfrxjv7"
   },
   "stable": {
    "version": [
@@ -113515,11 +113906,11 @@
   "repo": "federicotdn/verb",
   "unstable": {
    "version": [
-    20220214,
-    943
+    20220727,
+    1923
    ],
-   "commit": "f6fd85d913c39603695e52d258d02e6030e3d42d",
-   "sha256": "032s7i4gg7cc35cqa816sji8bhww2wzlihizvvbbzplsz435mdbs"
+   "commit": "e3b3c146d7bf8fb12295338aded6a96ff4fb1752",
+   "sha256": "1pb01z7fyh4s4crn5ndzjkyic5n1kbr7nphsmy7lw4i2had3ac2d"
   },
   "stable": {
    "version": [
@@ -114589,11 +114980,11 @@
   "repo": "emacs-w3m/emacs-w3m",
   "unstable": {
    "version": [
-    20220606,
-    2300
+    20220805,
+    157
    ],
-   "commit": "e3ca74f62602e69af5ff3271bd98977bd490e9de",
-   "sha256": "0jznj2zh2bb32sy7cgwkb8sy4x9w63y8f929nq6271s6ljg8akc2"
+   "commit": "a8e2e5c7b7576afd7b097b40c6ca39e5717f97a5",
+   "sha256": "0vqq69jkx11d8m9g9v2m4zvpq3khkdhvgzvpcszvic4fvaa65jpc"
   }
  },
  {
@@ -114711,15 +115102,16 @@
   "repo": "corgi-emacs/walkclj",
   "unstable": {
    "version": [
-    20220422,
-    854
+    20220719,
+    1610
    ],
    "deps": [
+    "a",
     "parseclj",
     "treepy"
    ],
-   "commit": "ce4e7713d801b03f94f5da9898fce09718380ed4",
-   "sha256": "1r66fxbm39i1p75aizicravy2n8yjnj3m5nckzdqd86nw2v5d5c6"
+   "commit": "875ee7a350f5141f425c4b5350a630e1ee1795e8",
+   "sha256": "1390qxghf1q11n1gpk6brqzdlvj4jn6dzl6a6d08nbv95wm3ppq3"
   },
   "stable": {
    "version": [
@@ -114853,16 +115245,16 @@
   "repo": "wanderlust/wanderlust",
   "unstable": {
    "version": [
-    20220710,
-    221
+    20220720,
+    1344
    ],
    "deps": [
     "apel",
     "flim",
     "semi"
    ],
-   "commit": "d0296bb70abe97fdc3d855ee76eff0414a5fae62",
-   "sha256": "0n4h4486bzqk6wlqlc7p05ahiwqr7pbhgfc0j5hgz188lf9kjqra"
+   "commit": "a3847bf379ac92e39ac7188071707551d1628ccb",
+   "sha256": "0g44bzwxbnql9mqg6n1v5xqwkzyd6srgq007phc9za6x8vclr8yx"
   }
  },
  {
@@ -115332,6 +115724,30 @@
    "sha256": "07hj9nr7x6c9w2dnvc58cfbprgp9cqzdxflp5qlpglzdw0bi9s3c"
   }
  },
+ {
+  "ename": "websearch",
+  "commit": "21936b2b821a564c02415d31982cbf0af8b05049",
+  "sha256": "1y7nh200ckjd2h2zfki4sc3464jv0g4x3g2g9vc90hyg1yvq1vcy",
+  "fetcher": "gitlab",
+  "repo": "xgqt/emacs-websearch",
+  "unstable": {
+   "version": [
+    20220809,
+    1338
+   ],
+   "commit": "362bf974532e01c31d4abb340ed3f749da385175",
+   "sha256": "104ajdhxm9hsc7zrs1lxzqscnlnd01vs7s7y72fb0n03f5jyg853"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    0
+   ],
+   "commit": "c20c42177ee9268ac29dc00ab6533719ad5c59bc",
+   "sha256": "104ajdhxm9hsc7zrs1lxzqscnlnd01vs7s7y72fb0n03f5jyg853"
+  }
+ },
  {
   "ename": "websocket",
   "commit": "091dcc3775ec2137cb61d66df4e72aca4900897a",
@@ -115873,11 +116289,11 @@
   "url": "https://codeberg.org/akib/emacs-why-this.git",
   "unstable": {
    "version": [
-    20220601,
-    1132
+    20220722,
+    1608
    ],
-   "commit": "0975f5b57ffc77bf4aa871aa313085b80c5e43cd",
-   "sha256": "1lilp6adi8k1f6ww02mzr729h22paz7daqvlych07qm7aznl37aq"
+   "commit": "4552587fd48263509cbaf2edfbfaf4536049cb20",
+   "sha256": "0nmvwpc2s7w9mkzkjgjnbb32527xn9pb62392yyb5c46w35shm06"
   }
  },
  {
@@ -116723,14 +117139,14 @@
   "url": "https://codeberg.org/martianh/wordreference.el",
   "unstable": {
    "version": [
-    20220601,
-    650
+    20220806,
+    1022
    ],
    "deps": [
     "s"
    ],
-   "commit": "1c5ea8bd88b32571d3f4be64c1ad73784af83136",
-   "sha256": "006ib6b0zznm014y83sqhahqdm5i3vv69f6p30w65d46yc2fhjdp"
+   "commit": "fd46c30ddc3abd6124b9057110fb0cbdc242937a",
+   "sha256": "18gfhgqchlpbpbd6lyfx1sb548f07lw970ff8896rra8jz5jy565"
   }
  },
  {
@@ -117070,11 +117486,11 @@
   "repo": "redguardtoo/wucuo",
   "unstable": {
    "version": [
-    20220526,
-    1431
+    20220728,
+    1358
    ],
-   "commit": "fe5dfb4e4db38f9fc944509a687812b8f419b958",
-   "sha256": "05h5wxzwzl5almgsk2mjas8in7h5kfmb06r3lfrwgydwxl3wmqnl"
+   "commit": "a7fe5428c88522a121c22b5811cb499a16fd8fa8",
+   "sha256": "0h86qv4s3kv03cq89h2nbbda47p2pi2vbdpc1anaxhzd3gclxfb8"
   },
   "stable": {
    "version": [
@@ -117611,11 +118027,11 @@
   "url": "https://codeberg.org/ideasman42/emacs-xref-rst.git",
   "unstable": {
    "version": [
-    20220708,
-    211
+    20220710,
+    1033
    ],
-   "commit": "c497c0d9b97692a39c984d0e6bb06dcdc4ad0082",
-   "sha256": "17whfpdwliafpfnf7qbkapmk92gqm4hwycb91mpa8gbz133xa9nf"
+   "commit": "e1dd4439e535185a0cd195bb392f70982cf5aadc",
+   "sha256": "0snl51bnm69zwb8wm8yr0xr263m2sr6f2b1d30p1yp0p0jv40i33"
   }
  },
  {
@@ -117925,11 +118341,11 @@
   "repo": "zkry/yaml.el",
   "unstable": {
    "version": [
-    20220713,
-    358
+    20220720,
+    2359
    ],
-   "commit": "0ac7f365bb6b4507259b31679bb37ac291e1f1c7",
-   "sha256": "0n0cf5y862ajyf2q0pnvbkhg57ggsri33x8y4q99s0a17ksk4qrm"
+   "commit": "73fde9d8fbbaf2596449285df9eb412ae9dd74d9",
+   "sha256": "05jxnmaypp4vcbx7c1i6v8bikzj3cqdgb7ll23dnzq10slxy1rm5"
   },
   "stable": {
    "version": [
@@ -117995,6 +118411,36 @@
    "sha256": "0gsa153yp8lmwrvcc3nzpw5lj037y7q2nm23k5k404r5as4k355l"
   }
  },
+ {
+  "ename": "yaml-pro",
+  "commit": "7d95324723efbb063eccdda9ee33b2b1b6a0db8f",
+  "sha256": "1jip206lc09v91wnlv2pvk41lhi2sfsns631cvqkxi1q1g7abcka",
+  "fetcher": "github",
+  "repo": "zkry/yaml-pro",
+  "unstable": {
+   "version": [
+    20220722,
+    334
+   ],
+   "deps": [
+    "yaml"
+   ],
+   "commit": "3e698c625c716a1f85e64b9b839241cb56f0db92",
+   "sha256": "0c0p07g6zjpfnmac368iigw63zl7fylxawx8rbmcwzkb5yrbq4xq"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    4
+   ],
+   "deps": [
+    "yaml"
+   ],
+   "commit": "3e698c625c716a1f85e64b9b839241cb56f0db92",
+   "sha256": "0c0p07g6zjpfnmac368iigw63zl7fylxawx8rbmcwzkb5yrbq4xq"
+  }
+ },
  {
   "ename": "yaml-tomato",
   "commit": "855ea20024b606314f8590129259747cac0bcc97",
@@ -119097,14 +119543,14 @@
   "repo": "ymherklotz/emacs-zettelkasten",
   "unstable": {
    "version": [
-    20210830,
-    1025
+    20220727,
+    1137
    ],
    "deps": [
     "s"
    ],
-   "commit": "9eb18ecd93895a9894970fa85b68257da647812d",
-   "sha256": "0nmbbrw36bkxygh5pllfa9i1z20b0wzrax7bcz049syjkfl3l621"
+   "commit": "edba7bcfdc054ad0ff1952bb525f5709a687db25",
+   "sha256": "06rb7frgw1vja7azsd9cxzkbvlr7xpzapgqypsc777szncz06xhi"
   },
   "stable": {
    "version": [
@@ -119214,11 +119660,11 @@
   "repo": "localauthor/zk",
   "unstable": {
    "version": [
-    20220707,
-    1957
+    20220722,
+    1626
    ],
-   "commit": "f72397e1244fc9a2eb0be7f07b5a60c584545f24",
-   "sha256": "1jszbgimsd2zv7mh0h0cyjigm1sxjr9hvkyah0j07rz8all0svk9"
+   "commit": "d997b13e7a03f7c3c7411183641bd0dc89526ec9",
+   "sha256": "04nqd7mhv8s2sp68vk14x4p9gmw4z9gayvyl5zl5ilv1zlchkiwv"
   },
   "stable": {
    "version": [
@@ -119237,14 +119683,14 @@
   "repo": "localauthor/zk",
   "unstable": {
    "version": [
-    20220713,
-    2002
+    20220723,
+    1824
    ],
    "deps": [
     "zk"
    ],
-   "commit": "f72397e1244fc9a2eb0be7f07b5a60c584545f24",
-   "sha256": "1jszbgimsd2zv7mh0h0cyjigm1sxjr9hvkyah0j07rz8all0svk9"
+   "commit": "d997b13e7a03f7c3c7411183641bd0dc89526ec9",
+   "sha256": "04nqd7mhv8s2sp68vk14x4p9gmw4z9gayvyl5zl5ilv1zlchkiwv"
   },
   "stable": {
    "version": [
