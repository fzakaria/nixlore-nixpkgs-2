From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] buildFHSUserEnvBubblewrap: use FHS aware version of glibc
Date: Wed, 02 Feb 2022 22:26:18 +0000
Message-ID: <157907.patch.c0763154ff13@nixpkgs.nixlore.dev>
In-Reply-To: <157907@nixpkgs.nixlore.dev>
References: <157907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157907/commits/c0763154ff13aa33db3a2849cb4ff1a5e100c29a
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-fhs-userenv-bubblewrap/env.nix           | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix
index 945b9287ed00..9556107dc6fa 100644
--- a/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix
+++ b/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix
@@ -39,8 +39,18 @@ let
   # builds. glibcLocales must be before glibc or glibc_multi as otherwiese
   # the wrong LOCALE_ARCHIVE will be used where only C.UTF-8 is available.
   basePkgs = with pkgs;
-    [ glibcLocales
-      (if isMultiBuild then glibc_multi else glibc)
+    let
+      # use FHS aware variant which will respect /etc/ld.so.cache
+      # avoids need for LD_LIBRARY_PATH in most cases
+      glibc_multi-fhs = if isMultiBuild then
+          pkgs.glibc_multi.override (_: {
+            glibc = pkgs.glibc.override(_: { withFHS = true;});
+            glibc32 = pkgs.pkgsi686Linux.glibc.override(_: { withFHS = true;});
+          })
+        else
+          glibc-fhs;
+    in [ glibcLocales
+      glibc_multi-fhs
       (toString gcc.cc.lib) bashInteractiveFHS coreutils less shadow su
       gawk diffutils findutils gnused gnugrep
       gnutar gzip bzip2 xz
