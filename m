From: =?utf-8?q?Daniel_=C8=98erb=C4=83nescu?= <daniel@serbanescu.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordpress: added ro_RO language + updated plugins,themes and languages
Date: Wed, 03 May 2023 12:02:25 +0000
Message-ID: <229657.patch.24cc8cf5affe@nixpkgs.nixlore.dev>
In-Reply-To: <229657@nixpkgs.nixlore.dev>
References: <229657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229657/commits/24cc8cf5affe306725a6dc635fbae2fcd0b4cc86
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e77295ab8ac9e636741f84391777b21d1648eb1c)
---
 .../wordpress/packages/languages.json         |  18 +-
 .../web-apps/wordpress/packages/plugins.json  | 156 +++++++++---------
 .../web-apps/wordpress/packages/themes.json   |  40 ++---
 .../packages/wordpress-languages.json         |   1 +
 4 files changed, 111 insertions(+), 104 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/packages/languages.json b/pkgs/servers/web-apps/wordpress/packages/languages.json
index 5d09c68f0008..79714a57982c 100644
--- a/pkgs/servers/web-apps/wordpress/packages/languages.json
+++ b/pkgs/servers/web-apps/wordpress/packages/languages.json
@@ -1,14 +1,20 @@
 {
   "de_DE": {
     "path": "de_DE",
-    "rev": "1036537",
-    "sha256": "001jh83kv86av8yvkdwfcvpwik1yz8qxkyybmqkgx13hpaxhbf80",
-    "version": "6.0"
+    "rev": "1095174",
+    "sha256": "1rrkxzblk14f77daiypyg8j4nlzmk6mmfmsb3431cxyz7swxggll",
+    "version": "6.1"
   },
   "fr_FR": {
     "path": "fr_FR",
-    "rev": "1004765",
-    "sha256": "0g8h21hi4p0vl6pa57656lm508ycdyhpadq1liwk2d4x183avygh",
-    "version": "6.0"
+    "rev": "1073950",
+    "sha256": "0gzgnwsdv83w8rmms52kjb60zmx1dcmik96561a4r95i4wi2nqrr",
+    "version": "6.1"
+  },
+  "ro_RO": {
+    "path": "ro_RO",
+    "rev": "1096709",
+    "sha256": "067iknc79sr185hl9f6d92jgz74bzp39k6j2mck6d9m5qa2f398r",
+    "version": "6.1"
   }
 }
