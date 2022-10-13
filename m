From: "YoshiRulz" <OSSYoshiRulz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ImageMagick: Silence flood of deprecation warnings from GCC
Date: Thu, 13 Oct 2022 03:47:39 +0000
Message-ID: <195766.patch.32f00739b814@nixpkgs.nixlore.dev>
In-Reply-To: <195766@nixpkgs.nixlore.dev>
References: <195766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195766/commits/32f00739b81484ae94de7c49b05900a65d12ce82
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is Nix-specific as it didn't appear during manual build on Arch
or in upstream's CI (Ubuntu Docker image).
The message, printed for every source file, is:
cc1: warning: '-mtune=x86-64' is deprecated; use '-mtune=k8' or '-mtune=generic'
instead as appropriate
[8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-Wdeprecated8;;]
---
 ...ilence-flood-of-deprecation-warnings.patch | 28 +++++++++++++++++++
 .../graphics/ImageMagick/default.nix          |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/graphics/ImageMagick/0001-Silence-flood-of-deprecation-warnings.patch

diff --git a/pkgs/applications/graphics/ImageMagick/0001-Silence-flood-of-deprecation-warnings.patch b/pkgs/applications/graphics/ImageMagick/0001-Silence-flood-of-deprecation-warnings.patch
new file mode 100644
index 000000000000..6811ae50240a
--- /dev/null
+++ b/pkgs/applications/graphics/ImageMagick/0001-Silence-flood-of-deprecation-warnings.patch
@@ -0,0 +1,28 @@
+From 9fc749739371e4b61f38ec628fc2949814c6814f Mon Sep 17 00:00:00 2001
+From: YoshiRulz <OSSYoshiRulz@gmail.com>
+Date: Wed, 12 Oct 2022 18:15:34 +1000
+Subject: [PATCH] Silence flood of deprecation warnings
+
+message is:
+cc1: warning: '-mtune=x86-64' is deprecated; use '-mtune=k8' or '-mtune=generic'
+instead as appropriate
+[8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-Wdeprecated8;;]
+---
+ configure | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/configure b/configure
+index c8ca87bea..ee42666bf 100755
+--- a/configure
++++ b/configure
+@@ -9336,6 +9336,7 @@ fi
+ for flag_prefix in $flag_prefixes; do
+   for arch in $ax_gcc_arch; do
+     flag="$flag_prefix$arch"
++    if test "x$flag" = "x-mtune=x86-64"; then flag="-mtune=generic"; fi # deprecated
+     as_CACHEVAR=`printf "%s\n" "ax_cv_check_cflags__$flag" | $as_tr_sh`
+ { printf "%s\n" "$as_me:${as_lineno-$LINENO}: checking whether C compiler accepts $flag" >&5
+ printf %s "checking whether C compiler accepts $flag... " >&6; }
+-- 
+2.36.2
+
diff --git a/pkgs/applications/graphics/ImageMagick/default.nix b/pkgs/applications/graphics/ImageMagick/default.nix
index 6f2eeecfc461..ef02e465fd8a 100644
--- a/pkgs/applications/graphics/ImageMagick/default.nix
+++ b/pkgs/applications/graphics/ImageMagick/default.nix
@@ -63,6 +63,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  patches = [ ./0001-Silence-flood-of-deprecation-warnings.patch ];
+
   configureFlags = [
     # specify delegates explicitly otherwise `convert` will invoke the build
     # coreutils for filetypes it doesn't natively support.
