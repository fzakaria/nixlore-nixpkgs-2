From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rPackages.rhdf5filters: update patch
Date: Tue, 30 May 2023 08:03:02 +0000
Message-ID: <234958.patch.63d60675b2c5@nixpkgs.nixlore.dev>
In-Reply-To: <234958@nixpkgs.nixlore.dev>
References: <234958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234958/commits/63d60675b2c50b4629b354dcdf035fe2d3eefacd
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/patches/rhdf5filters.patch      | 22 ++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/r-modules/patches/rhdf5filters.patch b/pkgs/development/r-modules/patches/rhdf5filters.patch
index 39f09f54ceef..93a99704302a 100644
--- a/pkgs/development/r-modules/patches/rhdf5filters.patch
+++ b/pkgs/development/r-modules/patches/rhdf5filters.patch
@@ -1,19 +1,31 @@
 diff --git a/src/Makevars.in b/src/Makevars.in
-index 4441634..665a2dd 100644
+index dead2df..b86e3de 100644
 --- a/src/Makevars.in
 +++ b/src/Makevars.in
-@@ -20,10 +20,9 @@ export PKG_LDFLAGS=@LDFLAGS@
+@@ -22,20 +22,19 @@ export PKG_LDFLAGS=@LDFLAGS@
  all: copying $(SHLIB)
  
  #copy hdf5 library headers to package include
--copying: blosc/libH5Zblosc.so bzip2/libH5Zbz2.so lzf/libH5Zlzf.so
-+copying: bzip2/libH5Zbz2.so lzf/libH5Zlzf.so
+-copying: libH5Zblosc.so libH5Zbz2.so libH5Zlzf.so 
++copying: libH5Zbz2.so libH5Zlzf.so libH5Zzstd.so
  	mkdir -p "${USER_LIB_DIR}"
  	cp ${BZIP2_LIB} "${USER_LIB_DIR}"
 -	cp ${BLOSC_LIB} "${USER_LIB_DIR}"
  	cp ${LZF_LIB} "${USER_LIB_DIR}"
+ #	cp ${VBZ_LIB} "${USER_LIB_DIR}"
+ 	cp ${ZSTD_LIB} "${USER_LIB_DIR}"
+-	
++
+ #libH5Zvbz.so: libH5Zzstd.so
+ #	$(MAKE) -C vbz
+ 
+ libH5Zblosc.so: libH5Zzstd.so
+ 	$(MAKE) -C blosc
+-	
++
+ libH5Zzstd.so:
+ 	$(MAKE) -C zstd
  
- blosc/libH5Zblosc.so:
 diff --git a/src/bzip2/Makefile b/src/bzip2/Makefile
 index 449bbe7..154354e 100644
 --- a/src/bzip2/Makefile
