From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: 2.35-163 -> 2.35-218
Date: Thu, 08 Dec 2022 13:26:20 +0000
Message-ID: <201805.c1342735635@nixpkgs.nixlore.dev>
In-Reply-To: <201805@nixpkgs.nixlore.dev>
References: <201805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201805#issuecomment-1342735635
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I've been unable to find any reference to the regression in `.twisted` tests.  It's triggered by glibc commit
https://sourceware.org/git/?p=glibc.git;a=commit;h=f6d4c1ac648c4ff8baad94500df0bb13108a4f79
(bisected, easy to revert atop latest 2.35-224)

Full failure log, for reference:
```
===============================================================================
[FAIL]
Traceback (most recent call last):
  File "/nix/store/l2dwsswg8dd2ybqpxjy3a1iqsf5lj9d5-python3.10-twisted-22.10.0/lib/python3.10/site-packages/tw
isted/logger/test/test_format.py", line 251, in test_formatTimeDefault
    self.assertEqual(
  File "/nix/store/l2dwsswg8dd2ybqpxjy3a1iqsf5lj9d5-python3.10-twisted-22.10.0/lib/python3.10/site-packages/tw
isted/trial/_synctest.py", line 441, in assertEqual
    super().assertEqual(first, second, msg)
  File "/nix/store/xwz1n452s7913wj1338514lqzajmbgla-python3-3.10.8/lib/python3.10/unittest/case.py", line 845,
 in assertEqual
    assertion_func(first, second, msg=msg)
  File "/nix/store/xwz1n452s7913wj1338514lqzajmbgla-python3-3.10.8/lib/python3.10/unittest/case.py", line 1226
, in assertMultiLineEqual
    self.fail(self._formatMessage(msg, standardMsg))
twisted.trial.unittest.FailTest: '2013-09-24T10:40:47+0000 [-#-] XYZZY\n' != '2013-09-24T11:40:47+0000 [-#-] XYZZY\n'
- 2013-09-24T10:40:47+0000 [-#-] XYZZY
?             ^
+ 2013-09-24T11:40:47+0000 [-#-] XYZZY
?             ^


twisted.logger.test.test_format.ClassicLogFormattingTests.test_formatTimeDefault
===============================================================================
[FAIL]
Traceback (most recent call last):
  File "/nix/store/l2dwsswg8dd2ybqpxjy3a1iqsf5lj9d5-python3.10-twisted-22.10.0/lib/python3.10/site-packages/twisted/logger/test/test_format.py", line 589, in test_eventAsTextTimestampOnly
    self.assertEqual(
  File "/nix/store/l2dwsswg8dd2ybqpxjy3a1iqsf5lj9d5-python3.10-twisted-22.10.0/lib/python3.10/site-packages/twisted/trial/_synctest.py", line 441, in assertEqual
    super().assertEqual(first, second, msg)
  File "/nix/store/xwz1n452s7913wj1338514lqzajmbgla-python3-3.10.8/lib/python3.10/unittest/case.py", line 845, in assertEqual
    assertion_func(first, second, msg=msg)
  File "/nix/store/xwz1n452s7913wj1338514lqzajmbgla-python3-3.10.8/lib/python3.10/unittest/case.py", line 1226, in assertMultiLineEqual
    self.fail(self._formatMessage(msg, standardMsg))
twisted.trial.unittest.FailTest: '2013-09-24T10:40:47+0000 ABCD' != '2013-09-24T11:40:47+0000 ABCD'
- 2013-09-24T10:40:47+0000 ABCD
?             ^
+ 2013-09-24T11:40:47+0000 ABCD
?             ^


twisted.logger.test.test_format.EventAsTextTests.test_eventAsTextTimestampOnly
===============================================================================
[FAIL]
Traceback (most recent call last):
  File "/nix/store/l2dwsswg8dd2ybqpxjy3a1iqsf5lj9d5-python3.10-twisted-22.10.0/lib/python3.10/site-packages/twisted/logger/test/test_format.py", line 176, in test_formatTimeWithDefaultFormat
    testForTimeZone(
  File "/nix/store/l2dwsswg8dd2ybqpxjy3a1iqsf5lj9d5-python3.10-twisted-22.10.0/lib/python3.10/site-packages/twisted/logger/test/test_format.py", line 172, in testForTimeZone
    self.assertEqual(formatTime(localDST), expectedDST)
  File "/nix/store/l2dwsswg8dd2ybqpxjy3a1iqsf5lj9d5-python3.10-twisted-22.10.0/lib/python3.10/site-packages/twisted/trial/_synctest.py", line 441, in assertEqual
    super().assertEqual(first, second, msg)
  File "/nix/store/xwz1n452s7913wj1338514lqzajmbgla-python3-3.10.8/lib/python3.10/unittest/case.py", line 845, in assertEqual
    assertion_func(first, second, msg=msg)
  File "/nix/store/xwz1n452s7913wj1338514lqzajmbgla-python3-3.10.8/lib/python3.10/unittest/case.py", line 1226, in assertMultiLineEqual
    self.fail(self._formatMessage(msg, standardMsg))
twisted.trial.unittest.FailTest: '2006-06-29T23:00:00+0000' != '2006-06-30T00:00:00+0000'
- 2006-06-29T23:00:00+0000
?         ^^ ^^
+ 2006-06-30T00:00:00+0000
?         ^^ ^^


twisted.logger.test.test_format.TimeFormattingTests.test_formatTimeWithDefaultFormat
-------------------------------------------------------------------------------
```
and the relevant source file:
 https://github.com/twisted/twisted/blob/twisted-22.10.0/src/twisted/logger/test/test_format.py
 
 EDIT: I tried e-mailing the author of the glibc patch.
