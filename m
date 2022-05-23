From: "edef" <edef@edef.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gnupg: permit offloading raw EdDSA to smartcard signature keys
Date: Mon, 23 May 2022 20:29:14 +0000
Message-ID: <174184.patch.8c7a9b3557d2@nixpkgs.nixlore.dev>
In-Reply-To: <174184@nixpkgs.nixlore.dev>
References: <174184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174184/commits/8c7a9b3557d26fbaa319ae6701a4a2f82c21baad
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This only applies to signature keys, since do_auth already supports
this for authentication keys.
---
 ...0003-agent-Support-MD-less-operation.patch | 36 ++++++++++++++
 ...d-app-openpgp-Permit-MD-less-do_sign.patch | 49 +++++++++++++++++++
 pkgs/tools/security/gnupg/23.nix              |  2 +
 3 files changed, 87 insertions(+)
 create mode 100644 pkgs/tools/security/gnupg/0003-agent-Support-MD-less-operation.patch
 create mode 100644 pkgs/tools/security/gnupg/0004-scd-app-openpgp-Permit-MD-less-do_sign.patch

diff --git a/pkgs/tools/security/gnupg/0003-agent-Support-MD-less-operation.patch b/pkgs/tools/security/gnupg/0003-agent-Support-MD-less-operation.patch
new file mode 100644
index 000000000000..4c6e29104446
--- /dev/null
+++ b/pkgs/tools/security/gnupg/0003-agent-Support-MD-less-operation.patch
@@ -0,0 +1,36 @@
+From 2a694bda325f84276d7bb0fa8e28cfd31ee10bd2 Mon Sep 17 00:00:00 2001
+From: edef <edef@edef.eu>
+Date: Sun, 15 May 2022 01:38:54 +0000
+Subject: [PATCH] agent: Support MD-less operation.
+
+---
+ agent/call-scd.c | 6 +-----
+ 1 file changed, 1 insertion(+), 5 deletions(-)
+
+diff --git a/agent/call-scd.c b/agent/call-scd.c
+index d1d6391e6..07ea83a39 100644
+--- a/agent/call-scd.c
++++ b/agent/call-scd.c
+@@ -448,6 +448,7 @@ hash_algo_option (int algo)
+ {
+   switch (algo)
+     {
++    case 0             : return "--hash=none";
+     case GCRY_MD_MD5   : return "--hash=md5";
+     case GCRY_MD_RMD160: return "--hash=rmd160";
+     case GCRY_MD_SHA1  : return "--hash=sha1";
+@@ -484,11 +485,6 @@ agent_card_pksign (ctrl_t ctrl,
+   if (rc)
+     return rc;
+ 
+-  /* FIXME: In the mdalgo case (INDATA,INDATALEN) might be long and
+-   * thus we can't convey it on a single Assuan line.  */
+-  if (!mdalgo)
+-    return gpg_error (GPG_ERR_NOT_IMPLEMENTED);
+-
+   size_t processed_data = 0;
+   while (processed_data < indatalen) {
+     size_t bytes = (DIM(line) - 50) / 2;
+-- 
+2.35.3
+
diff --git a/pkgs/tools/security/gnupg/0004-scd-app-openpgp-Permit-MD-less-do_sign.patch b/pkgs/tools/security/gnupg/0004-scd-app-openpgp-Permit-MD-less-do_sign.patch
new file mode 100644
index 000000000000..8fa81be39e30
--- /dev/null
+++ b/pkgs/tools/security/gnupg/0004-scd-app-openpgp-Permit-MD-less-do_sign.patch
@@ -0,0 +1,49 @@
+From 1fd11aca9859675a4c3e79d6a26337906a598906 Mon Sep 17 00:00:00 2001
+From: edef <edef@edef.eu>
+Date: Sun, 15 May 2022 02:09:34 +0000
+Subject: [PATCH] scd/app-openpgp: Permit MD-less do_sign.
+
+---
+ scd/app-openpgp.c | 12 ++++++++++--
+ 1 file changed, 10 insertions(+), 2 deletions(-)
+
+diff --git a/scd/app-openpgp.c b/scd/app-openpgp.c
+index 0280923c8..fda5bb4dd 100644
+--- a/scd/app-openpgp.c
++++ b/scd/app-openpgp.c
+@@ -5230,6 +5230,8 @@ do_sign (app_t app, ctrl_t ctrl, const char *keyidstr, int hashalgo,
+             || indatalen == 48 || indatalen ==64)
+            && app->app_local->extcap.is_v2)
+     ;  /* Assume a plain SHA-3 digest has been given.  */
++  else if (!hashalgo)
++    ;
+   else
+     {
+       log_error (_("card does not support digest algorithm %s\n"),
+@@ -5273,6 +5275,8 @@ do_sign (app_t app, ctrl_t ctrl, const char *keyidstr, int hashalgo,
+       else
+         return gpg_error (GPG_ERR_UNSUPPORTED_ALGORITHM);
+     }
++  else if (!hashalgo)
++    ;
+   else
+     {
+       datalen = indatalen;
+@@ -5348,8 +5352,12 @@ do_sign (app_t app, ctrl_t ctrl, const char *keyidstr, int hashalgo,
+       exmode = 0;
+       le_value = 0;
+     }
+-  rc = iso7816_compute_ds (app_get_slot (app), exmode, data, datalen, le_value,
+-                           outdata, outdatalen);
++  if (hashalgo)
++    rc = iso7816_compute_ds (app_get_slot (app), exmode, data, datalen, le_value,
++                             outdata, outdatalen);
++  else
++    rc = iso7816_compute_ds (app_get_slot (app), exmode, indata, indatalen, le_value,
++                             outdata, outdatalen);
+   if (gpg_err_code (rc) == GPG_ERR_TIMEOUT)
+     clear_chv_status (app, ctrl, 1);
+   else if (!rc && app->force_chv1)
+-- 
+2.35.3
+
diff --git a/pkgs/tools/security/gnupg/23.nix b/pkgs/tools/security/gnupg/23.nix
index f44b15f03d9f..36ae73e6f035 100644
--- a/pkgs/tools/security/gnupg/23.nix
+++ b/pkgs/tools/security/gnupg/23.nix
@@ -36,6 +36,8 @@ stdenv.mkDerivation rec {
     ./accept-subkeys-with-a-good-revocation-but-no-self-sig.patch
     ./0001-agent-Fix-signing-messages-over-475-bytes.patch
     ./0002-scd-openpgp-Fix-signing-large-messages-with-EdDSA-ke.patch
+    ./0003-agent-Support-MD-less-operation.patch
+    ./0004-scd-app-openpgp-Permit-MD-less-do_sign.patch
   ];
   postPatch = ''
     sed -i 's,\(hkps\|https\)://keyserver.ubuntu.com,hkps://keys.openpgp.org,g' configure configure.ac doc/dirmngr.texi doc/gnupg.info-1
