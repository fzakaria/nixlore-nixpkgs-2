From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] WHO KNEW THIS WAS ALL IT TOOK
Date: Tue, 12 Sep 2023 18:28:55 +0000
Message-ID: <254801.patch.641cc80bd205@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/641cc80bd205bdc2a54d04102dfb44c28910edce
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/freebsd/world-builder.sh | 2 +-
 pkgs/stdenv/freebsd/world-patcher.sh | 9 ++++++++-
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/freebsd/world-builder.sh b/pkgs/stdenv/freebsd/world-builder.sh
index 1c6dc6da5c7c..22da797d705c 100755
--- a/pkgs/stdenv/freebsd/world-builder.sh
+++ b/pkgs/stdenv/freebsd/world-builder.sh
@@ -7,4 +7,4 @@ export MAKEOBJDIRPREFIX="$(realpath obj)"
 tar -zxvf $src
 cd $dname
 
-make world DESTDIR=$out -j $NIX_BUILD_CORES -DNO_ROOT CFLAGS.amd64=-fPIC MK_BOOT=no
+make world DESTDIR=$out -j $NIX_BUILD_CORES -DNO_ROOT MK_BOOT=no # CFLAGS.amd64=-fPIC
diff --git a/pkgs/stdenv/freebsd/world-patcher.sh b/pkgs/stdenv/freebsd/world-patcher.sh
index b969e4f52967..a42c7187d6ea 100755
--- a/pkgs/stdenv/freebsd/world-patcher.sh
+++ b/pkgs/stdenv/freebsd/world-patcher.sh
@@ -31,12 +31,19 @@ find $corebin -type f | while read FILE; do
     fi
 done
 
+for f in $(find $lib/lib -lname '../../lib/*'); do
+    LINK="$(readlink $f)"
+    RELINK="${LINK#../../lib/}"
+    rm $f
+    ln -s $RELINK $f
+done
+
 for f in cc clang clang++ ld ld.lld cpp ar; do
     mv $corebin/bin/$f $cc/bin
 done
 for f in sh; do
     mv $corebin/bin/$f $sh/bin
 done
-for f in gzip bzip2 xz gunzip unxz bzip2recover minigzip xzcat xzdec xzdiff xzegrep xzfgrep xzgrep xzless; do
+for f in gzip bzip2 xz gunzip unxz bzip2recover xzcat xzdec xzdiff xzegrep xzfgrep xzgrep xzless; do
     mv $corebin/bin/$f $zip/bin
 done
