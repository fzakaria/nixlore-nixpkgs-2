From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/65] fixup! gpgme: fix a test after disallowing compressed signatures
Date: Fri, 08 Jul 2022 18:25:50 +0000
Message-ID: <180752.patch.7f46dd7c3cf8@nixpkgs.nixlore.dev>
In-Reply-To: <180752@nixpkgs.nixlore.dev>
References: <180752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180752/commits/7f46dd7c3cf8631c723d5f8fb4ba27630a98c627
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1fc760419dd067b0747f934957e901a40d1c4ce4)
---
 .../gpgme/test_t-verify_double-plaintext.patch        | 11 +++++++++++
 1 file changed, 11 insertions(+)
 create mode 100644 pkgs/development/libraries/gpgme/test_t-verify_double-plaintext.patch

diff --git a/pkgs/development/libraries/gpgme/test_t-verify_double-plaintext.patch b/pkgs/development/libraries/gpgme/test_t-verify_double-plaintext.patch
new file mode 100644
index 000000000000..566e057f7bee
--- /dev/null
+++ b/pkgs/development/libraries/gpgme/test_t-verify_double-plaintext.patch
@@ -0,0 +1,11 @@
+--- a/tests/gpg/t-verify.c
++++ b/tests/gpg/t-verify.c
+@@ -304,7 +304,7 @@
+   err = gpgme_data_new (&text);
+   fail_if_err (err);
+   err = gpgme_op_verify (ctx, sig, NULL, text);
+-  if (gpgme_err_code (err) != GPG_ERR_BAD_DATA)
++  if (gpgme_err_code (err) == GPG_ERR_NO_ERROR)
+     {
+       fprintf (stderr, "%s:%i: Double plaintext message not detected\n",
+ 	       PGM, __LINE__);