diff --git a/pkgs/servers/web-apps/wordpress/packages/plugins.json b/pkgs/servers/web-apps/wordpress/packages/plugins.json
index 21f9d11a0973..a79672dcdabd 100644
--- a/pkgs/servers/web-apps/wordpress/packages/plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/plugins.json
@@ -6,16 +6,16 @@
     "version": "2.4.5"
   },
   "akismet": {
-    "path": "akismet/tags/5.0.2",
-    "rev": "2827210",
-    "sha256": "0qxpivk7s0q23bf64bwq8k81l593jyc178kqlgnvfkkvgs51kjk7",
-    "version": "5.0.2"
+    "path": "akismet/tags/5.1",
+    "rev": "2894240",
+    "sha256": "032b3hhdqyjj4y4z246wlhyjj74qw0c60kndc7nv79l7h3i1q10f",
+    "version": "5.1"
   },
   "antispam-bee": {
-    "path": "antispam-bee/tags/2.11.1",
-    "rev": "2748316",
-    "sha256": "1hjq1yazvypc84lwcjq7za1n3s7vcxd9mc50adpinkwjjph1cgxn",
-    "version": "2.11.1"
+    "path": "antispam-bee/tags/2.11.2",
+    "rev": "2860691",
+    "sha256": "0yg82rx4n0bmj71d0mcjspghg9m3fp7ndf4jsjcp3kvbnhlxihaa",
+    "version": "2.11.2"
   },
   "async-javascript": {
     "path": "async-javascript/tags/2.21.08.31",
@@ -24,16 +24,16 @@
     "version": "2.21.08.31"
   },
   "breeze": {
-    "path": "breeze/tags/2.0.14",
-    "rev": "2822681",
-    "sha256": "1c47yw802yrkmbsa922xvh08x0wvcgqdy11j55qr4l9dsk9ljbv3",
-    "version": "2.0.14"
+    "path": "breeze/tags/2.0.18",
+    "rev": "2883385",
+    "sha256": "1fx186mqlmda5sk3a3pndnjadalygp2xw27xffmvwmvvmv7nikv9",
+    "version": "2.0.18"
   },
   "co-authors-plus": {
-    "path": "co-authors-plus/tags/3.5.7",
-    "rev": "2844205",
-    "sha256": "0d6ji1410fg0mp8926y8c5nmnkp2m76wrbaia7ppb0c9h1pbki65",
-    "version": "3.5.7"
+    "path": "co-authors-plus/tags/3.5.10",
+    "rev": "2853502",
+    "sha256": "1nlw3bkvz05fl1d4fyh3b9n27hchs90w9c30hikhpj2vxfkpc4zh",
+    "version": "3.5.10"
   },
   "code-syntax-block": {
     "path": "code-syntax-block/tags/3.1.1",
@@ -42,10 +42,10 @@
     "version": "3.1.1"
   },
   "cookie-notice": {
-    "path": "cookie-notice/tags/2.4.4",
-    "rev": "2833482",
-    "sha256": "03ip3yxg8151snbrzmyxxlflrlhdd9gppnlhjlsg46m5760c5bxw",
-    "version": "2.4.4"
+    "path": "cookie-notice/tags/2.4.8",
+    "rev": "2888335",
+    "sha256": "0gya4qi0hxhvry9a6r3lmby242lf7yqam96vdhyav080s7fr4m8b",
+    "version": "2.4.8"
   },
   "disable-xml-rpc": {
     "path": "disable-xml-rpc/tags/1.0.1",
@@ -54,10 +54,10 @@
     "version": "1.0.1"
   },
   "gutenberg": {
-    "path": "gutenberg/tags/14.9.1",
-    "rev": "2845697",
-    "sha256": "0wkwbka78nj6dqrjrm9qpbzfk848v38myrzvdwk40qz8ab6mhrqb",
-    "version": "14.9.1"
+    "path": "gutenberg/tags/15.5.0",
+    "rev": "2894522",
+    "sha256": "132bbnvnv43pq7bn16r3fkks6r3jl4bnqksvh2q7hmysr8xgllwf",
+    "version": "15.5.0"
   },
   "hello-dolly": {
     "path": "hello-dolly/tags/1.7.2",
@@ -67,15 +67,15 @@
   },
   "hkdev-maintenance-mode": {
     "path": "hkdev-maintenance-mode/trunk",
-    "rev": "2826725",
-    "sha256": "1y70wksgj07n2yd10sg7vf0nddjw9g3vhyfxfbm57m1bb0826zpd",
-    "version": "2.2.6"
+    "rev": "2858025",
+    "sha256": "1p844pjyiz2ydv0imwa13dfbp8150rlghla454dflk3rcdmxzj1n",
+    "version": "2.3.2"
   },
   "jetpack": {
-    "path": "jetpack/tags/11.7",
-    "rev": "2846103",
-    "sha256": "0nsq0m3ir3dygivljwg05nl8m2bsb47r8nq9r83jj930a996x5cj",
-    "version": "11.7"
+    "path": "jetpack/tags/12.0",
+    "rev": "2893834",
+    "sha256": "1sxa15qspk5z0qgx44v97gpa70v0h4r6gmyhqg0722ijnvli6dx0",
+    "version": "12.0"
   },
   "jetpack-lite": {
     "path": "jetpack-lite/tags/3.0.3",
@@ -84,34 +84,34 @@
     "version": "3.0.3"
   },
   "lightbox-photoswipe": {
-    "path": "lightbox-photoswipe/tags/5.0.19",
-    "rev": "2845708",
-    "sha256": "00nll7i5h71bq9h3f4fnkf4zg1z8vrmrmzq7a5f71ysymsw104g1",
-    "version": "5.0.19"
+    "path": "lightbox-photoswipe/tags/5.0.30",
+    "rev": "2891767",
+    "sha256": "13y2ascd8cq1kvn8kl2r6xpz3fl8silm0llbbybmdqiihc41mwdw",
+    "version": "5.0.30"
   },
   "mailpoet": {
-    "path": "mailpoet/tags/4.4.0",
-    "rev": "2846160",
-    "sha256": "0p99634i5k11m06lbh3cx92iacbgv4qc9cix9p8w8349v0wp66a8",
-    "version": "4.4.0"
+    "path": "mailpoet/tags/4.11.0",
+    "rev": "2893564",
+    "sha256": "1zcxb3r4lypa4ha75ngxvf4n0qn2457bkgrzi0y75i69y1bxmyls",
+    "version": "4.11.0"
   },
   "merge-minify-refresh": {
     "path": "merge-minify-refresh/trunk",
-    "rev": "2749953",
-    "sha256": "1k3d59jfz4v6fjsm37gy0i32b6cr4vxv8rrrgll82fpwxs60i866",
-    "version": "1.13.2"
+    "rev": "2887489",
+    "sha256": "11z5d2f5kylszfl47ifxzb9ayyhr3haxds5hvm5dknphczkmjg4j",
+    "version": "1.14.2"
   },
   "opengraph": {
-    "path": "opengraph/tags/1.11.0",
-    "rev": "2815207",
-    "sha256": "08fs38gkrfy4i3gx5lpw95hhdqfnzybzxds2ipmpdildx31i9qy1",
-    "version": "1.11.0"
+    "path": "opengraph/tags/1.11.1",
+    "rev": "2892781",
+    "sha256": "0z0vxvmd2brgh32hjfns0hssi93k7rw4rnsf8jx9gff3q6xxhlkc",
+    "version": "1.11.1"
   },
   "simple-login-captcha": {
-    "path": "simple-login-captcha/tags/1.3.4",
-    "rev": "2827561",
-    "sha256": "11lrhgyfas2gxdc8jfckzr9dr0i0cws4gz029gj9zi9n031fr5wc",
-    "version": "1.3.4"
+    "path": "simple-login-captcha/tags/1.3.5",
+    "rev": "2887191",
+    "sha256": "0jwm4snrw6lwkq48258n0aca8rn16mlgr5n9ngj6b38i2nj5i7i3",
+    "version": "1.3.5"
   },
   "static-mail-sender-configurator": {
     "path": "static-mail-sender-configurator/tags/0.9.3",
@@ -120,10 +120,10 @@
     "version": "0.9.3"
   },
   "webp-converter-for-media": {
-    "path": "webp-converter-for-media/tags/5.6.3",
-    "rev": "2846410",
-    "sha256": "17h4dbd77qfb6djlw87s2cswhpb63d78jj4f629q81hfasm87rdw",
-    "version": "5.6.3"
+    "path": "webp-converter-for-media/tags/5.8.4",
+    "rev": "2883502",
+    "sha256": "073zki4a3di322cavav2iyv3yqaksqc6pmd0jikv9kc63b6vxapc",
+    "version": "5.8.4"
   },
   "webp-express": {
     "path": "webp-express/tags/0.25.5",
@@ -132,16 +132,16 @@
     "version": "0.25.5"
   },
   "wordpress-seo": {
-    "path": "wordpress-seo/tags/19.14",
-    "rev": "2845973",
-    "sha256": "03z416vj5xw4pq58g5jr5ai7hkjswi94xjldcah22iy0q6031v2n",
-    "version": "19.14"
+    "path": "wordpress-seo/tags/20.4",
+    "rev": "2888177",
+    "sha256": "1wc0r8d7i32g5c9djb5mwhawj4yrrlbhga1x3zlrpg52kqz27pbn",
+    "version": "20.4"
   },
   "worker": {
-    "path": "worker/tags/4.9.16",
-    "rev": "2839308",
-    "sha256": "0dg3ibzjfxsg7qqk9fbinc9q2hz5iin1qidb7ggvd48y9rbjb2s9",
-    "version": "4.9.16"
+    "path": "worker/tags/4.9.17",
+    "rev": "2894123",
+    "sha256": "067zx6b8fl87g901vglci870z38kg8igrdxlrcra4xwrll2c01si",
+    "version": "4.9.17"
   },
   "wp-change-email-sender": {
     "path": "wp-change-email-sender/trunk",
@@ -150,16 +150,16 @@
     "version": "1.0"
   },
   "wp-fastest-cache": {
-    "path": "wp-fastest-cache/tags/1.1.0",
-    "rev": "2846969",
-    "sha256": "0vzmsvifzizm3cdp3g3zrr02d6f35mi35dhbmng7xkz5lfvi78i9",
-    "version": "1.1.0"
+    "path": "wp-fastest-cache/tags/1.1.3",
+    "rev": "2895486",
+    "sha256": "190451g1b2dsizrgi6vghmxnd4mikgbdj2314r4hjn8lam3wpixi",
+    "version": "1.1.3"
   },
   "wp-gdpr-compliance": {
-    "path": "wp-gdpr-compliance/tags/2.0.21",
-    "rev": "2845379",
-    "sha256": "1bdwvvrrr1rm64lfdfyzmgbcs2f89mbs3jbzpkcapcl81ad9wjki",
-    "version": "2.0.21"
+    "path": "wp-gdpr-compliance/tags/2.0.22",
+    "rev": "2865556",
+    "sha256": "0zgn3pg2zhqqv89rl6pqwd3p3hvspsnn47iab7xw0d79nby0nh7c",
+    "version": "2.0.22"
   },
   "wp-mail-smtp": {
     "path": "wp-mail-smtp/tags/3.7.0",
@@ -168,10 +168,10 @@
     "version": "3.7.0"
   },
   "wp-statistics": {
-    "path": "wp-statistics/tags/13.2.15",
-    "rev": "2847850",
-    "sha256": "1x205kffqzqm2156vxb67i12a2k4figzbdhahilnbl1qihskgcsy",
-    "version": "13.2.15"
+    "path": "wp-statistics/tags/14.0.2",
+    "rev": "2877167",
+    "sha256": "1wk4il8pl1k78gsb9ayvsf0wnnhnj39igf23aazaiikn2mmz7zzw",
+    "version": "14.0.2"
   },
   "wp-user-avatars": {
     "path": "wp-user-avatars/trunk",
@@ -180,9 +180,9 @@
     "version": "1.4.1"
   },
   "wpforms-lite": {
-    "path": "wpforms-lite/tags/1.7.9.1",
-    "rev": "2846820",
-    "sha256": "0a7qzxvzzg5c2m623ghfvza4xpzagzhm28iy93j4557j6b5118fg",
-    "version": "1.7.9.1"
+    "path": "wpforms-lite/tags/1.8.1.1",
+    "rev": "2890148",
+    "sha256": "0qf99shcz0grnhqkf0rfwn0f5sg8nls0vsnnspwrd2m21ka5jp9k",
+    "version": "1.8.1.1"
   }
 }
