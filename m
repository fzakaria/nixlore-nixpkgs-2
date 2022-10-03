From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbsd: 9.2 -> 9.3
Date: Mon, 03 Oct 2022 21:56:27 +0000
Message-ID: <194299.patch.ca0f856a72c9@nixpkgs.nixlore.dev>
In-Reply-To: <194299@nixpkgs.nixlore.dev>
References: <194299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194299/commits/ca0f856a72c9df2286dae0a3f78d02fd48ff1249
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/netbsd/default.nix | 194 ++++++++++++------------
 1 file changed, 97 insertions(+), 97 deletions(-)

diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
index 25ac9ce451cc..2478ac85f9eb 100644
--- a/pkgs/os-specific/bsd/netbsd/default.nix
+++ b/pkgs/os-specific/bsd/netbsd/default.nix
@@ -137,8 +137,8 @@ in lib.makeScopeWithSplicing
   ##
   makeMinimal = mkDerivation {
     path = "tools/make";
-    sha256 = "0fh0nrnk18m613m5blrliq2aydciv51qhc0ihsj4k63incwbk90n";
-    version = "9.2";
+    sha256 = "sha256-FqS5OLNxmEmkhhEwiEPZkTWvBI4001XqCKaiMG22ADo=";
+    version = "9.3";
 
     buildInputs = with self; [];
     nativeBuildInputs = with buildPackages.netbsd; [ bsdSetupHook netbsdSetupHook rsync ];
@@ -173,11 +173,11 @@ in lib.makeScopeWithSplicing
   };
 
   compat = mkDerivation (let
-    version = "9.2";
+    version = "9.3";
     commonDeps = [ zlib ];
   in {
     path = "tools/compat";
-    sha256 = "1vsxg7136nlhc72vpa664vs22874xh7ila95nkmsd8crn3z3cyn0";
+    sha256 = "wHo2/rCZoabrtCUpGg/s5CAh9CbGqLvFYZBaM8J5Xe8=";
     inherit version;
 
     setupHooks = [
@@ -273,9 +273,9 @@ in lib.makeScopeWithSplicing
         --subst-var-by version ${version}
     '';
     extraPaths = with self; [ include.src libc.src libutil.src
-      (fetchNetBSD "external/bsd/flex" "9.2" "0h98jpfj7vx5zh7vd7bk6b1hmzgkcb757a8j6d9zgygxxv13v43m")
-      (fetchNetBSD "sys/sys" "9.2" "0zawhw51klaigqqwkx0lzrx3mim2jywrc24cm7c66qsf1im9awgd")
-      (fetchNetBSD "common/include/rpc/types.h" "9.2" "0n2df12mlc3cbc48jxq35yzl1y7ghgpykvy7jnfh898rdhac7m9a")
+      (fetchNetBSD "external/bsd/flex" "9.3" "dZA9wu79+fdTMxKpU85i8/0KwzJznbYP/KXvI92VKEE=")
+      (fetchNetBSD "sys/sys" "9.3" "pgo1/fHIrYGC7/zHZ6SDJLcsEiPs/fR3rRHJI7CXZxo=")
+      (fetchNetBSD "common/include/rpc/types.h" "9.3" "KtXDFGwZJQSdlcfv6e+D7/hAvy8Dd4kIW2wwWkVwTVg=")
     ] ++ libutil.extraPaths ++ _mainLibcExtraPaths;
   });
 
@@ -288,8 +288,8 @@ in lib.makeScopeWithSplicing
     xinstall "$@"
   ''; in mkDerivation {
     path = "usr.bin/xinstall";
-    version = "9.2";
-    sha256 = "1f6pbz3qv1qcrchdxif8p5lbmnwl8b9nq615hsd3cyl4avd5bfqj";
+    version = "9.3";
+    sha256 = "sha256-ErtV2laEejaahiUYbNNClNu6aLnIxd4gywyHjcdf17g=";
     extraPaths = with self; [ mtree.src make.src ];
     nativeBuildInputs = with buildPackages.netbsd; [
       bsdSetupHook netbsdSetupHook
@@ -314,16 +314,16 @@ in lib.makeScopeWithSplicing
   fts = mkDerivation {
     pname = "fts";
     path = "include/fts.h";
-    sha256 = "01d4fpxvz1pgzfk5xznz5dcm0x0gdzwcsfm1h3d0xc9kc6hj2q77";
-    version = "9.2";
+    sha256 = "sha256-52AhoWEzsQ7agKE6zfhvD3RQWSvf/l6m+++Gv/t1pAU=";
+    version = "9.3";
     nativeBuildInputs = with buildPackages.netbsd; [
       bsdSetupHook netbsdSetupHook rsync
     ];
     propagatedBuildInputs = with self; compatIfNeeded;
     extraPaths = with self; [
-      (fetchNetBSD "lib/libc/gen/fts.c" "9.2" "1a8hmf26242nmv05ipn3ircxb0jqmmi66rh78kkyi9vjwkfl3qn7")
-      (fetchNetBSD "lib/libc/include/namespace.h" "9.2" "0kksr3pdwdc1cplqf5z12ih4cml6l11lqrz91f7hjjm64y7785kc")
-      (fetchNetBSD "lib/libc/gen/fts.3" "9.2" "1asxw0n3fhjdadwkkq3xplfgqgl3q32w1lyrvbakfa3gs0wz5zc1")
+      (fetchNetBSD "lib/libc/gen/fts.c" "9.3" "x+JB3eRyp+jnRAdmY2KtWILVWY7D3ljArlYQYYSrEKk=")
+      (fetchNetBSD "lib/libc/include/namespace.h" "9.3" "bBZ0jiemSgmPC+lnTEOghlZGYBThF4fpZYE13u7Iek4=")
+      (fetchNetBSD "lib/libc/gen/fts.3" "9.3" "gf3yOdBvKDfV2tnTwMXAgz78HL194Dl5U01CNyzgXas=")
     ];
     skipIncludesPhase = true;
     buildPhase = ''
@@ -350,8 +350,8 @@ in lib.makeScopeWithSplicing
   # Don't add this to nativeBuildInputs directly.  Use statHook instead.
   stat = mkDerivation {
     path = "usr.bin/stat";
-    version = "9.2";
-    sha256 = "18nqwlndfc34qbbgqx5nffil37jfq9aw663ippasfxd2hlyc106x";
+    version = "9.3";
+    sha256 = "sha256-3YDAPIWidafVvXEYw1XCTp5Bo3O2dPzWwmQw1yzl2KI=";
     nativeBuildInputs = with buildPackages.netbsd; [
       bsdSetupHook netbsdSetupHook
       makeMinimal
@@ -372,8 +372,8 @@ in lib.makeScopeWithSplicing
 
   tsort = mkDerivation {
     path = "usr.bin/tsort";
-    version = "9.2";
-    sha256 = "1dqvf9gin29nnq3c4byxc7lfd062pg7m84843zdy6n0z63hnnwiq";
+    version = "9.3";
+    sha256 = "OHJr4TAfWOPbHwQRVM+7woDm6GHdL8IGtjYJG19yG7c=";
     nativeBuildInputs = with buildPackages.netbsd; [
       bsdSetupHook netbsdSetupHook
       makeMinimal
@@ -383,8 +383,8 @@ in lib.makeScopeWithSplicing
 
   lorder = mkDerivation {
     path = "usr.bin/lorder";
-    version = "9.2";
-    sha256 = "0rjf9blihhm0n699vr2bg88m4yjhkbxh6fxliaay3wxkgnydjwn2";
+    version = "9.3";
+    sha256 = "sha256-wnLZvH2z8+GVirQ7A/uaUHpSEXpL5J2SsaBCGOlKTmY=";
     nativeBuildInputs = with buildPackages.netbsd; [
       bsdSetupHook netbsdSetupHook
       makeMinimal
@@ -400,8 +400,8 @@ in lib.makeScopeWithSplicing
   ##
   make = mkDerivation {
     path = "usr.bin/make";
-    sha256 = "0vi73yicbmbp522qzqvd979cx6zm5jakhy77xh73c1kygf8klccs";
-    version = "9.2";
+    sha256 = "sha256-mjE6kXt+BjYO7Od4OJUs9ZvO0klt44+FKHfVxaIfJ24=";
+    version = "9.3";
 
    postPatch = ''
      substituteInPlace $BSDSRCDIR/share/mk/bsd.doc.mk \
@@ -453,72 +453,72 @@ in lib.makeScopeWithSplicing
       make -C $BSDSRCDIR/share/mk FILESDIR=$out/share/mk install
     '';
     extraPaths = [
-      (fetchNetBSD "share/mk" "9.2" "0w9x77cfnm6zwy40slradzi0ip9gz80x6lk7pvnlxzsr2m5ra5sy")
+      (fetchNetBSD "share/mk" "9.3" "XheVSxVZ/07tvmdS0wH6L90I4m8qUw2I599U69g5PXE=")
     ];
   };
 
   mtree = mkDerivation {
     path = "usr.sbin/mtree";
-    version = "9.2";
-    sha256 = "04p7w540vz9npvyb8g8hcf2xa05phn1y88hsyrcz3vwanvpc0yv9";
+    version = "9.3";
+    sha256 = "aXvA7raK7/FZ9hoi5IOFtwDVhWMQPbT8vjb9DUjh5xI=";
     extraPaths = with self; [ mknod.src ];
   };
 
   mknod = mkDerivation {
     path = "sbin/mknod";
-    version = "9.2";
-    sha256 = "1d9369shzwgixz3nph991i8q5vk7hr04py3n9avbfbhzy4gndqs2";
+    version = "9.3";
+    sha256 = "QuNmH/EfLre2Snb4S0CGZ+6CUQwpwWvH7/HxD3UyI7U=";
   };
 
   getent = mkDerivation {
     path = "usr.bin/getent";
-    sha256 = "1qngywcmm0y7nl8h3n8brvkxq4jw63szbci3kc1q6a6ndhycbbvr";
-    version = "9.2";
+    sha256 = "ea/FPGzWKIMDmyOy9fUwXBLc584L2QERtceDWhn3z+I=";
+    version = "9.3";
     patches = [ ./getent.patch ];
   };
 
   getconf = mkDerivation {
     path = "usr.bin/getconf";
-    sha256 = "122vslz4j3h2mfs921nr2s6m078zcj697yrb75rwp2hnw3qz4s8q";
-    version = "9.2";
+    sha256 = "GGny8eAWistzOSv7k4xkHx1QjRbZBpG0qwIOST7VW4g=";
+    version = "9.3";
   };
 
   locale = mkDerivation {
     path = "usr.bin/locale";
-    version = "9.2";
-    sha256 = "0kk6v9k2bygq0wf9gbinliqzqpzs9bgxn0ndyl2wcv3hh2bmsr9p";
+    version = "9.3";
+    sha256 = "N2Vdl4BwbMYF9c0C299K+l/8caQ2rpccB/j5JWbaZk4=";
     patches = [ ./locale.patch ];
     NIX_CFLAGS_COMPILE = "-DYESSTR=__YESSTR -DNOSTR=__NOSTR";
   };
 
   rpcgen = mkDerivation {
     path = "usr.bin/rpcgen";
-    version = "9.2";
-    sha256 = "1kfgfx54jg98wbg0d95p0rvf4w0302v8fz724b0bdackdsrd4988";
+    version = "9.3";
+    sha256 = "CCXSsm6TqbbAIuJ8h7YAA3Didga3pAbe4ig9SUp3z80=";
   };
 
   genassym = mkDerivation {
     path = "usr.bin/genassym";
-    version = "9.2";
-    sha256 = "1acl1dz5kvh9h5806vkz2ap95rdsz7phmynh5i3x5y7agbki030c";
+    version = "9.3";
+    sha256 = "DAwQ53rq+NJHLND6Cu/5uuWSrhJ/bgNQgQnuWX4LlKk=";
   };
 
   gencat = mkDerivation {
     path = "usr.bin/gencat";
-    version = "9.2";
-    sha256 = "0gd463x1hg36bhr7y0xryb5jyxk0z0g7xvy8rgk82nlbnlnsbbwb";
+    version = "9.3";
+    sha256 = "i6+lLbWLWoHmy8jvfh74YHYvy/K5A38yXGY8GPowpD0=";
   };
 
   nbperf = mkDerivation {
     path = "usr.bin/nbperf";
-    version = "9.2";
-    sha256 = "1nxc302vgmjhm3yqdivqyfzslrg0vjpbss44s74rcryrl19mma9r";
+    version = "9.3";
+    sha256 = "OalaU6DZZ5bJ0YRova7c4GWqv/N4x4b9qFDWtwUYrNs=";
   };
 
   tic = mkDerivation {
     path = "tools/tic";
-    version = "9.2";
-    sha256 = "092y7db7k4kh2jq8qc55126r5qqvlb8lq8mhmy5ipbi36hwb4zrz";
+    version = "9.3";
+    sha256 = "P3+yODQjrhuLr7AiTNGiG+OSjQilMIywFHCSeVY7XiQ=";
     HOSTPROG = "tic";
     buildInputs = with self; compatIfNeeded;
     nativeBuildInputs = with buildPackages.netbsd; [
@@ -529,29 +529,29 @@ in lib.makeScopeWithSplicing
     makeFlags = defaultMakeFlags ++ [ "TOOLDIR=$(out)" ];
     extraPaths = with self; [
       libterminfo.src
-      (fetchNetBSD "usr.bin/tic" "9.2" "1mwdfg7yx1g43ss378qsgl5rqhsxskqvsd2mqvrn38qw54i8v5i1")
-      (fetchNetBSD "tools/Makefile.host" "9.2" "15b4ab0n36lqj00j5lz2xs83g7l8isk3wx1wcapbrn66qmzz2sxy")
+      (fetchNetBSD "usr.bin/tic" "9.3" "IZaNIikco2HzxlU0vfHUXUOcC30aozO0HuSF7s9zjdc=")
+      (fetchNetBSD "tools/Makefile.host" "9.3" "vmvxf8XG2LyuYjx0PqaOiJ43kO7i0yIBkJiaYcFSZJU=")
     ];
   };
 
   uudecode = mkDerivation {
     path = "usr.bin/uudecode";
-    version = "9.2";
-    sha256 = "00a3zmh15pg4vx6hz0kaa5mi8d2b1sj4h512d7p6wbvxq6mznwcn";
+    version = "9.3";
+    sha256 = "lnH7q8F9L27uaSIUSKQOSzQUa1Fqgg9N3+TdEmD9QwE=";
     NIX_CFLAGS_COMPILE = lib.optional stdenv.isLinux "-DNO_BASE64";
   };
 
   cksum = mkDerivation {
     path = "usr.bin/cksum";
-    version = "9.2";
-    sha256 = "0msfhgyvh5c2jmc6qjnf12c378dhw32ffsl864qz4rdb2b98rfcq";
+    version = "9.3";
+    sha256 = "mLmM0hKrZfIxMYhq58TgsKEzmAjOSmxYlYIVuP2DTlc=";
     meta.platforms = lib.platforms.netbsd;
   };
 
   config = mkDerivation {
     path = "usr.bin/config";
-    version = "9.2";
-    sha256 = "1yz3n4hncdkk6kp595fh2q5lg150vpqg8iw2dccydkyw4y3hgsjj";
+    version = "9.3";
+    sha256 = "UuoHhyfcz+YZa4JH9PDdoIRHCxbQlVTuNHM2ZiGx4/s=";
     NIX_CFLAGS_COMPILE = [ "-DMAKE_BOOTSTRAP" ];
     nativeBuildInputs = with buildPackages.netbsd; [
       bsdSetupHook netbsdSetupHook
@@ -569,8 +569,8 @@ in lib.makeScopeWithSplicing
   ##
   include = mkDerivation {
     path = "include";
-    version = "9.2";
-    sha256 = "0nxnmj4c8s3hb9n3fpcmd0zl3l1nmhivqgi9a35sis943qvpgl9h";
+    version = "9.3";
+    sha256 = "ATJXf7gbILIIDpRQQf8rj0upeB5dS5kSZjrOZYNj6ZU=";
     nativeBuildInputs = with buildPackages.netbsd; [
       bsdSetupHook netbsdSetupHook
       makeMinimal
@@ -599,13 +599,13 @@ in lib.makeScopeWithSplicing
     makeFlags = defaultMakeFlags ++ [ "RPCGEN_CPP=${buildPackages.stdenv.cc.cc}/bin/cpp" ];
   };
 
-  common = fetchNetBSD "common" "9.2" "1pfylz9r3ap5wnwwbwczbfjb1m5qdyspzbnmxmcdkpzz2zgj64b9";
+  common = fetchNetBSD "common" "9.3" "jxOJQHvWv0qGuQ3omogh6ZUkLw9OVufSJp6fYIIi4Ts=";
 
   sys-headers = mkDerivation {
     pname = "sys-headers";
     path = "sys";
-    version = "9.2";
-    sha256 = "03s18q8d9giipf05bx199fajc2qwikji0djz7hw63d2lya6bfnpj";
+    version = "9.3";
+    sha256 = "lzpJvMVPamMwxw7LIEpUuXfkOkZXtifukfBIaD1Ry6k=";
 
     patches = [
       # Fix this error when building bootia32.efi and bootx64.efi:
@@ -667,7 +667,7 @@ in lib.makeScopeWithSplicing
   };
 
   headers = symlinkJoin {
-    name = "netbsd-headers-9.2";
+    name = "netbsd-headers-9.3";
     paths = with self; [
       include
       sys-headers
@@ -684,8 +684,8 @@ in lib.makeScopeWithSplicing
   ##
   libutil = mkDerivation {
     path = "lib/libutil";
-    version = "9.2";
-    sha256 = "02gm5a5zhh8qp5r5q5r7x8x6x50ir1i0ncgsnfwh1vnrz6mxbq7z";
+    version = "9.3";
+    sha256 = "/+DVq/nZ7gC5s/oxC2LIEZRuOuonF1xyuRhB+Isq9Qk=";
     extraPaths = with self; [ common libc.src sys.src ];
     nativeBuildInputs = with buildPackages.netbsd; [
       bsdSetupHook netbsdSetupHook
@@ -698,8 +698,8 @@ in lib.makeScopeWithSplicing
 
   libedit = mkDerivation {
     path = "lib/libedit";
-    version = "9.2";
-    sha256 = "1wqhngraxwqk4jgrf5f18jy195yrp7c06n1gf31pbplq79mg1bcj";
+    version = "9.3";
+    sha256 = "kq3wajqY3nXDcC9YA9i52ZcUvETBFZefJBPzrvKzEPM=";
     buildInputs = with self; [ libterminfo libcurses ];
     propagatedBuildInputs = with self; compatIfNeeded;
     SHLIBINSTALLDIR = "$(out)/lib";
@@ -719,8 +719,8 @@ in lib.makeScopeWithSplicing
 
   libterminfo = mkDerivation {
     path = "lib/libterminfo";
-    version = "9.2";
-    sha256 = "0pq05k3dj0dfsczv07frnnji92mazmy2qqngqbx2zgqc1x251414";
+    version = "9.3";
+    sha256 = "JJBQRA8Mvy/6ws9iLHz9qooUpbXZHbA/064B2cYsAF8=";
     nativeBuildInputs = with buildPackages.netbsd; [
       bsdSetupHook netbsdSetupHook
       makeMinimal install tsort lorder mandoc statHook nbperf tic rsync
@@ -739,14 +739,14 @@ in lib.makeScopeWithSplicing
       make -C $BSDSRCDIR/share/terminfo $makeFlags BINDIR=$out/share install
     '';
     extraPaths = with self; [
-      (fetchNetBSD "share/terminfo" "9.2" "1vh9rl4w8118a9qdpblfxmv1wkpm83rm9gb4rzz5bpm56i6d7kk7")
+      (fetchNetBSD "share/terminfo" "9.3" "Z87TTDSl3lX+z2S9VPNA9U4edu2OrttwUigExAnNCe4=")
     ];
   };
 
   libcurses = mkDerivation {
     path = "lib/libcurses";
-    version = "9.2";
-    sha256 = "0pd0dggl3w4bv5i5h0s1wrc8hr66n4hkv3zlklarwfdhc692fqal";
+    version = "9.3";
+    sha256 = "VGEnkmGwOZ4VnfSPPSGxxmSIWOZBA1hi2YvwQd9roF0=";
     buildInputs = with self; [ libterminfo ];
     NIX_CFLAGS_COMPILE = [
       "-D__scanflike(a,b)="
@@ -767,21 +767,21 @@ in lib.makeScopeWithSplicing
 
   column = mkDerivation {
     path = "usr.bin/column";
-    version = "9.2";
-    sha256 = "0r6b0hjn5ls3j3sv6chibs44fs32yyk2cg8kh70kb4cwajs4ifyl";
+    version = "9.3";
+    sha256 = "1LtItFSckTXBgRM9Jqb3YmhHiF4RMrP1kEPTYiUEy2Q=";
   };
 
   libossaudio = mkDerivation {
     path = "lib/libossaudio";
-    version = "9.2";
-    sha256 = "16l3bfy6dcwqnklvh3x0ps8ld1y504vf57v9rx8f9adzhb797jh0";
+    version = "9.3";
+    sha256 = "AMqTzoK/qeRQz2mf4jYBxYdGkb6gD7jptJizZrxbg5o=";
     meta.platforms = lib.platforms.netbsd;
   };
 
   librpcsvc = mkDerivation {
     path = "lib/librpcsvc";
-    version = "9.2";
-    sha256 = "1q34pfiyjbrgrdqm46jwrsqms49ly6z3b0xh1wg331zga900vq5n";
+    version = "9.3";
+    sha256 = "tuANQFLvhzEeD7CDNb7xNBFdsc5cGlJxyy8v6aO7ZOA=";
     makeFlags = defaultMakeFlags ++ [ "INCSDIR=$(out)/include/rpcsvc" ];
     meta.platforms = lib.platforms.netbsd;
     nativeBuildInputs = with buildPackages.netbsd; [
@@ -793,8 +793,8 @@ in lib.makeScopeWithSplicing
 
   librt = mkDerivation {
     path = "lib/librt";
-    version = "9.2";
-    sha256 = "07f8mpjcqh5kig5z5sp97fg55mc4dz6aa1x5g01nv2pvbmqczxc6";
+    version = "9.3";
+    sha256 = "hvXPcF37im0DeKUHpcxvhNVSnjvp6vLLi7NAzOStyB0=";
     meta.platforms = lib.platforms.netbsd;
     extraPaths = with self; [ libc.src ] ++ libc.extraPaths;
     postPatch = ''
@@ -805,8 +805,8 @@ in lib.makeScopeWithSplicing
 
   libcrypt = mkDerivation {
     path = "lib/libcrypt";
-    version = "9.2";
-    sha256 = "0siqan1wdqmmhchh2n8w6a8x1abbff8n4yb6jrqxap3hqn8ay54g";
+    version = "9.3";
+    sha256 = "YQQgWEh291pRvVsoOqtf8kIgZKtM9ILef0TQEknBr/w=";
     SHLIBINSTALLDIR = "$(out)/lib";
     meta.platforms = lib.platforms.netbsd;
   };
@@ -814,8 +814,8 @@ in lib.makeScopeWithSplicing
   libpthread-headers = mkDerivation {
     pname = "libpthread-headers";
     path = "lib/libpthread";
-    version = "9.2";
-    sha256 = "0mlmc31k509dwfmx5s2x010wxjc44mr6y0cbmk30cfipqh8c962h";
+    version = "9.3";
+    sha256 = "Z1x3Xev0syS/sWDEJS71ed4g0UAXwU+EEtqD0/PL/H4=";
     installPhase = "includesPhase";
     dontBuild = true;
     noCC = true;
@@ -834,16 +834,16 @@ in lib.makeScopeWithSplicing
 
   libresolv = mkDerivation {
     path = "lib/libresolv";
-    version = "9.2";
-    sha256 = "1am74s74mf1ynwz3p4ncjkg63f78a1zjm983q166x4sgzps15626";
+    version = "9.3";
+    sha256 = "RpgS9P1Pk25MwAOlKn9Q6Lhh3pTMkjs+tz64So4mp6o=";
     meta.platforms = lib.platforms.netbsd;
     extraPaths = with self; [ libc.src ];
   };
 
   libm = mkDerivation {
     path = "lib/libm";
-    version = "9.2";
-    sha256 = "1apwfr26shdmbqqnmg7hxf7bkfxw44ynqnnnghrww9bnhqdnsy92";
+    version = "9.3";
+    sha256 = "8l6n2y2Qy/vubyr1GBFHjE+bSiGtbEVBmARacE0yvHc=";
     SHLIBINSTALLDIR = "$(out)/lib";
     meta.platforms = lib.platforms.netbsd;
     extraPaths = with self; [ sys.src ];
@@ -851,16 +851,16 @@ in lib.makeScopeWithSplicing
 
   i18n_module = mkDerivation {
     path = "lib/i18n_module";
-    version = "9.2";
-    sha256 = "0w6y5v3binm7gf2kn7y9jja8k18rhnyl55cvvfnfipjqdxvxd9jd";
+    version = "9.3";
+    sha256 = "TabWd29Y3uis25uVQr2FGYWJlJTJHzuFe6fauMYu3nA=";
     meta.platforms = lib.platforms.netbsd;
     extraPaths = with self; [ libc.src ];
   };
 
   csu = mkDerivation {
     path = "lib/csu";
-    version = "9.2";
-    sha256 = "0al5jfazvhlzn9hvmnrbchx4d0gm282hq5gp4xs2zmj9ycmf6d03";
+    version = "9.3";
+    sha256 = "AzTjKvNJ1i90J/cVDAUS9YFGOmQr27phsp/C/ZWThSo=";
     meta.platforms = lib.platforms.netbsd;
     nativeBuildInputs = with buildPackages.netbsd; [
       bsdSetupHook netbsdSetupHook
@@ -874,8 +874,8 @@ in lib.makeScopeWithSplicing
 
   ld_elf_so = mkDerivation {
     path  = "libexec/ld.elf_so";
-    version = "9.2";
-    sha256 = "0ia9mqzdljly0vqfwflm5mzz55k7qsr4rw2bzhivky6k30vgirqa";
+    version = "9.3";
+    sha256 = "sha256-oEearm4RFw/SJNoyOwumAxhZQ7gH1CqYk4G25zUxjLA=";
     meta.platforms = lib.platforms.netbsd;
     LIBC_PIC = "${self.libc}/lib/libc_pic.a";
     # Hack to prevent a symlink being installed here for compatibility.
@@ -893,12 +893,12 @@ in lib.makeScopeWithSplicing
 
   libc = mkDerivation {
     path = "lib/libc";
-    version = "9.2";
-    sha256 = "1y9c13igg0kai07sqvf9cm6yqmd8lhfd8hq3q7biilbgs1l99as3";
+    version = "9.3";
+    sha256 = "NpfH0giJRLSNtppv2/G8xTrzb2OBU1ebq1/ErKr0K18=";
     USE_FORT = "yes";
     MKPROFILE = "no";
     extraPaths = with self; _mainLibcExtraPaths ++ [
-      (fetchNetBSD "external/bsd/jemalloc" "9.2" "0cq704swa0h2yxv4gc79z2lwxibk9k7pxh3q5qfs7axx3jx3n8kb")
+      (fetchNetBSD "external/bsd/jemalloc" "9.3" "ayI7uhy9q6MdLnjAfs9Mc8XOqfjpsEd29wICxTUBBzM=")
     ];
     nativeBuildInputs = with buildPackages.netbsd; [
       bsdSetupHook netbsdSetupHook
@@ -964,24 +964,24 @@ in lib.makeScopeWithSplicing
   dict = mkDerivation {
     path = "share/dict";
     noCC = true;
-    version = "9.2";
-    sha256 = "0svfc0byk59ri37pyjslv4c4rc7zw396r73mr593i78d39q5g3ad";
+    version = "9.3";
+    sha256 = "TY1XcBoNnThSyXWcbNLg/7BMGNlUS3/PiDmV6Rdgbms=";
     makeFlags = defaultMakeFlags ++ [ "BINDIR=$(out)/share" ];
   };
 
   misc = mkDerivation {
     path = "share/misc";
     noCC = true;
-    version = "9.2";
-    sha256 = "1j2cdssdx6nncv8ffj7f7ybl7m9hadjj8vm8611skqdvxnjg6nbc";
+    version = "9.3";
+    sha256 = "bFnzpO274alDMKhuJGVTMNVDlz/uSOfQZtaa3rRuTMg=";
     makeFlags = defaultMakeFlags ++ [ "BINDIR=$(out)/share" ];
   };
 
   man = mkDerivation {
     path = "share/man";
     noCC = true;
-    version = "9.2";
-    sha256 = "1l4lmj4kmg8dl86x94sr45w0xdnkz8dn4zjx0ipgr9bnq98663zl";
+    version = "9.3";
+    sha256 = "nkcvtauvx7wz5ORxdTHtCZJoutkK/FEv6PMSHu/V+TI=";
     # man0 generates a man.pdf using ps2pdf, but doesn't install it later,
     # so we can avoid the dependency on ghostscript
     postPatch = ''
