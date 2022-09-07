From: "Matias Scharager" <matias.scharager@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] smlnj: 110.95 -> 110.99.3
Date: Wed, 07 Sep 2022 20:22:32 +0000
Message-ID: <190186.patch.64704c1a3ced@nixpkgs.nixlore.dev>
In-Reply-To: <190186@nixpkgs.nixlore.dev>
References: <190186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190186/commits/64704c1a3cedbaae0231b5bf5e402d9b7c24b4af
X-GitHub-Login: pi314mm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/smlnj/default.nix  | 52 +++++++++----------
 .../compilers/smlnj/heap2exec.diff            |  3 +-
 2 files changed, 28 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/compilers/smlnj/default.nix b/pkgs/development/compilers/smlnj/default.nix
index 7f1311579892..32117e75b4d3 100644
--- a/pkgs/development/compilers/smlnj/default.nix
+++ b/pkgs/development/compilers/smlnj/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchurl, Libsystem }:
 let
-  version = "110.95";
+  version = "110.99.3";
   baseurl = "http://smlnj.cs.uchicago.edu/dist/working/${version}";
 
   arch = if stdenv.is64bit
@@ -8,9 +8,9 @@ let
     else "32";
 
   boot32 = { url = "${baseurl}/boot.x86-unix.tgz";
-             sha256 = "07bcrvjphyin1ygjbymcqhd1mbfk4hff82wmxcllh77lr28l5dxf"; };
+             sha256 = "1id0ymxispdfspm10g4d1l3jc15hp3l8zm9y6qcw39cd4pibj5rm"; };
   boot64 = { url = "${baseurl}/boot.amd64-unix.tgz";
-             sha256 = "1zn96a83kb6bn6228yfjsvb58m2qxw9k4j3qz0p9c8za479w4ch6"; };
+             sha256 = "00v6n7wkm9s2ldica9h85z7hcrbvdpii9h0raqbgxniljhx4fr1l"; };
 
   bootBinary = if stdenv.is64bit
                then boot64
