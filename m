From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] smlnj: 110.95 -> 110.99.2
Date: Sun, 29 May 2022 14:48:30 +0000
Message-ID: <175304.patch.27783db691f6@nixpkgs.nixlore.dev>
In-Reply-To: <175304@nixpkgs.nixlore.dev>
References: <175304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175304/commits/27783db691f605b93c4fde9cfd049c5ace562e25
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://smlnj.org/dist/working/110.99.2/HISTORY.html
---
 pkgs/development/compilers/smlnj/default.nix  | 64 ++++++++++---------
 .../compilers/smlnj/heap2exec.diff            |  9 ---
 2 files changed, 33 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/development/compilers/smlnj/heap2exec.diff

diff --git a/pkgs/development/compilers/smlnj/default.nix b/pkgs/development/compilers/smlnj/default.nix
index 7f1311579892..03bdbccd81b4 100644
--- a/pkgs/development/compilers/smlnj/default.nix
+++ b/pkgs/development/compilers/smlnj/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchurl, Libsystem }:
+{ lib, stdenv, fetchurl, Libsystem, coreutils }:
 let
-  version = "110.95";
+  version = "110.99.2";
   baseurl = "http://smlnj.cs.uchicago.edu/dist/working/${version}";
 
   arch = if stdenv.is64bit