diff --git a/pkgs/servers/web-apps/wordpress/packages/themes.json b/pkgs/servers/web-apps/wordpress/packages/themes.json
index 55e234f8e2bd..9daa98351d37 100644
--- a/pkgs/servers/web-apps/wordpress/packages/themes.json
+++ b/pkgs/servers/web-apps/wordpress/packages/themes.json
@@ -1,32 +1,32 @@
 {
   "twentynineteen": {
-    "path": "twentynineteen/2.4",
-    "rev": "178730",
-    "sha256": "1yi6pfndykgd1igd4fd6rqqg5mqa6hnszi3nwv3h1pmjz5yx7vs1",
-    "version": "2.4"
+    "path": "twentynineteen/2.5",
+    "rev": "188109",
+    "sha256": "0v9fn05mjy81axxff2f37jvsz698hpp8dy18nlnghdab99f36j9c",
+    "version": "2.5"
   },
   "twentytwenty": {
-    "path": "twentytwenty/2.1",
-    "rev": "178731",
-    "sha256": "1nqd286jkivaqylz9nfsa8naz2xwpyclhk7b8x8wvb4yn4cgrnc5",
-    "version": "2.1"
+    "path": "twentytwenty/2.2",
+    "rev": "188108",
+    "sha256": "1swmg6n0xcdpz21b2h277ajjhv41apnmnnp1w8frii458vxd121r",
+    "version": "2.2"
   },
   "twentytwentyone": {
-    "path": "twentytwentyone/1.7",
-    "rev": "178738",
-    "sha256": "090j6xb2hpq4qjis4yismgzip893ihdqs5r58a13nngl17xilmxw",
-    "version": "1.7"
+    "path": "twentytwentyone/1.8",
+    "rev": "188107",
+    "sha256": "19kb1wvdjyrh5xqhbn69c2gr3mfdl24cbzpdz2d5idb8fqyha5kr",
+    "version": "1.8"
   },
   "twentytwentythree": {
-    "path": "twentytwentythree/1.0",
-    "rev": "178734",
-    "sha256": "1avrdg1fnv524xb921rgh2hrj87avbb3hhq1szs1mh9g1gv83i0x",
-    "version": "1.0"
+    "path": "twentytwentythree/1.1",
+    "rev": "188105",
+    "sha256": "1k2249zv5c6n58m875jc6n83ri6fy229l5v8wm757bhb9nqljdpk",
+    "version": "1.1"
   },
   "twentytwentytwo": {
-    "path": "twentytwentytwo/1.3",
-    "rev": "178733",
-    "sha256": "11lwmirh83yv8wlgacrb9w1qmczkfqxpnl3dn15n38z494kx7zdg",
-    "version": "1.3"
+    "path": "twentytwentytwo/1.4",
+    "rev": "188106",
+    "sha256": "1y6rmfqchifhs9ckilmn3jnc9hc683a8r2gcsiq0vvvvik9ca09r",
+    "version": "1.4"
   }
 }
diff --git a/pkgs/servers/web-apps/wordpress/packages/wordpress-languages.json b/pkgs/servers/web-apps/wordpress/packages/wordpress-languages.json
index 53227cfa0fcf..e1fa4e2b3aba 100644
--- a/pkgs/servers/web-apps/wordpress/packages/wordpress-languages.json
+++ b/pkgs/servers/web-apps/wordpress/packages/wordpress-languages.json
@@ -1,4 +1,5 @@
 [
   "de_DE"
 , "fr_FR"
+, "ro_RO"
 ]
