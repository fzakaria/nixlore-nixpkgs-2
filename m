From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netpbm: Fix cross platform build
Date: Fri, 04 Sep 2020 15:01:14 +0000
Message-ID: <97009.c687203510@nixpkgs.nixlore.dev>
In-Reply-To: <97009@nixpkgs.nixlore.dev>
References: <97009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97009#issuecomment-687203510
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the following patch (cross by default):

```patch
diff --git a/pkgs/tools/graphics/netpbm/default.nix b/pkgs/tools/graphics/netpbm/default.nix
index 4507c4fed85..67167c8193d 100644
--- a/pkgs/tools/graphics/netpbm/default.nix
+++ b/pkgs/tools/graphics/netpbm/default.nix
@@ -12,6 +12,7 @@
 , libtiff
 , enableX11 ? false
 , libX11
+, buildPackages
 }:
 
 stdenv.mkDerivation {
@@ -48,6 +49,10 @@ stdenv.mkDerivation {
     # Install libnetpbm.so symlink to correct destination
     substituteInPlace lib/Makefile \
       --replace '/sharedlink' '/lib'
+
+    # Respect the path set in config.mk
+    substituteInPlace GNUmakefile \
+      --replace 'pkg-config' '$(PKG_CONFIG)'
   '';
 
   configurePhase = ''
@@ -66,11 +71,19 @@ stdenv.mkDerivation {
 
     # Fix path to rgb.txt
     echo "RGB_DB_PATH = $out/share/netpbm/misc/rgb.txt" >> config.mk
+
+    # For cross-compilation
+    echo "CC = ${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc" >> config.mk
+    echo "AR = ${stdenv.lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}ar" >> config.mk
+    echo "PKG_CONFIG = ${buildPackages.pkgconfig}/bin/${buildPackages.pkgconfig.targetPrefix}pkg-config" >> config.mk
+    echo "RANLIB = ${stdenv.lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}ranlib" >> config.mk
+    echo "CC_FOR_BUILD = ${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc" >> config.mk
+    echo "LD_FOR_BUILD = ${buildPackages.binutils}/bin/${buildPackages.binutils.targetPrefix}ld" >> config.mk
   '' + stdenv.lib.optionalString stdenv.isDarwin ''
     echo "LDSHLIB=-dynamiclib -install_name $out/lib/libnetpbm.\$(MAJ).dylib" >> config.mk
     echo "NETPBMLIBTYPE = dylib" >> config.mk
     echo "NETPBMLIBSUFFIX = dylib" >> config.mk
-
+  '' + ''
     runHook postConfigure
   '';
 
@@ -94,6 +107,9 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  # Environment variables
+  STRIPPROG = "${stdenv.lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}strip";
+
   passthru.updateScript = ./update.sh;
 
   meta = {
```

But it fails for `native`:

```
/nix/store/jgcv40jcr1v9bmnj070mgvyi6m7r7w5r-gcc-wrapper-9.3.0/bin/cc -c -o typegen.o  typegen.c
/nix/store/r6wg5hrz4kxcdjmjsbxn9xr55zxzpr07-binutils-wrapper-2.31.1/bin/ld -o typegen  typegen.o
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: warning: cannot find entry symbol _start; defaulting to 0000000000401000
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: typegen.o: in function `main':
typegen.c:(.text.startup+0xc): undefined reference to `puts'
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: typegen.c:(.text.startup+0x18): undefined reference to `puts'
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: typegen.c:(.text.startup+0x24): undefined reference to `puts'
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: typegen.c:(.text.startup+0x30): undefined reference to `puts'
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: typegen.c:(.text.startup+0x3c): undefined reference to `puts'
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: typegen.o:typegen.c:(.text.startup+0x48): more undefined references to `puts' follow
make[1]: *** [/build/advanced-r3735/buildtools/Makefile:47: typegen] Error 1
```

and for `cross`:

```
/nix/store/jgcv40jcr1v9bmnj070mgvyi6m7r7w5r-gcc-wrapper-9.3.0/bin/cc -c -o typegen.o  typegen.c
/nix/store/0wry6m9bb5gm07s71pvf8l0cmfpay3gw-aarch64-unknown-linux-gnu-binutils-wrapper-2.31.1/bin/aarch64-unknown-linux-gnu-ld -o typegen  typegen.o
/nix/store/c178lyxkahsr67s48wc2r4ynii5q05qw-aarch64-unknown-linux-gnu-binutils-2.31.1/bin/aarch64-unknown-linux-gnu-ld: typegen.o: Relocations in generic ELF (EM: 62)
/nix/store/c178lyxkahsr67s48wc2r4ynii5q05qw-aarch64-unknown-linux-gnu-binutils-2.31.1/bin/aarch64-unknown-linux-gnu-ld: typegen.o: Relocations in generic ELF (EM: 62)
/nix/store/c178lyxkahsr67s48wc2r4ynii5q05qw-aarch64-unknown-linux-gnu-binutils-2.31.1/bin/aarch64-unknown-linux-gnu-ld: typegen.o: error adding symbols: file in wrong format
make[1]: *** [/build/advanced-r3735/buildtools/Makefile:47: typegen] Error 1
```
