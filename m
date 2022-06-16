From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mailman-web does not build on 22.05 and unstable
Date: Thu, 16 Jun 2022 16:05:01 +0000
Message-ID: <177470.c1157848528@nixpkgs.nixlore.dev>
In-Reply-To: <177470@nixpkgs.nixlore.dev>
References: <177470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177470#issuecomment-1157848528
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/hyperkitty/tests/commands/test_import.py b/hyperkitty/tests/commands/test_import.py
index 5284e0a8..3305af72 100644
--- a/hyperkitty/tests/commands/test_import.py
+++ b/hyperkitty/tests/commands/test_import.py
@@ -364,6 +364,10 @@ msg1
 
     def test_unconvertable_message(self):
         # This message can't be converted to an email.message.EmailMessage.
+        # This fails with Python>=3.9.13 because
+        # https://bugs.python.org/issue43323 is fixed.
+        if sys.hexversion >= 0x3090df0:
+            raise SkipTest
         mbox = mailbox.mbox(os.path.join(self.tmpdir, "test.mbox"))
         # We have to do it this way to see the exception.
         with open(get_test_file("unconvertable_message.txt"), "rb") as em_file:
