From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenLDAP: All SSL/TLS BINDs fail in nixos-unstable
Date: Tue, 03 Oct 2023 17:11:27 +0000
Message-ID: <258833.c1745394784@nixpkgs.nixlore.dev>
In-Reply-To: <258833@nixpkgs.nixlore.dev>
References: <258833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258833#issuecomment-1745394784
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


A quick git diff of old vs new made trough the output of `nix derivation show`.
```diff
diff --git a/old b/old
index f12bfb5..53a3661 100644
--- a/old
+++ b/old
@@ -1,15 +1,15 @@
 {
-  "/nix/store/ya0qg4byhf4dfm8binyc6mj3ga95ia53-openldap-2.6.6.drv": {
+  "/nix/store/ab2n0b95wvw69b1qwbgcr4sfrf40si7c-openldap-2.6.6.drv": {
     "args": [
       "-e",
       "/nix/store/6xg259477c90a229xwmb53pdfkn6ig3g-default-builder.sh"
     ],
-    "builder": "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash",
+    "builder": "/nix/store/xdqlrixlspkks50m9b0mpvag65m3pf2w-bash-5.2-p15/bin/bash",
     "env": {
       "NIX_CFLAGS_COMPILE": "-DLDAPI_SOCK=\"/run/openldap/ldapi\"",
       "__structuredAttrs": "",
-      "buildInputs": "/nix/store/6d7sxfp6887909jy9plj46d4akyk11bf-cyrus-sasl-2.1.28-dev /nix/store/xfc1iw5qd3w74v36zyvrgn58ib18aka3-libsodium-1.0.18-dev /nix/store/nxz0vkhska9x8r74kn8ahz032w5qhd5r-libtool-2.4.7 /nix/store/ia7r2rss2w9clz2zxn5y4ir0zxbwkjhf-openssl-3.0.10-dev /nix/store/jx3kvf6mk8qdaw30dbpngwmgm4p23xdb-libxcrypt-4.4.36 /nix/store/6r5ykikpy53pqm9w6v9lmrn7l0cs8fkj-systemd-minimal-253.6-dev",
-      "builder": "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash",
+      "buildInputs": "/nix/store/dcy0206vpcg41gh49z2w1nsx9fy1nk7x-cyrus-sasl-2.1.28-dev /nix/store/a63rl5dwkrcfs28c2z82116kmylfgyzp-libsodium-1.0.18-dev /nix/store/kxxcmrl3c2sfsb1mzaifpvdwmrwp9mlm-libtool-2.4.7 /nix/store/77mzp589585q4z9gbbxj0xc13bnhi3vy-openssl-3.0.10-dev /nix/store/ml12av0bi52w2nyrpay8l47xwm1m6i7b-libxcrypt-4.4.36 /nix/store/5xsrqm7xk5myf4j74872w264hq3kx7p6-systemd-minimal-254.3-dev",
+      "builder": "/nix/store/xdqlrixlspkks50m9b0mpvag65m3pf2w-bash-5.2-p15/bin/bash",
       "cmakeFlags": "",
       "configureFlags": "--enable-argon2 --enable-crypt --enable-modules --enable-overlays",
       "depsBuildBuild": "",
@@ -20,8 +20,8 @@
       "depsHostHostPropagated": "",
       "depsTargetTarget": "",
       "depsTargetTargetPropagated": "",
-      "dev": "/nix/store/aj92051ifivp1sw7f397lnp2zzd4y870-openldap-2.6.6-dev",
-      "devdoc": "/nix/store/fny6g6qdc3xnvz1pmc00y3kd2khmbv38-openldap-2.6.6-devdoc",
+      "dev": "/nix/store/2mawi73rnlwjv63pam9r5fwkvav43z56-openldap-2.6.6-dev",
+      "devdoc": "/nix/store/vl3n7iplav5sdgf6gvhy5jiidj18j2lf-openldap-2.6.6-devdoc",
       "doCheck": "1",
       "doInstallCheck": "",
       "enableParallelBuilding": "1",
@@ -30,11 +30,11 @@
       "extraContribModules": "passwd/sha2 passwd/pbkdf2 passwd/totp",
       "installFlags": "prefix=/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9 sysconfdir=/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9/etc moduledir=/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9/lib/modules INSTALL=install",
       "makeFlags": "CC=cc STRIP= STRIP_OPTS= prefix=/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9 sysconfdir=/etc systemdsystemunitdir=/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9/lib/systemd/system moduledir=/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9/lib/modules mandir=/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9/share/man",
-      "man": "/nix/store/kdf8wzgwdfma3li5j9lfs8hjad786rjv-openldap-2.6.6-man",
+      "man": "/nix/store/s23idy5nz9ycg7v655h40kssby26vx8v-openldap-2.6.6-man",
       "mesonFlags": "",
       "name": "openldap-2.6.6",
-      "nativeBuildInputs": "/nix/store/08hqkrn6brn7ppxp9g9ic62sz5h5kf4m-groff-1.23.0",
-      "out": "/nix/store/i2yz1q1rcg3x57r7idmdd2fs6g9mf4d1-openldap-2.6.6",
+      "nativeBuildInputs": "/nix/store/sgzivprbkzkf80p9cqvpzmzlx1pn3w33-groff-1.23.0",
+      "out": "/nix/store/7k59wjbnn0gn3a4c4jbr7n1wlgiaxfiz-openldap-2.6.6",
       "outputs": "out dev man devdoc",
       "patches": "",
       "pname": "openldap",
@@ -46,40 +46,40 @@
       "propagatedBuildInputs": "",
       "propagatedNativeBuildInputs": "",
       "src": "/nix/store/6n99vq0mz5vwp51fcfk3jvspfcdv98vj-openldap-2.6.6.tgz",
-      "stdenv": "/nix/store/vr6wwdxkmyy44sg0gwxi10b8fc5zhwz0-stdenv-linux",
+      "stdenv": "/nix/store/3pfjacvdg9f491lfqc9qb2d0nknx73fb-stdenv-linux",
       "strictDeps": "",
       "system": "x86_64-linux",
       "version": "2.6.6"
     },
     "inputDrvs": {
-      "/nix/store/1f8zmnwhcwfn0v2h6lmx3yvzvcnmilgj-groff-1.23.0.drv": [
+      "/nix/store/18kyfc6pcp9cjznm3xqfq1wqm3121fkg-groff-1.23.0.drv": [
         "out"
       ],
-      "/nix/store/2k3imy713ahwf7xnz4basnjawkzdyyxv-libxcrypt-4.4.36.drv": [
-        "out"
-      ],
-      "/nix/store/87cicz1l2i50a3ya751q3mi5gy7yviqd-bash-5.2-p15.drv": [
-        "out"
-      ],
-      "/nix/store/aimybimhxr03ag6j9nlwak9dfvbw4jai-stdenv-linux.drv": [
-        "out"
+      "/nix/store/2mncq4sycx4vb03nl71m3p4yiyja6zd0-libsodium-1.0.18.drv": [
+        "dev"
       ],
-      "/nix/store/cnpic9576db6qvb17y2xq44yj21cwvqp-openldap-2.6.6.tgz.drv": [
+      "/nix/store/5gj6k8fy03ldflmhbq25fyp3d8wkzify-libtool-2.4.7.drv": [
         "out"
       ],
-      "/nix/store/d9nzzhy6908wjjisb7ij5fnrygwgl98v-systemd-minimal-253.6.drv": [
+      "/nix/store/5k6cq6y27yvg025nk0ln0kz3pb8ji567-openssl-3.0.10.drv": [
         "dev"
       ],
-      "/nix/store/djcf9a6siv0in0x6x8x4aq05i3xd17i9-libsodium-1.0.18.drv": [
+      "/nix/store/8qmpsyc3qj4gznnncz0p4imsfbaw7pi3-cyrus-sasl-2.1.28.drv": [
         "dev"
       ],
-      "/nix/store/gyckqx7widm1fmladqw38fc8f5qg74jb-cyrus-sasl-2.1.28.drv": [
+      "/nix/store/8xnvlln5vbipfzhpnv3qy6z52hksm14h-systemd-minimal-254.3.drv": [
         "dev"
       ],
-      "/nix/store/qcwdkar6145kiinvlps30a9qg162mgh2-openssl-3.0.10.drv": [
-        "dev"
+      "/nix/store/i38iknfjrrmq3xmn4b7kk5xni1f6vm9p-libxcrypt-4.4.36.drv": [
+        "out"
+      ],
+      "/nix/store/p3jc8aw45dza6h52v81j7lk69khckmcj-bash-5.2-p15.drv": [
+        "out"
+      ],
+      "/nix/store/pz6dilk87jrm5aa43h7brfdxz28brfg9-stdenv-linux.drv": [
+        "out"
       ],
-      "/nix/store/w6xgvb4mw0shqfdm5303py2yp5qd38y8-libtool-2.4.7.drv": [
+      "/nix/store/vmfr5q7mb25vlwy3vsjb7n264ksh1w3f-openldap-2.6.6.tgz.drv": [
         "out"
       ]
     },
@@ -89,16 +89,16 @@
     "name": "openldap-2.6.6",
     "outputs": {
       "dev": {
-        "path": "/nix/store/aj92051ifivp1sw7f397lnp2zzd4y870-openldap-2.6.6-dev"
+        "path": "/nix/store/2mawi73rnlwjv63pam9r5fwkvav43z56-openldap-2.6.6-dev"
       },
       "devdoc": {
-        "path": "/nix/store/fny6g6qdc3xnvz1pmc00y3kd2khmbv38-openldap-2.6.6-devdoc"
+        "path": "/nix/store/vl3n7iplav5sdgf6gvhy5jiidj18j2lf-openldap-2.6.6-devdoc"
       },
       "man": {
-        "path": "/nix/store/kdf8wzgwdfma3li5j9lfs8hjad786rjv-openldap-2.6.6-man"
+        "path": "/nix/store/s23idy5nz9ycg7v655h40kssby26vx8v-openldap-2.6.6-man"
       },
       "out": {
-        "path": "/nix/store/i2yz1q1rcg3x57r7idmdd2fs6g9mf4d1-openldap-2.6.6"
+        "path": "/nix/store/7k59wjbnn0gn3a4c4jbr7n1wlgiaxfiz-openldap-2.6.6"
       }
     },
     "system": "x86_64-linux"
```
