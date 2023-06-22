From: "Jonathan Cooper" <jonathan@cooper.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] checksec: Fix deps
Date: Thu, 22 Jun 2023 02:04:07 +0000
Message-ID: <239085.patch.031e6935f9c9@nixpkgs.nixlore.dev>
In-Reply-To: <239085@nixpkgs.nixlore.dev>
References: <239085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239085/commits/031e6935f9c9253ec236d7956cc23198991b32b4
X-GitHub-Login: Jonathan-M-C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix dependencies that is required by checksec.

Previously, checksec would begin by sanitizing PATH which removes the
program's ability to find binaries, i.e. `cat`, `sed`. Later in the
program, checksec pointed to /usr/bin and /bin for binaries.

This commit corrects the aforementioned issues.

Signed-off-by: Jonathan Cooper <jonathan@cooper.cafe>
---
 .../checksec/0001-Drop-env-purging.patch      | 25 +++++++++++++++++++
 pkgs/os-specific/linux/checksec/default.nix   | 24 ++++++++++++++----
 2 files changed, 44 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/os-specific/linux/checksec/0001-Drop-env-purging.patch

diff --git a/pkgs/os-specific/linux/checksec/0001-Drop-env-purging.patch b/pkgs/os-specific/linux/checksec/0001-Drop-env-purging.patch
new file mode 100644
index 000000000000..87793d11484a
--- /dev/null
+++ b/pkgs/os-specific/linux/checksec/0001-Drop-env-purging.patch
@@ -0,0 +1,25 @@
+From 4660ceb380f53aa38aef72d16a3b9ed7a5817214 Mon Sep 17 00:00:00 2001
+From: Jonathan Cooper <jonathan@cooper.cafe>
+Date: Wed, 21 Jun 2023 15:29:09 -0400
+Subject: [PATCH] Drop env purging
+
+---
+ checksec | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/checksec b/checksec
+index 4fc3c31..b3ab86f 100755
+--- a/checksec
++++ b/checksec
+@@ -3,7 +3,7 @@
+ # in the src directory. Any updates to this file will be overwritten when generated
+ 
+ # sanitize the environment before run
+-[[ "$(env | /bin/sed -r -e '/^(PWD|SHLVL|_)=/d')" ]] && exec -c "$0" "$@"
++[[ "$(env | /bin/sed -r -e '/^(PWD|SHLVL|_)=/d')" ]]
+ 
+ # --- Modified Version ---
+ # Name    : checksec.sh
+-- 
+2.40.1
+
diff --git a/pkgs/os-specific/linux/checksec/default.nix b/pkgs/os-specific/linux/checksec/default.nix
index 1bdd4cf5f677..995c43731d48 100644
--- a/pkgs/os-specific/linux/checksec/default.nix
+++ b/pkgs/os-specific/linux/checksec/default.nix
@@ -9,6 +9,12 @@
 , coreutils
 , sysctl
 , openssl
+, gnused
+, gnugrep
+, gawk
+, procps
+, which
+, binutils
 }:
 
 stdenv.mkDerivation rec {
@@ -24,6 +30,7 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./0001-attempt-to-modprobe-config-before-checking-kernel.patch
+    ./0001-Drop-env-purging.patch
   ];
 
   nativeBuildInputs = [
@@ -33,18 +40,25 @@ stdenv.mkDerivation rec {
   installPhase =
     let
       path = lib.makeBinPath [
-        findutils
+        binutils
+        coreutils
         file
-        binutils-unwrapped
-        sysctl
+        findutils
+        gawk
+        gnugrep
+        gnused
         openssl
+        procps
+        sysctl
+        which
       ];
     in
     ''
       mkdir -p $out/bin
       install checksec $out/bin
-      substituteInPlace $out/bin/checksec --replace /lib/libc.so.6 ${glibc.out}/lib/libc.so.6
-      substituteInPlace $out/bin/checksec --replace "/usr/bin/id -" "${coreutils}/bin/id -"
+      substituteInPlace $out/bin/checksec --replace "/bin/sed" "${gnused}/bin/sed"
+      substituteInPlace $out/bin/checksec --replace "/usr/bin/id" "${coreutils}/bin/id"
+      substituteInPlace $out/bin/checksec --replace "/lib/libc.so.6" "${glibc}/lib/libc.so.6"
       wrapProgram $out/bin/checksec \
         --prefix PATH : ${path}
     '';
