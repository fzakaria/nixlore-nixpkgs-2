From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] Fix freebsd/bin.nix: host binaries need MK_PIE=no
Date: Tue, 12 Sep 2023 18:30:28 +0000
Message-ID: <254801.patch.0209d251f746@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/0209d251f74609a37e6d0b6ca07c748aeb0be868
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/bin.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/bin.nix b/pkgs/os-specific/bsd/freebsd/bin.nix
index 4fdc31ac16bb..f38c038c9956 100644
--- a/pkgs/os-specific/bsd/freebsd/bin.nix
+++ b/pkgs/os-specific/bsd/freebsd/bin.nix
@@ -25,8 +25,8 @@ mkDerivation {
     export NIX_CFLAGS_COMPILE="-I$BSDSRCDIR/sys $NIX_CFLAGS_COMPILE -D_WCHAR_T -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T"
     make -C $BSDSRCDIR/lib/libsm $makeFlags
 
-    make -C $BSDSRCDIR/bin/sh $makeFlags "CC=${pkgsBuildBuild.stdenv.cc}/bin/cc" CFLAGS="-D__unused= -D__printf0like\(a,b\)= -D__dead2=" mkbuiltins mksyntax mktokens mknodes
-    make -C $BSDSRCDIR/bin/csh $makeFlags "CC=${pkgsBuildBuild.stdenv.cc}/bin/cc" CFLAGS="-D__unused= -D__printf0like\(a,b\)= -D__dead2= -I$BSDSRCDIR/contrib/tcsh -I." gethost
+    make -C $BSDSRCDIR/bin/sh $makeFlags "CC=${pkgsBuildBuild.stdenv.cc}/bin/cc" CFLAGS="-D__unused= -D__printf0like\(a,b\)= -D__dead2=" MK_PIE=no mkbuiltins mksyntax mktokens mknodes
+    make -C $BSDSRCDIR/bin/csh $makeFlags "CC=${pkgsBuildBuild.stdenv.cc}/bin/cc" CFLAGS="-D__unused= -D__printf0like\(a,b\)= -D__dead2= -I$BSDSRCDIR/contrib/tcsh -I." MK_PIE=no gethost
   '';
 
   preInstall = ''