@@ -8,9 +8,9 @@ let
     else "32";
 
   boot32 = { url = "${baseurl}/boot.x86-unix.tgz";
-             sha256 = "07bcrvjphyin1ygjbymcqhd1mbfk4hff82wmxcllh77lr28l5dxf"; };
+             sha256 = "sha256-mK1NlYrT+Kiy9Qk9K4cgL/8HzuGXtgJC8GwfNF7A7YQ="; };
   boot64 = { url = "${baseurl}/boot.amd64-unix.tgz";
-             sha256 = "1zn96a83kb6bn6228yfjsvb58m2qxw9k4j3qz0p9c8za479w4ch6"; };
+             sha256 = "sha256-zkmZhaiHA7ubn6eZVoyU6QWl0vwXVLqIEh6M2zX6ajE="; };
 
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
+    { url = "${baseurl}/config.tgz";              sha256 = "sha256-T9uyr2JmM3FayJqsvf8xGJcyVOteQ7UOQHsa07IDBus="; }
+    { url = "${baseurl}/cm.tgz";                  sha256 = "sha256-TEJsTJNchzB0anKmKjfSC0ekj5Ym2kzEgtv7nWby/iA="; }
+    { url = "${baseurl}/compiler.tgz";            sha256 = "sha256-1uJtqGqFQxPjSyRTyObpE7Tq/se4qxLye7gBtWLNO5E="; }
+    { url = "${baseurl}/runtime.tgz";             sha256 = "sha256-g3mRgv34GGqkX3exV6rGZvr9Tlbhj5u6DimPKDI+eDA="; }
+    { url = "${baseurl}/system.tgz";              sha256 = "sha256-6gMLRg6VqKUDsaR3FRVKlGd6u/adypv0Ri7FnyC21Ck="; }
+    { url = "${baseurl}/MLRISC.tgz";              sha256 = "sha256-5FyNyObdaIry5Evz6EBHzLj+EM5wYeiRToBbfPJRb84="; }
+    { url = "${baseurl}/smlnj-lib.tgz";           sha256 = "sha256-AdDGDRTWfYfulycjUvB7Nx7EGdl8Lug29WMCVOzD25E="; }
+    { url = "${baseurl}/old-basis.tgz";           sha256 = "sha256-wbrQ3JKkuTNq5wdUkOgbpA+2y1JZ2b5l5zM03zVQR4Y="; }
+    { url = "${baseurl}/ckit.tgz";                sha256 = "sha256-OFpk1aFs3Wzm5tg369w2auqPEBoQQ1k+m99k6MSSbrk="; }
+    { url = "${baseurl}/nlffi.tgz";               sha256 = "sha256-sj5WtaFg3vkvaer2PcCeoujIb2lrBkTCga6XJPo5v1w="; }
+    { url = "${baseurl}/cml.tgz";                 sha256 = "sha256-lvG2ox8g1XtYyisDqXGChIA8aw52Pk0nh90qXpWCrI8="; }
+    { url = "${baseurl}/eXene.tgz";               sha256 = "sha256-iyf6c5PjadgrWKmgXwsYOPxz6/JJVZSgKEkFBSi2mlw="; }
+    { url = "${baseurl}/ml-lpt.tgz";              sha256 = "sha256-b+Hifbe3l2NVANF26lckURX5I0IbG6//bVeV9OjbAFQ="; }
+    { url = "${baseurl}/ml-lex.tgz";              sha256 = "sha256-TAoaVCSGsOSBnBFXMWkzDyTHTt2btBOdLTA4Jjkusd4="; }
+    { url = "${baseurl}/ml-yacc.tgz";             sha256 = "sha256-d4QOGRQglLKTcWljdaQ5As6OBq8iJ30Lmigjm0MViv4="; }
+    { url = "${baseurl}/ml-burg.tgz";             sha256 = "sha256-/Xwa2SDkMmVhGrFlztrM21Ae5pN/engT6OMIpZVWmJE="; }
+    { url = "${baseurl}/pgraph.tgz";              sha256 = "sha256-aZZF4Eqo9CIiubH4TiELqwu228OR1GL7nYUp2oPZbqA="; }
+    { url = "${baseurl}/trace-debug-profile.tgz"; sha256 = "sha256-KKiI5vi7aCpNbhIgGLAq5N8c+uvonFO/vHWQPAMqHMw="; }
+    { url = "${baseurl}/heap2asm.tgz";            sha256 = "sha256-NtUAETwkNvjR6IgQqBP/P48ah8bOVB4AAbA/y5QgOl0="; }
+    { url = "${baseurl}/smlnj-c.tgz";             sha256 = "sha256-tdscblcHK8wqm29V8r5M7CP8MQIzhBuAlGL68qANixQ="; }
+    { url = "${baseurl}/doc.tgz";                 sha256 = "sha256-EmF3uKoBnyCF19dbuQmljhoLgIwoBnZ++9wc2Xr+ZWg="; }
+    { url = "${baseurl}/asdl.tgz";                sha256 = "sha256-FayP8n3qmjP/tFLWBo2ib0RTjaqdupfM0m3WW1wTTVU="; }
   ];
 in stdenv.mkDerivation {
   pname = "smlnj";
@@ -48,15 +48,16 @@ in stdenv.mkDerivation {
   inherit sources;
 
   patchPhase = ''
-    sed -i '/PATH=/d' config/_arch-n-opsys base/runtime/config/gen-posix-names.sh
+    substituteInPlace base/runtime/config/gen-posix-names.sh \
+      --replace "PATH=/bin:/usr/bin" ""
     echo SRCARCHIVEURL="file:/$TMP" > config/srcarchiveurl
-    patch --verbose config/_heap2exec ${./heap2exec.diff}
   '' + lib.optionalString stdenv.isDarwin ''
     # Locate standard headers like <unistd.h>
-    substituteInPlace base/runtime/config/gen-posix-names.sh \
-      --replace "\$SDK_PATH/usr" "${Libsystem}"
+    sed -i 's|XCODE_SDK_PATH=.*|XCODE_SDK_PATH=${Libsystem}|; s|XCODE_DEV_PATH=.*|XCODE_DEV_PATH=${Libsystem}|; s|INCLFILE=.*|INCLFILE=${Libsystem}/include/unistd.h|' base/runtime/config/gen-posix-names.sh
   '';
 
+  nativeBuildInputs = lib.optionals stdenv.isLinux [ coreutils ];
+
   unpackPhase = ''
     for s in $sources; do
       b=$(basename $s)
@@ -83,7 +84,8 @@ in stdenv.mkDerivation {
 
   meta = with lib; {
     description = "Standard ML of New Jersey, a compiler";
-    homepage    = "http://smlnj.org";
+    homepage    = "https://smlnj.org/";
+    changelog   = "https://smlnj.org/dist/working/${version}/HISTORY.html";
     license     = licenses.bsd3;
     platforms   = [ "x86_64-linux" "i686-linux" "x86_64-darwin" ];
     maintainers = with maintainers; [ thoughtpolice ];
diff --git a/pkgs/development/compilers/smlnj/heap2exec.diff b/pkgs/development/compilers/smlnj/heap2exec.diff
deleted file mode 100644
index ef21a8e7f072..000000000000
--- a/pkgs/development/compilers/smlnj/heap2exec.diff
+++ /dev/null
@@ -1,9 +0,0 @@
-@@ -35,7 +35,7 @@
-     BIN_DIR=${SMLNJ_HOME}/bin
- fi
- 
--ARCH_N_OPSYS=`"$BIN_DIR/.arch-n-opsys $SIZE_OPT"`
-+ARCH_N_OPSYS=`$BIN_DIR/.arch-n-opsys $SIZE_OPT`
- if [ "$?" != "0" ]; then
- 	die "unable to determine architecture/operating system"
- fi
