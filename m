From: "Emily Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] msieve: add lib outputs and fix i686-linux
Date: Mon, 01 Aug 2022 11:19:14 +0000
Message-ID: <184550.patch.243ed9798728@nixpkgs.nixlore.dev>
In-Reply-To: <184550@nixpkgs.nixlore.dev>
References: <184550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184550/commits/243ed9798728f2a0bc1affb36a5e3317503f0b30
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/msieve/default.nix           | 23 ++++++++++++-----
 .../math/msieve/disable-i686-assembly.patch   | 25 +++++++++++++++++++
 2 files changed, 42 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/applications/science/math/msieve/disable-i686-assembly.patch

diff --git a/pkgs/applications/science/math/msieve/default.nix b/pkgs/applications/science/math/msieve/default.nix
index 6456608e7dbc..9c9bbd035bf5 100644
--- a/pkgs/applications/science/math/msieve/default.nix
+++ b/pkgs/applications/science/math/msieve/default.nix
@@ -3,12 +3,18 @@
 stdenv.mkDerivation rec {
   pname = "msieve";
   version = "1.53";
+  outputs = [ "out" "lib" "dev" ];
 
   src = fetchurl {
     url = "mirror://sourceforge/msieve/msieve/Msieve%20v${version}/msieve${lib.replaceStrings ["."] [""] version}_src.tar.gz";
     sha256 = "1d1vv7j4rh3nnxsmvafi73qy7lw7n3akjlm5pjl3m936yapvmz65";
   };
 
+  patches = [
+    # Disable i686 SIMD optimisations that are unsupported by nix
+    ./disable-i686-assembly.patch
+  ];
+
   buildInputs = [ zlib gmp ecm ];
 
   ECM = if ecm == null then "0" else "1";
@@ -17,15 +23,20 @@ stdenv.mkDerivation rec {
   makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" "all" ];
 
   installPhase = ''
-    mkdir -p $out/bin/
-    cp msieve $out/bin/
+    runHook preInstall
+
+    install -D msieve $out/bin/msieve
+    install -D libmsieve.a $lib/lib/libmsieve.a
+    install -D include/msieve.h $dev/include/msieve.h
+
+    runHook postInstall
   '';
 
-  meta = {
+  meta = with lib; {
     description = "A C library implementing a suite of algorithms to factor large integers";
-    license = lib.licenses.publicDomain;
+    license = licenses.publicDomain;
     homepage = "http://msieve.sourceforge.net/";
-    maintainers = [ lib.maintainers.roconnor ];
-    platforms = [ "x86_64-linux" ] ++ lib.platforms.darwin;
+    maintainers = with maintainers; [ roconnor emilytrau ];
+    platforms = platforms.unix;
   };
 }
diff --git a/pkgs/applications/science/math/msieve/disable-i686-assembly.patch b/pkgs/applications/science/math/msieve/disable-i686-assembly.patch
new file mode 100644
index 000000000000..c0fec1186189
--- /dev/null
+++ b/pkgs/applications/science/math/msieve/disable-i686-assembly.patch
@@ -0,0 +1,25 @@
+diff --git a/include/util.h b/include/util.h
+index 5ab7003..3125286 100644
+--- a/include/util.h
++++ b/include/util.h
+@@ -320,10 +320,6 @@ enum cpu_type get_cpu_type(void);
+ 			#define GCC_ASM64A
+ 			#define GCC_ASM64X
+ 			#define MSC_ASM64X
+-		#elif defined(__i386__)
+-			#define GCC_ASM32A
+-			#define GCC_ASM32X
+-			#define MSC_ASM32X
+ 		#endif
+ 	#endif
+ 
+@@ -348,9 +344,6 @@ enum cpu_type get_cpu_type(void);
+ 	#if defined(__x86_64__) 
+ 		#define GCC_ASM64A
+ 		#define GCC_ASM64X
+-	#elif defined(__i386__)
+-		#define GCC_ASM32A
+-		#define GCC_ASM32X
+ 	#endif
+ 
+ #elif defined(_MSC_VER)
