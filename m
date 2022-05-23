From: "edef" <edef@edef.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gnupg: fix large message signing with EdDSA keys
Date: Mon, 23 May 2022 20:29:13 +0000
Message-ID: <174184.patch.e20e566b5f30@nixpkgs.nixlore.dev>
In-Reply-To: <174184@nixpkgs.nixlore.dev>
References: <174184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174184/commits/e20e566b5f30bc0874215b16b873117504869070
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usability fixes for using GnuPG with Ed25519 on OpenPGP smartcards,
eg YubiKeys.
---
 ...-Fix-signing-messages-over-475-bytes.patch | 56 +++++++++++++++++++
 ...signing-large-messages-with-EdDSA-ke.patch | 31 ++++++++++
 pkgs/tools/security/gnupg/23.nix              |  2 +
 3 files changed, 89 insertions(+)
 create mode 100644 pkgs/tools/security/gnupg/0001-agent-Fix-signing-messages-over-475-bytes.patch
 create mode 100644 pkgs/tools/security/gnupg/0002-scd-openpgp-Fix-signing-large-messages-with-EdDSA-ke.patch

diff --git a/pkgs/tools/security/gnupg/0001-agent-Fix-signing-messages-over-475-bytes.patch b/pkgs/tools/security/gnupg/0001-agent-Fix-signing-messages-over-475-bytes.patch
new file mode 100644
index 000000000000..a1d756718a66
--- /dev/null
+++ b/pkgs/tools/security/gnupg/0001-agent-Fix-signing-messages-over-475-bytes.patch
@@ -0,0 +1,56 @@
+From e286d67461051a204d456f9d54514ed8066d4d4b Mon Sep 17 00:00:00 2001
+From: Puck Meerburg <puck@puckipedia.com>
+Date: Mon, 13 Jan 2020 17:08:37 +0000
+Subject: [PATCH] agent: Fix signing messages over 475 bytes.
+
+* agent/call-scd.c (agent_card_pksign): Use SETDATA --append.
+--
+
+EdDSA signatures require the actual message, rather than just the hash,
+so the data might not fit in a single SETDATA command. This patch
+implements the required changes.
+---
+ agent/call-scd.c | 25 ++++++++++++++++++-------
+ 1 file changed, 18 insertions(+), 7 deletions(-)
+
+diff --git a/agent/call-scd.c b/agent/call-scd.c
+index 154ea34d9..d1d6391e6 100644
+--- a/agent/call-scd.c
++++ b/agent/call-scd.c
+@@ -489,15 +489,26 @@ agent_card_pksign (ctrl_t ctrl,
+   if (!mdalgo)
+     return gpg_error (GPG_ERR_NOT_IMPLEMENTED);
+ 
+-  if (indatalen*2 + 50 > DIM(line))
+-    return unlock_scd (ctrl, gpg_error (GPG_ERR_GENERAL));
++  size_t processed_data = 0;
++  while (processed_data < indatalen) {
++    size_t bytes = (DIM(line) - 50) / 2;
++    if (indatalen - processed_data < bytes)
++        bytes = indatalen - processed_data;
+ 
+-  bin2hex (indata, indatalen, stpcpy (line, "SETDATA "));
++    char *start;
++    if (processed_data == 0)
++      start = stpcpy (line, "SETDATA ");
++    else
++      start = stpcpy (line, "SETDATA --append ");
+ 
+-  rc = assuan_transact (daemon_ctx (ctrl), line,
+-                        NULL, NULL, NULL, NULL, pincache_put_cb, NULL);
+-  if (rc)
+-    return unlock_scd (ctrl, rc);
++    bin2hex (indata + processed_data, bytes, start);
++    rc = assuan_transact (daemon_ctx (ctrl), line,
++                          NULL, NULL, NULL, NULL, pincache_put_cb, NULL);
++    if (rc)
++      return unlock_scd (ctrl, rc);
++
++    processed_data += bytes;
++  }
+ 
+   init_membuf (&data, 1024);
+   inqparm.ctx = daemon_ctx (ctrl);
+-- 
+2.35.3
+
diff --git a/pkgs/tools/security/gnupg/0002-scd-openpgp-Fix-signing-large-messages-with-EdDSA-ke.patch b/pkgs/tools/security/gnupg/0002-scd-openpgp-Fix-signing-large-messages-with-EdDSA-ke.patch
new file mode 100644
index 000000000000..c41995ca1c19
--- /dev/null
+++ b/pkgs/tools/security/gnupg/0002-scd-openpgp-Fix-signing-large-messages-with-EdDSA-ke.patch
@@ -0,0 +1,31 @@
+From dac6de55652c5c181b02df1eebefefad2a467c81 Mon Sep 17 00:00:00 2001
+From: Puck Meerburg <puck@puckipedia.com>
+Date: Mon, 13 Jan 2020 17:09:38 +0000
+Subject: [PATCH] scd:openpgp: Fix signing large messages with EdDSA keys.
+
+* scd/app-openpgp.c (do_sign): Use exmode=1 for EdDSA.
+---
+ scd/app-openpgp.c | 7 +++++++
+ 1 file changed, 7 insertions(+)
+
+diff --git a/scd/app-openpgp.c b/scd/app-openpgp.c
+index 76a15d00e..0280923c8 100644
+--- a/scd/app-openpgp.c
++++ b/scd/app-openpgp.c
+@@ -5336,6 +5336,13 @@ do_sign (app_t app, ctrl_t ctrl, const char *keyidstr, int hashalgo,
+       exmode = 1;    /* Use extended length.  */
+       le_value = app->app_local->keyattr[0].rsa.n_bits / 8;
+     }
++  else if (app->app_local->cardcap.ext_lc_le
++           && app->app_local->keyattr[0].key_type == KEY_TYPE_ECC
++           && app->app_local->keyattr[0].ecc.flags & ECC_FLAG_DJB_TWEAK)
++    {
++      exmode = 1;
++      le_value = 0;
++    }
+   else
+     {
+       exmode = 0;
+-- 
+2.35.3
+
diff --git a/pkgs/tools/security/gnupg/23.nix b/pkgs/tools/security/gnupg/23.nix
index f2d60f211112..f44b15f03d9f 100644
--- a/pkgs/tools/security/gnupg/23.nix
+++ b/pkgs/tools/security/gnupg/23.nix
@@ -34,6 +34,8 @@ stdenv.mkDerivation rec {
     ./tests-add-test-cases-for-import-without-uid.patch
     ./allow-import-of-previously-known-keys-even-without-UI.patch
     ./accept-subkeys-with-a-good-revocation-but-no-self-sig.patch
+    ./0001-agent-Fix-signing-messages-over-475-bytes.patch
+    ./0002-scd-openpgp-Fix-signing-large-messages-with-EdDSA-ke.patch
   ];
   postPatch = ''
     sed -i 's,\(hkps\|https\)://keyserver.ubuntu.com,hkps://keys.openpgp.org,g' configure configure.ac doc/dirmngr.texi doc/gnupg.info-1
