From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordpressPackages: update
Date: Tue, 03 Jan 2023 21:35:36 +0000
Message-ID: <208934.patch.97e080dbcfa5@nixpkgs.nixlore.dev>
In-Reply-To: <208934@nixpkgs.nixlore.dev>
References: <208934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208934/commits/97e080dbcfa570ff57ffacc52c70cce4aa23d028
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 34a58710d90ab62b517ceeccc390894b8aeaa284)
---
 .../web-apps/wordpress/packages/generate.sh   |   8 +-
 .../wordpress/packages/languages.json         |  12 +-
 .../web-apps/wordpress/packages/plugins.json  | 112 +++++++++---------
 .../web-apps/wordpress/packages/themes.json   |  16 +--
 4 files changed, 71 insertions(+), 77 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/packages/generate.sh b/pkgs/servers/web-apps/wordpress/packages/generate.sh
index ebe58f526982..bd4435dc2ff0 100755
--- a/pkgs/servers/web-apps/wordpress/packages/generate.sh
+++ b/pkgs/servers/web-apps/wordpress/packages/generate.sh
@@ -6,13 +6,7 @@ set -u
 set -o pipefail
 set -x
 
-NIX_VERSION=$(nix --version|cut -d ' ' -f 3|cut -c -3)
-if [[ "$NIX_VERSION" > 2.3 ]]; then
-  nixFlags="--option experimental-features nix-command eval --raw --impure --expr"
-else
-  nixFlags="eval --raw"
-fi
-
+nixFlags="--option experimental-features nix-command eval --raw --impure --expr"
 export WP_VERSION=$(nix $nixFlags '(import <nixpkgs> {}).wordpress.version')
 
 PLUGINS=`cat wordpress-plugins.json | jq -r '.[]' | sed -z 's/\n/,/g;s/,$/\n/'`
diff --git a/pkgs/servers/web-apps/wordpress/packages/languages.json b/pkgs/servers/web-apps/wordpress/packages/languages.json
index 7e71d225f85e..d9fc99aad950 100644
--- a/pkgs/servers/web-apps/wordpress/packages/languages.json
+++ b/pkgs/servers/web-apps/wordpress/packages/languages.json
@@ -1,14 +1,14 @@
 {
   "de_DE": {
     "path": "de_DE",
-    "rev": "970135",
-    "sha256": "1kd05aihdcf8bqrci50wg4i61mqrjhd6z5d5yb05p4ivaiirak6x",
-    "version": "5.8"
+    "rev": "1010364",
+    "sha256": "0viir2hyfvf8vbnfz8hzijsbdqqqigd887risvdsy8w8ysd71f8r",
+    "version": "6.0"
   },
   "fr_FR": {
     "path": "fr_FR",
-    "rev": "968330",
-    "sha256": "12mzr1i2dl1hh7p93zda6af0xi49mw31v79gg0qgqsnhd5adrlgm",
-    "version": "5.8"
+    "rev": "1004765",
+    "sha256": "0g8h21hi4p0vl6pa57656lm508ycdyhpadq1liwk2d4x183avygh",
+    "version": "6.0"
   }
 }
