From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gcc: upgrade aarch64-linux default from 9 to 11
Date: Thu, 07 Apr 2022 15:21:42 +0000
Message-ID: <167726.patch.61c8348d804e@nixpkgs.nixlore.dev>
In-Reply-To: <167726@nixpkgs.nixlore.dev>
References: <167726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167726/commits/61c8348d804e98e535127742cec9d6bad8fccf34
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/builder.sh | 9 +++++++++
 pkgs/top-level/all-packages.nix           | 1 -
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/builder.sh b/pkgs/development/compilers/gcc/builder.sh
index c73e9e0c1075..4a17cf7ae56f 100644
--- a/pkgs/development/compilers/gcc/builder.sh
+++ b/pkgs/development/compilers/gcc/builder.sh
@@ -213,6 +213,15 @@ postInstall() {
     moveToOutput "${targetConfig+$targetConfig/}lib/lib*.dll.a" "${!outputLib}"
     moveToOutput "share/gcc-*/python" "${!outputLib}"
 
+    # based on https://src.fedoraproject.org/rpms/gcc/blob/95507e8b681b5013b87bbbcb0514dd27941e648a/f/gcc.spec#_1293
+    # if [ ! -z $REPLACE_LINKER_SCRIPT ]; then
+        rm -f "${!outputLib}/lib/libgcc_s.so"
+        echo '/* GNU ld script
+Use the shared library, but some functions are only in
+the static library, so try that secondarily.  */
+GROUP ( libgcc_s.so.1 libgcc.a )' > "${!outputLib}/lib/libgcc_s.so"
+    # fi
+
     if [ -z "$enableShared" ]; then
         moveToOutput "${targetConfig+$targetConfig/}lib/lib*.a" "${!outputLib}"
     fi
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a21471af8a3..4da61c4691fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13632,7 +13632,6 @@ with pkgs;
   inherit (let
       num =
         if (with stdenv.targetPlatform; isVc4 || libc == "relibc") then 6
-        else if (stdenv.targetPlatform.isAarch64 && stdenv.isLinux) then 9
         else 11;
       numS = toString num;
     in {
