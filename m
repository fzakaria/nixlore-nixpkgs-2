From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] gcc: convert `-n $newlibSrc` from bash conditional to Nix conditional
Date: Fri, 16 Jun 2023 09:34:17 +0000
Message-ID: <238069.patch.f84029dba604@nixpkgs.nixlore.dev>
In-Reply-To: <238069@nixpkgs.nixlore.dev>
References: <238069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238069/commits/f84029dba604b16821d1e239e593289ae5044eac
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/common/builder.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index e8778749e212..e1ac36b2b3fb 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -151,13 +151,13 @@ in {
   '';
 
   preConfigure = (originalAttrs.preConfigure or "") + ''
-    if test -n "$newlibSrc"; then
-        tar xvf "$newlibSrc" -C ..
-        ln -s ../newlib-*/newlib newlib
-        # Patch to get armvt5el working:
-        sed -i -e 's/ arm)/ arm*)/' newlib/configure.host
-    fi
+  '' + lib.optionalString (finalAttrs.newlibSrc or false) ''
+    tar xvf "$newlibSrc" -C ..
+    ln -s ../newlib-*/newlib newlib
+    # Patch to get armvt5el working:
+    sed -i -e 's/ arm)/ arm*)/' newlib/configure.host
 
+  '' + ''
     # Bug - they packaged zlib
     if test -d "zlib"; then
         # This breaks the build without-headers, which should build only
