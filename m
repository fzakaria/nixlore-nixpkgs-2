From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] python3.pkgs.gpgme: fix a test
Date: Thu, 21 Jul 2022 16:28:49 +0000
Message-ID: <182354.patch.f69b7bbcda8b@nixpkgs.nixlore.dev>
In-Reply-To: <182354@nixpkgs.nixlore.dev>
References: <182354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182354/commits/f69b7bbcda8b299dc7aa3190a320efa7552b640d
X-GitHub-Login: IzumiRaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a python counterpart of commit db6b3e0a5ec77; /cc PR #180336

(cherry picked from commit add0201f354284b5447b1bcf6a065a9a50aebea8)
---
 .../test_t-verify_double-plaintext.patch      | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/development/libraries/gpgme/test_t-verify_double-plaintext.patch b/pkgs/development/libraries/gpgme/test_t-verify_double-plaintext.patch
index 566e057f7bee..8f866af0da91 100644
--- a/pkgs/development/libraries/gpgme/test_t-verify_double-plaintext.patch
+++ b/pkgs/development/libraries/gpgme/test_t-verify_double-plaintext.patch
@@ -9,3 +9,23 @@
      {
        fprintf (stderr, "%s:%i: Double plaintext message not detected\n",
  	       PGM, __LINE__);
+--- a/lang/python/tests/t-verify.py
++++ b/lang/python/tests/t-verify.py
+@@ -142,7 +142,7 @@
+     c.op_verify(sig, None, text)
+ except Exception as e:
+     assert type(e) == gpg.errors.GPGMEError
+-    assert e.getcode() == gpg.errors.BAD_DATA
++    assert e.getcode() != gpg.errors.NO_ERROR
+ else:
+     assert False, "Expected an error but got none."
+ 
+@@ -178,7 +178,7 @@
+     try:
+         c.verify(double_plaintext_sig)
+     except gpg.errors.GPGMEError as e:
+-        assert e.getcode() == gpg.errors.BAD_DATA
++        assert e.getcode() != gpg.errors.NO_ERROR
+     else:
+         assert False, "Expected an error but got none."
+ 
