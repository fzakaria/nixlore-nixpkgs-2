From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] use non-nixos friendlier path for nss modules
Date: Wed, 22 Sep 2021 16:19:56 +0000
Message-ID: <138965.patch.65821f482ee3@nixpkgs.nixlore.dev>
In-Reply-To: <138965@nixpkgs.nixlore.dev>
References: <138965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138965/commits/65821f482ee3e879374429898c4c7912c1876a76
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/from_md/release-notes/rl-2111.section.xml    | 2 +-
 ...nss_module.c-try-loading-NSS-modules-from-run-nss-mo.patch | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
index 11fb4211af8b..f10248fcc4c5 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
@@ -1058,7 +1058,7 @@ Superuser created successfully.
       <listitem>
         <para>
           NSS modules are now globally provided (by a
-          <literal>/run/nss-modules</literal> symlink), similar to how
+          <literal>/nix/var/nix/profiles/system/sw/lib/</literal> symlink), similar to how
           we handle OpenGL drivers.
         </para>
         <para>
diff --git a/pkgs/development/libraries/glibc/0001-nss_module.c-try-loading-NSS-modules-from-run-nss-mo.patch b/pkgs/development/libraries/glibc/0001-nss_module.c-try-loading-NSS-modules-from-run-nss-mo.patch
index 2ad20c6a9ff7..ddd6ff1d9cd8 100644
--- a/pkgs/development/libraries/glibc/0001-nss_module.c-try-loading-NSS-modules-from-run-nss-mo.patch
+++ b/pkgs/development/libraries/glibc/0001-nss_module.c-try-loading-NSS-modules-from-run-nss-mo.patch
@@ -1,7 +1,7 @@
 From 65a211ee3604733dceba13062f956256a573f27c Mon Sep 17 00:00:00 2001
 From: Florian Klink <flokli@flokli.de>
 Date: Sun, 19 Sep 2021 13:26:33 +0200
-Subject: [PATCH] nss_module.c: try loading NSS modules from /run/nss-modules
+Subject: [PATCH] nss_module.c: try loading NSS modules from /nix/var/nix/profiles/system/sw/lib/
  as a fallback
 
 Previously, glibc only looked for NSS modules in ${glibc.out}/lib
@@ -32,7 +32,7 @@ index 6c5f341f..44cfc2a4 100644
 +       /run/nss-modules, to allow loading NixOS-provided NSS modules. */
 +    if(handle == NULL)
 +      {
-+        const char *nix_glibc_nss_path = "/run/nss-modules/lib/";
++        const char *nix_glibc_nss_path = "/nix/var/nix/profiles/system/sw/lib/";
 +        char shlib_path[1024];
 +        size_t shlib_pathlen = strlen(nix_glibc_nss_path) + strlen(shlib_name);
 +
