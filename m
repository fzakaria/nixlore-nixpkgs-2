From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] Compile libc_nonshared
Date: Tue, 12 Sep 2023 18:29:19 +0000
Message-ID: <254801.patch.3466ce0f8ccd@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/3466ce0f8ccd5e389d854a0cfcc9321aa901af04
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/libc.nix |  5 +++--
 pkgs/stdenv/freebsd/default.nix       | 18 +++++++++---------
 2 files changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/libc.nix b/pkgs/os-specific/bsd/freebsd/libc.nix
index cc8d7fcbd286..96a69ef1ed9a 100644
--- a/pkgs/os-specific/bsd/freebsd/libc.nix
+++ b/pkgs/os-specific/bsd/freebsd/libc.nix
@@ -118,8 +118,6 @@ mkDerivation rec {
     find . \( -type f -o -type l \) -exec cp -pr \{} $out/\{} \;
     popd
 
-    sed -i -e 's| [^ ]*/libc_nonshared.a||' $out/lib/libc.so
-
     $CC -nodefaultlibs -lgcc -shared -o $out/lib/libgcc_s.so
     $AR r $out/lib/libgcc_eh.a  # experimental
 
@@ -127,6 +125,9 @@ mkDerivation rec {
     NIX_CFLAGS_COMPILE+=" -I$out/include"
     NIX_LDFLAGS+=" -L$out/lib"
 
+    make -C $BSDSRCDIR/lib/libc_nonshared $makeFlags
+    make -C $BSDSRCDIR/lib/libc_nonshared $makeFlags install
+
     mkdir $BSDSRCDIR/lib/libmd/sys
     make -C $BSDSRCDIR/lib/libmd $makeFlags
     make -C $BSDSRCDIR/lib/libmd $makeFlags install
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index 0463e22e5bf8..7179610582ff 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -7,28 +7,28 @@ let inherit (localSystem) system;
   all-bootstrap-urls-table = {
     x86_64-freebsd14 = {
       bash = {
-        url = "http://192.168.1.9:8000/l061q8ma9v26aycp2dqd6zi4gd2hsjj8-x86_64-freebsd14-bash";
-        hash = "sha256-50yIgmIuJ/2tqYzw4e67j6aJPPiEuARyh+LseTVn+k8=";
+        url = "http://192.168.1.9:8000/caddwlc57s8z6qmdimg0xiwmgkkl7r9f-x86_64-freebsd14-bash";
+        hash = "sha256-l0wIsbULNDR6yxGromq85Ulb4i5KH9g+2Fh1ZH4Obz4=";
       };
       mkdir = {
-        url = "http://192.168.1.9:8000/whg0nzjw8dxq0yxmgr51l0z4z15irxyi-x86_64-freebsd14-mkdir";
+        url = "http://192.168.1.9:8000/n8f9n9bi3bvjsvaf6936dasir87r15x0-x86_64-freebsd14-mkdir";
         hash = "sha256-Wje9u9mz5kiTNSoPvmvgGwxQRgLnBM+26jPadbUTkpg=";
       };
       tar = {
-        url = "http://192.168.1.9:8000/ixr9arqja0vfngnk2jyv622cjllzjvl9-x86_64-freebsd14-tar";
-        hash = "sha256-jpgjjfqsBA/a9St02DQpvO1NVt3Gmzgl8ch5n2yxNg8=";
+        url = "http://192.168.1.9:8000/s0b2xj587gakdiw2kph3kgpwwc0p3wl7-x86_64-freebsd14-tar";
+        hash = "sha256-jMb9QnDPCVjyDErTLrhZW9E2KsoS95gIWPvZum5Sy8E=";
       };
       unxz = {
-        url = "http://192.168.1.9:8000/zmnmsazl5iis7mwx7s732lr7kln7z7sj-x86_64-freebsd14-unxz";
+        url = "http://192.168.1.9:8000/80v8cjpy1b8wgliza5ynwygrgn64a452-x86_64-freebsd14-unxz";
         hash = "sha256-yVPhB2tOwGP5aieKTJw+bXdNaM2ye8foo9SJkU3bgEY=";
       };
       chmod = {
-        url = "http://192.168.1.9:8000/zka0x4qbbhnwnxakhhvf2aa8nafr2n41-x86_64-freebsd14-chmod";
+        url = "http://192.168.1.9:8000/5f5kypi47g1bgm1w77akq9nmrm9wbw8j-x86_64-freebsd14-chmod";
         hash = "sha256-01dHQyHH4xnnMTgKgYFN2ksgXhhnub6fBrgUFSYjRJ0=";
       };
       bootstrapFiles = {
-        url = "http://192.168.1.9:8000/l1g2abvb9c7pbm4nsry2dzvf2g7bilgq-x86_64-freebsd14-bootstrap-files.tar.xz";
-        hash = "sha256-HIByWzTeSkT1+bS1lFhYOib5TZUP0gPw8s4G+h1jv+Q=";
+        url = "http://192.168.1.9:8000/sz9jvr7bxkl6xkg243hvpfi0vif68gnr-x86_64-freebsd14-bootstrap-files.tar.xz";
+        hash = "sha256-lCszO7iOKBE3RaNi/p155K8POka411gUOi8P1lbM1LA=";
       };
     };
   };