@@ -18,28 +18,28 @@ let
 
   sources = map fetchurl [
     bootBinary
-    { url = "${baseurl}/config.tgz";              sha256 = "09srqxkxl86iaz6l6dz83c1apsac0pxpfq6b74i6l0nfl261jibw"; }
-    { url = "${baseurl}/cm.tgz";                  sha256 = "0gh8inrb07z597axw8qipwyx52m8nac5d5r0rvgzvdnnjg9nr9zy"; }
-    { url = "${baseurl}/compiler.tgz";            sha256 = "1kk6jwzyc261l5nii3n8rwccmgvcj1mg5fgycfsfsiyyy1v8xfx7"; }
-    { url = "${baseurl}/runtime.tgz";             sha256 = "17i069h5cv411sgzx3ynlf4v3wlrxiba9bwy1b0x0cyhs879kppc"; }
-    { url = "${baseurl}/system.tgz";              sha256 = "0s8ij3wfxpjrmrwxrgrirfxjj8vkda6l32j88al5q1ic3ncwc58s"; }
-    { url = "${baseurl}/MLRISC.tgz";              sha256 = "1v2d3gjxrcgc95x5glqcw0nfp13aapkcw03fyi70m3k1yc61izmz"; }
-    { url = "${baseurl}/smlnj-lib.tgz";           sha256 = "04i11ki8v9s7yz3lg6b0djhi03zzkzav0b5cr81ypxlkmf4hh6bp"; }
-    { url = "${baseurl}/old-basis.tgz";           sha256 = "1ryqpy0n7c9gd995ndmjvaci74f95nr8n1jjgm28yd1sn7hnavhi"; }
-    { url = "${baseurl}/ckit.tgz";                sha256 = "18mcs3j8c5gq9cmck7r175am60blaznqmhzyir622yfc8fpw1map"; }
-    { url = "${baseurl}/nlffi.tgz";               sha256 = "16mrl5aqbgsgljxa3z8kj5max9drddml34bq7rn1i78594jfvkwk"; }
-    { url = "${baseurl}/cml.tgz";                 sha256 = "00x784nv1pi6534k3vva26i9qx84cvw242vgwbs5020zkm6gvrmn"; }
-    { url = "${baseurl}/eXene.tgz";               sha256 = "143825h36v6z77kwvrvpszgwnhmjs3yldb18i9z4lwkqfb4kn7f7"; }
-    { url = "${baseurl}/ml-lpt.tgz";              sha256 = "17ly9h9ry8r94dx6lkas6w2cxknwkpma4z9pj8rgzmd3w6qm7j1z"; }
-    { url = "${baseurl}/ml-lex.tgz";              sha256 = "1ja3l2kiq17754c58mwdiqi25f7ax0cji2wk0vq4872iwwxc22px"; }
-    { url = "${baseurl}/ml-yacc.tgz";             sha256 = "1m48nkwvw87yg39sjihlw8na5m34bzz3d4zpfbjaj2f75fkjy3jf"; }
-    { url = "${baseurl}/ml-burg.tgz";             sha256 = "13nbvbah7bn8gjm4gi41m412vpl69wd6d3x3wzbb6xpia9vm4z4j"; }
-    { url = "${baseurl}/pgraph.tgz";              sha256 = "1aizkl8avz01kx221xy5z7a1a1b5xqn2hrk66wr8d0iav2nh5c98"; }
-    { url = "${baseurl}/trace-debug-profile.tgz"; sha256 = "1c80xgck9sb2rm554nfg4f5mpjkdbrwkcx88pj120056225l10vx"; }
-    { url = "${baseurl}/heap2asm.tgz";            sha256 = "1n68drd7as5dy20ccfvgd9cmnhfpfvz7g3f0gc8kpaqaz3vpy36g"; }
-    { url = "${baseurl}/smlnj-c.tgz";             sha256 = "1b6svh2kk5211rq73fdwx3sf80d2rshf0dmkkrq5mw4852nzqz3p"; }
-    { url = "${baseurl}/doc.tgz";                 sha256 = "021yzhy9maypq4ahz0d0qpr601spndg583fn9mapv6rl42kwhjq6"; }
-    { url = "${baseurl}/asdl.tgz";                sha256 = "0nqavqcbidwnphbbwjrxhpy8glbyad51wy0cpqimbsw3sgns0zkd"; }
+    { url = "${baseurl}/config.tgz";              sha256 = "15s18kg5bq0hfl9lwlrp845qqvg6s124ankbcsr18hf8c7s68hn0"; }
+    { url = "${baseurl}/cm.tgz";                  sha256 = "0yw4ff1v1lbzg2xv8n1r56ik8x57q0z0rm3d0r62msahqf7fv7s9"; }
+    { url = "${baseurl}/compiler.tgz";            sha256 = "1fjgrz8ar9nci55k7bfz0i49w4gqgg0g7w26pwfzhz8icq5y0a6l"; }
+    { url = "${baseurl}/runtime.tgz";             sha256 = "080pa8m8s017mv3r1q9z34i011f895rnzj115z8miw1a17ba2bsd"; }
+    { url = "${baseurl}/system.tgz";              sha256 = "1bc6cjc0l7sd6dal3l0kjipph6c2kgm8xn9gj0a2kzz3r4gyb96j"; }
+    { url = "${baseurl}/MLRISC.tgz";              sha256 = "0d059vchzbk8xmhd2hsh0vds00p0x7wg9w8wk6jx0x4sjhf10xsn"; }
+    { url = "${baseurl}/smlnj-lib.tgz";           sha256 = "1ig1v1hr8h8rbfiynsgkimmnwpbfgl48zwi9hhl9hqbcfiax1g65"; }
+    { url = "${baseurl}/old-basis.tgz";           sha256 = "0ikb2j61r11xym6i9cwfrc63x16sq1c59cnqh8nhj62bb3rnjaq0"; }
+    { url = "${baseurl}/ckit.tgz";                sha256 = "1rdjf6sk5rw9y3n14x3mvnmjhrbn5qjvizy2lrsx1yzagd41854b"; }
+    { url = "${baseurl}/nlffi.tgz";               sha256 = "0qrgzpm74wh089avw17w8afyj8chfl84y9mkd653vkn9744cyk8m"; }
+    { url = "${baseurl}/cml.tgz";                 sha256 = "0lkpzzzh66yg21745v0wzb7bwr83z3swdd09rad5nfmx5zk2r9w3"; }
+    { url = "${baseurl}/eXene.tgz";               sha256 = "120n3475m1hvipyn55l6169hgc5bzsgb8p0bi1mk1yylf77cj7lq"; }
+    { url = "${baseurl}/ml-lpt.tgz";              sha256 = "12pp90yl0dxfp3a7373ba00fjvpbyy8mxfml5qfpqr8r04k4fx4k"; }
+    { url = "${baseurl}/ml-lex.tgz";              sha256 = "1vmq99f98y5md5rab3qi4w6k9ar4jhsgvpyy1ml663jr6barfl4y"; }
+    { url = "${baseurl}/ml-yacc.tgz";             sha256 = "0jbkih9dmkpzz1833blc10nbgnkd1w3b0xshq8z88208wza8m2i1"; }
+    { url = "${baseurl}/ml-burg.tgz";             sha256 = "182a1p9vj2pf6ms6ysz26dc0p1gwnqiissn3wv8g7ysh3lyksllf"; }
+    { url = "${baseurl}/pgraph.tgz";              sha256 = "0w8d2dsw94d0xb5kigz7mvnznapgl095n88f62zr288lg5f3094f"; }
+    { url = "${baseurl}/trace-debug-profile.tgz"; sha256 = "0xpm07gcxbh0pypn7x7qb8030q9bz8nmh99k928vkrxrql4snw8x"; }
+    { url = "${baseurl}/heap2asm.tgz";            sha256 = "0yc6d7gipr9i6x751j5rv1zcrhdwmwpyc6sk1fvnjpl9d1fzdwmg"; }
+    { url = "${baseurl}/smlnj-c.tgz";             sha256 = "1zi4mw52hqin8y4j5x77b5ydc05n3aw6ayb034q9vbs3sj9lvzsd"; }
+    { url = "${baseurl}/doc.tgz";                 sha256 = "08w45msvv1p8945ghsqsz418fvaxrvxacvaijfb54d2baqahnzss"; }
+    { url = "${baseurl}/asdl.tgz";                sha256 = "02kh75l3scfs2rmznyir6fq7c9wkh8iw7n9p3545xf955qkbs5iy"; }
   ];
 in stdenv.mkDerivation {
   pname = "smlnj";
@@ -48,7 +48,7 @@ in stdenv.mkDerivation {
   inherit sources;
 
   patchPhase = ''
-    sed -i '/PATH=/d' config/_arch-n-opsys base/runtime/config/gen-posix-names.sh
+    sed -i '/^PATH=/d' config/_arch-n-opsys base/runtime/config/gen-posix-names.sh
     echo SRCARCHIVEURL="file:/$TMP" > config/srcarchiveurl
     patch --verbose config/_heap2exec ${./heap2exec.diff}
   '' + lib.optionalString stdenv.isDarwin ''
diff --git a/pkgs/development/compilers/smlnj/heap2exec.diff b/pkgs/development/compilers/smlnj/heap2exec.diff
index ef21a8e7f072..3d8808934d42 100644
--- a/pkgs/development/compilers/smlnj/heap2exec.diff
+++ b/pkgs/development/compilers/smlnj/heap2exec.diff
@@ -2,8 +2,9 @@
      BIN_DIR=${SMLNJ_HOME}/bin
  fi
  
--ARCH_N_OPSYS=`"$BIN_DIR/.arch-n-opsys $SIZE_OPT"`
+-ARCH_N_OPSYS=`"$BIN_DIR/.arch-n-opsys" $SIZE_OPT`
 +ARCH_N_OPSYS=`$BIN_DIR/.arch-n-opsys $SIZE_OPT`
  if [ "$?" != "0" ]; then
  	die "unable to determine architecture/operating system"
  fi
+ 
