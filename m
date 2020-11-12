From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty tests fail on Darwin
Date: Thu, 12 Nov 2020 21:29:46 +0000
Message-ID: <103638.c726352908@nixpkgs.nixlore.dev>
In-Reply-To: <103638@nixpkgs.nixlore.dev>
References: <103638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103638#issuecomment-726352908
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it fail reliably?
Try applying this patch to kitty and see if it prints a font while executing the tests:
```diff
diff --git a/kitty_tests/fonts.py b/kitty_tests/fonts.py
index eea9feaa..b526f6a1 100644
--- a/kitty_tests/fonts.py
+++ b/kitty_tests/fonts.py
@@ -120,7 +120,7 @@ def test_fallback_font_not_last_resort(self):
         orig, buf = sys.stderr, StringIO()
         sys.stderr = buf
         try:
-            self.assertRaises(ValueError, get_fallback_font, '\U0010FFFF', False, False)
+            print(get_fallback_font('\U0010FFFF', False, False))
         finally:
             sys.stderr = orig
         self.assertIn('LastResort', buf.getvalue())
```
Some other things you could try:
Somehow find out if any of your fonts, especially "Input Fonts" contains the symbol that can be printed with `python -c "print('\U0010FFFF')"`. `kitty --config NONE --debug-font-fallback python -c "print('\U0010FFFF');input()"` may or may not help you with that, not sure.
What happens when you modify the code of kitty in `kitty_tests/fonts.py`, line 123 and change the value in the string slightly?