diff --git a/pkgs/servers/web-apps/wordpress/packages/plugins.json b/pkgs/servers/web-apps/wordpress/packages/plugins.json
index 047b26d1a9dc..6746d21c6ee8 100644
--- a/pkgs/servers/web-apps/wordpress/packages/plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/plugins.json
@@ -18,16 +18,16 @@
     "version": "2.21.08.31"
   },
   "breeze": {
-    "path": "breeze/tags/2.0.10",
-    "rev": "2799885",
-    "sha256": "00d36s6ws8bd8qj33nq090lplw2fqj9zz1yzfky4w74lyabih0hw",
-    "version": "2.0.10"
+    "path": "breeze/tags/2.0.14",
+    "rev": "2822681",
+    "sha256": "1c47yw802yrkmbsa922xvh08x0wvcgqdy11j55qr4l9dsk9ljbv3",
+    "version": "2.0.14"
   },
   "co-authors-plus": {
-    "path": "co-authors-plus/tags/3.5.2",
-    "rev": "2735979",
-    "sha256": "0ph3iskixi2j6bsnlpd4x8wixzm2hbdzchnyfz9mxzzys93qb41k",
-    "version": "3.5.2"
+    "path": "co-authors-plus/tags/3.5.6",
+    "rev": "2819241",
+    "sha256": "02na4smh9mba8bpksmcbj6k8q2k0024ax40p1k7zs8s22s70nkc1",
+    "version": "3.5.6"
   },
   "code-syntax-block": {
     "path": "code-syntax-block/tags/3.1.1",
@@ -36,10 +36,10 @@
     "version": "3.1.1"
   },
   "cookie-notice": {
-    "path": "cookie-notice/tags/2.4.1",
-    "rev": "2790369",
-    "sha256": "1a1qnmi81z8c30d6zgcd5xqd08cxkq71g2hzb6xcbdv04036nf77",
-    "version": "2.4.1"
+    "path": "cookie-notice/tags/2.4.4",
+    "rev": "2833482",
+    "sha256": "03ip3yxg8151snbrzmyxxlflrlhdd9gppnlhjlsg46m5760c5bxw",
+    "version": "2.4.4"
   },
   "disable-xml-rpc": {
     "path": "disable-xml-rpc/tags/1.0.1",
@@ -48,16 +48,16 @@
     "version": "1.0.1"
   },
   "gutenberg": {
-    "path": "gutenberg/tags/14.3.1",
-    "rev": "2800224",
-    "sha256": "1irs8slis4vax8l5pnal6zlaxs6487xh84kq1c89azf9raqx4h0z",
-    "version": "14.3.1"
+    "path": "gutenberg/tags/14.8.4",
+    "rev": "2841225",
+    "sha256": "1nyyqrf61l17crw6pjq5pf9wa657sm0r85b0lxp0vzlpsfsvvw47",
+    "version": "14.8.4"
   },
   "jetpack": {
-    "path": "jetpack/tags/11.4",
-    "rev": "2794223",
-    "sha256": "123kfn6wn23sz7zv8yk8rszrxwnjgjfrm0cqpwmrs3h1plfqv7kg",
-    "version": "11.4"
+    "path": "jetpack/tags/11.6",
+    "rev": "2829451",
+    "sha256": "0hfsjcfd10mplsh4k78mmag9nh2zl0m42vrgrykdaw58zwjis2fj",
+    "version": "11.6"
   },
   "jetpack-lite": {
     "path": "jetpack-lite/tags/3.0.3",
@@ -72,10 +72,10 @@
     "version": "5.0.18"
   },
   "mailpoet": {
-    "path": "mailpoet/tags/3.101.0",
-    "rev": "2800580",
-    "sha256": "050ip4vd514nlfw69ax9x8acszlcsqzd7zw5bdvy1xk3dlva6fkb",
-    "version": "3.101.0"
+    "path": "mailpoet/tags/4.3.0",
+    "rev": "2836720",
+    "sha256": "0igaq34gq5ysk5ai39b641kx7rqsj052m6r55zl6z7xjpxhf37aw",
+    "version": "4.3.0"
   },
   "merge-minify-refresh": {
     "path": "merge-minify-refresh/trunk",
@@ -85,15 +85,15 @@
   },
   "opengraph": {
     "path": "opengraph/tags/1.11.0",
-    "rev": "2730257",
-    "sha256": "133mzlccbdpppps1aq83n2az4xzikak61k4rdzg9aax23l5ggss6",
+    "rev": "2815207",
+    "sha256": "08fs38gkrfy4i3gx5lpw95hhdqfnzybzxds2ipmpdildx31i9qy1",
     "version": "1.11.0"
   },
   "simple-login-captcha": {
-    "path": "simple-login-captcha/tags/1.3.3",
-    "rev": "2729196",
-    "sha256": "1wy9cbibbngjarc8c9qn4bil3qc8i0h2kz0k364zcsnfpwi8jk3c",
-    "version": "1.3.3"
+    "path": "simple-login-captcha/tags/1.3.4",
+    "rev": "2827561",
+    "sha256": "11lrhgyfas2gxdc8jfckzr9dr0i0cws4gz029gj9zi9n031fr5wc",
+    "version": "1.3.4"
   },
   "static-mail-sender-configurator": {
     "path": "static-mail-sender-configurator/tags/0.9.3",
@@ -102,10 +102,10 @@
     "version": "0.9.3"
   },
   "webp-converter-for-media": {
-    "path": "webp-converter-for-media/tags/5.3.1",
-    "rev": "2798010",
-    "sha256": "1flggxd6hw0ps3b0y32a2aj9g3zfpzbaiwzx1zn2s7zpxn508y1b",
-    "version": "5.3.1"
+    "path": "webp-converter-for-media/tags/5.6.1",
+    "rev": "2840699",
+    "sha256": "1srrlrwxkv00j0wj0br5xjzfgwa2n4n0qr6b7xyzavxf7v0lnm7q",
+    "version": "5.6.1"
   },
   "webp-express": {
     "path": "webp-express/tags/0.25.5",
@@ -114,28 +114,28 @@
     "version": "0.25.5"
   },
   "wordpress-seo": {
-    "path": "wordpress-seo/tags/19.8",
-    "rev": "2796969",
-    "sha256": "0vnj7b37s9rra2m957baz8ki4z6x6acl76wgx8yj2063823q0pl2",
-    "version": "19.8"
+    "path": "wordpress-seo/tags/19.13",
+    "rev": "2836498",
+    "sha256": "1ajfxw0fhx0lispcmlcm6wlgfml6kq2315gfdnlf41ai8rl3lpkh",
+    "version": "19.13"
   },
   "worker": {
-    "path": "worker/tags/4.9.14",
-    "rev": "2739771",
-    "sha256": "14bq99cdpdqp1vydhgk3n4gyi99w1b0x1xkz1rnalj0xgqiq19hd",
-    "version": "4.9.14"
+    "path": "worker/tags/4.9.16",
+    "rev": "2839308",
+    "sha256": "0dg3ibzjfxsg7qqk9fbinc9q2hz5iin1qidb7ggvd48y9rbjb2s9",
+    "version": "4.9.16"
   },
   "wp-change-email-sender": {
     "path": "wp-change-email-sender/trunk",
-    "rev": "2796798",
-    "sha256": "1wkj15vclbh4l38fkrmbmc4w7lapfydq9rrpn508ki19f4544dam",
+    "rev": "2812298",
+    "sha256": "1ibdj2yv572pk21pr313pdrqxi2f9vawwd0byb0s38224jjx4plh",
     "version": "1.0"
   },
   "wp-fastest-cache": {
-    "path": "wp-fastest-cache/tags/1.0.6",
-    "rev": "2793013",
-    "sha256": "14xqqnv1snc2nc4y7cc6mmjkfkds18lk4xh7x75cbhy5cd8nqx8x",
-    "version": "1.0.6"
+    "path": "wp-fastest-cache/tags/1.0.9",
+    "rev": "2833576",
+    "sha256": "00jajz49lqgcl83hkiis9qf3h4zh7xzpnwi17hrmnarrqss9z7q2",
+    "version": "1.0.9"
   },
   "wp-gdpr-compliance": {
     "path": "wp-gdpr-compliance/tags/2.0.20",
@@ -144,16 +144,16 @@
     "version": "2.0.20"
   },
   "wp-mail-smtp": {
-    "path": "wp-mail-smtp/tags/3.6.1",
-    "rev": "2795051",
-    "sha256": "14ry7302c4h7d7lrasiql9jiy3x54ylim3y7j5b633g5lyzadynl",
-    "version": "3.6.1"
+    "path": "wp-mail-smtp/tags/3.7.0",
+    "rev": "2834385",
+    "sha256": "1qrmdz2qb0qz2qf5zxf3vs3a1cgnpmi0xlbm7wpxq45bg6qziwzr",
+    "version": "3.7.0"
   },
   "wp-statistics": {
-    "path": "wp-statistics/tags/13.2.7",
-    "rev": "2803072",
-    "sha256": "001b9q8vmpj3rvlv2s8h7c9m2xvd58mcvcas99n4bmllzrxy2pji",
-    "version": "13.2.7"
+    "path": "wp-statistics/tags/13.2.10",
+    "rev": "2838980",
+    "sha256": "02wg8y4zfx0h87k38dy21gfys1g99r4dswwv6g308vflcml68ma1",
+    "version": "13.2.10"
   },
   "wp-user-avatars": {
     "path": "wp-user-avatars/trunk",
diff --git a/pkgs/servers/web-apps/wordpress/packages/themes.json b/pkgs/servers/web-apps/wordpress/packages/themes.json
index a67d0d9818ae..60e5af582f73 100644
--- a/pkgs/servers/web-apps/wordpress/packages/themes.json
+++ b/pkgs/servers/web-apps/wordpress/packages/themes.json
@@ -1,14 +1,14 @@
 {
   "twentytwentyone": {
-    "path": "twentytwentyone/1.6",
-    "rev": "168450",
-    "sha256": "0wfqdyd59hifnncjv59ywjak050gaggsvjx7r01agh44nzkr84fs",
-    "version": "1.6"
+    "path": "twentytwentyone/1.7",
+    "rev": "178738",
+    "sha256": "090j6xb2hpq4qjis4yismgzip893ihdqs5r58a13nngl17xilmxw",
+    "version": "1.7"
   },
   "twentytwentytwo": {
-    "path": "twentytwentytwo/1.2",
-    "rev": "168451",
-    "sha256": "0ry7h5bd9h97q38jmsgymm05dfml0ycdhqn7iskpdlc1nnrjrk04",
-    "version": "1.2"
+    "path": "twentytwentytwo/1.3",
+    "rev": "178733",
+    "sha256": "11lwmirh83yv8wlgacrb9w1qmczkfqxpnl3dn15n38z494kx7zdg",
+    "version": "1.3"
   }
 }
