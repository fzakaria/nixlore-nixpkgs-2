From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django_4: enable tests
Date: Fri, 19 Aug 2022 11:59:49 +0000
Message-ID: <177213.c1220591151@nixpkgs.nixlore.dev>
In-Reply-To: <177213@nixpkgs.nixlore.dev>
References: <177213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177213#issuecomment-1220591151
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After #187436. Something is still going wrong with datetime/zoneinfo.
```pytb
python3.10-Django> ======================================================================
python3.10-Django> FAIL: test_different_timezones (utils_tests.test_timesince.TimesinceTests)
python3.10-Django> When using two different timezones.
python3.10-Django> ----------------------------------------------------------------------
python3.10-Django> Traceback (most recent call last):
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 59, in testPartExecutor
python3.10-Django>     yield
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 591, in run
python3.10-Django>     self._callTestMethod(testMethod)
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 549, in _callTestMethod
python3.10-Django>     method()
python3.10-Django>   File "/build/Django-4.1/tests/utils_tests/test_timesince.py", line 135, in test_different_timezones
python3.10-Django>     self.assertEqual(timeuntil(now_tz), "0\xa0minutes")
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 845, in assertEqual
python3.10-Django>     assertion_func(first, second, msg=msg)
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 1226, in assertMultiLineEqual
python3.10-Django>     self.fail(self._formatMessage(msg, standardMsg))
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 675, in fail
python3.10-Django>     raise self.failureException(msg)
python3.10-Django> AssertionError: '4\xa0hours, 59\xa0minutes' != '0\xa0minutes'
python3.10-Django> - 4 hours, 59 minutes
python3.10-Django> + 0 minutes
python3.10-Django> 
python3.10-Django> 
python3.10-Django> ======================================================================
python3.10-Django> FAIL: test_date_header_localtime (mail.tests.MailTimeZoneTests)
python3.10-Django> EMAIL_USE_LOCALTIME=True creates a datetime in the local time zone.
python3.10-Django> ----------------------------------------------------------------------
python3.10-Django> Traceback (most recent call last):
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 59, in testPartExecutor
python3.10-Django>     yield
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 591, in run
python3.10-Django>     self._callTestMethod(testMethod)
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 549, in _callTestMethod
python3.10-Django>     method()
python3.10-Django>   File "/nix/store/nnrafjbdp8rjmcqpadxhn4rs3s1h3y5y-python3.10-Django-4.1/lib/python3.10/site-packages/django/test/utils.py", line 460, in inner
python3.10-Django>     return func(*args, **kwargs)
python3.10-Django>   File "/build/Django-4.1/tests/mail/tests.py", line 1138, in test_date_header_localtime
python3.10-Django>     self.assertTrue(
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 687, in assertTrue
python3.10-Django>     raise self.failureException(msg)
python3.10-Django> AssertionError: False is not true
python3.10-Django> 
python3.10-Django> ======================================================================
python3.10-Django> FAIL: test_datetime_with_local_tzinfo (utils_tests.test_dateformat.DateFormatTests)
python3.10-Django> ----------------------------------------------------------------------
python3.10-Django> Traceback (most recent call last):
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 59, in testPartExecutor
python3.10-Django>     yield
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 591, in run
python3.10-Django>     self._callTestMethod(testMethod)
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 549, in _callTestMethod
python3.10-Django>     method()
python3.10-Django>   File "/build/Django-4.1/tests/utils_tests/test_dateformat.py", line 43, in test_datetime_with_local_tzinfo
python3.10-Django>     self.assertEqual(
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 845, in assertEqual
python3.10-Django>     assertion_func(first, second, msg=msg)
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 838, in _baseAssertEqual
python3.10-Django>     raise self.failureException(msg)
python3.10-Django> AssertionError: datetime.datetime(2009, 5, 16, 3, 30, 30) != datetime.datetime(2009, 5, 16, 5, 30, 30)
python3.10-Django> 
python3.10-Django> ======================================================================
python3.10-Django> FAIL: test_datetime_with_tzinfo (utils_tests.test_dateformat.DateFormatTests)
python3.10-Django> ----------------------------------------------------------------------
python3.10-Django> Traceback (most recent call last):
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 59, in testPartExecutor
python3.10-Django>     yield
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 591, in run
python3.10-Django>     self._callTestMethod(testMethod)
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 549, in _callTestMethod
python3.10-Django>     method()
python3.10-Django>   File "/build/Django-4.1/tests/utils_tests/test_dateformat.py", line 55, in test_datetime_with_tzinfo
python3.10-Django>     self.assertEqual(
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 845, in assertEqual
python3.10-Django>     assertion_func(first, second, msg=msg)
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 838, in _baseAssertEqual
python3.10-Django>     raise self.failureException(msg)
python3.10-Django> AssertionError: datetime.datetime(2009, 5, 16, 3, 30, 30) != datetime.datetime(2009, 5, 16, 5, 30, 30)
python3.10-Django> 
python3.10-Django> ======================================================================
python3.10-Django> FAIL: test_timezones (utils_tests.test_dateformat.DateFormatTests) [<object object at 0x7ffde4368390>] (specifier='U')
python3.10-Django> ----------------------------------------------------------------------
python3.10-Django> Traceback (most recent call last):
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 59, in testPartExecutor
python3.10-Django>     yield
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 498, in subTest
python3.10-Django>     yield
python3.10-Django>   File "/build/Django-4.1/tests/utils_tests/test_dateformat.py", line 177, in test_timezones
python3.10-Django>     self.assertEqual(
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 845, in assertEqual
python3.10-Django>     assertion_func(first, second, msg=msg)
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 1226, in assertMultiLineEqual
python3.10-Django>     self.fail(self._formatMessage(msg, standardMsg))
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 675, in fail
python3.10-Django>     raise self.failureException(msg)
python3.10-Django> AssertionError: '300319200' != '300315600'
python3.10-Django> - 300319200
python3.10-Django> ?      ^^
python3.10-Django> + 300315600
python3.10-Django> ?      ^^
python3.10-Django> 
python3.10-Django> 
python3.10-Django> ======================================================================
python3.10-Django> FAIL: test_timeuntil10 (template_tests.filter_tests.test_timeuntil.TimeuntilTests)
python3.10-Django> ----------------------------------------------------------------------
python3.10-Django> Traceback (most recent call last):
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 59, in testPartExecutor
python3.10-Django>     yield
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 591, in run
python3.10-Django>     self._callTestMethod(testMethod)
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 549, in _callTestMethod
python3.10-Django>     method()
python3.10-Django>   File "/nix/store/nnrafjbdp8rjmcqpadxhn4rs3s1h3y5y-python3.10-Django-4.1/lib/python3.10/site-packages/django/test/utils.py", line 460, in inner
python3.10-Django>     return func(*args, **kwargs)
python3.10-Django>   File "/build/Django-4.1/tests/template_tests/utils.py", line 58, in inner
python3.10-Django>     func(self)
python3.10-Django>   File "/build/Django-4.1/tests/template_tests/filter_tests/test_timeuntil.py", line 90, in test_timeuntil10
python3.10-Django>     self.assertEqual(output, "0\xa0minutes")
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 845, in assertEqual
python3.10-Django>     assertion_func(first, second, msg=msg)
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 838, in _baseAssertEqual
python3.10-Django>     raise self.failureException(msg)
python3.10-Django> AssertionError: '4\xa0hours, 59\xa0minutes' != '0\xa0minutes'
python3.10-Django> 
python3.10-Django> ======================================================================
python3.10-Django> FAIL: test_timeuntil11 (template_tests.filter_tests.test_timeuntil.TimeuntilTests)
python3.10-Django> ----------------------------------------------------------------------
python3.10-Django> Traceback (most recent call last):
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 59, in testPartExecutor
python3.10-Django>     yield
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 591, in run
python3.10-Django>     self._callTestMethod(testMethod)
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 549, in _callTestMethod
python3.10-Django>     method()
python3.10-Django>   File "/nix/store/nnrafjbdp8rjmcqpadxhn4rs3s1h3y5y-python3.10-Django-4.1/lib/python3.10/site-packages/django/test/utils.py", line 460, in inner
python3.10-Django>     return func(*args, **kwargs)
python3.10-Django>   File "/build/Django-4.1/tests/template_tests/utils.py", line 58, in inner
python3.10-Django>     func(self)
python3.10-Django>   File "/build/Django-4.1/tests/template_tests/filter_tests/test_timeuntil.py", line 96, in test_timeuntil11
python3.10-Django>     self.assertEqual(output, "0\xa0minutes")
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 845, in assertEqual
python3.10-Django>     assertion_func(first, second, msg=msg)
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 838, in _baseAssertEqual
python3.10-Django>     raise self.failureException(msg)
python3.10-Django> AssertionError: '4\xa0hours, 59\xa0minutes' != '0\xa0minutes'
python3.10-Django> 
python3.10-Django> ======================================================================
python3.10-Django> FAIL: test_fails_squash_migration_manual_porting (migrations.test_commands.OptimizeMigrationTests)
python3.10-Django> ----------------------------------------------------------------------
python3.10-Django> Traceback (most recent call last):
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 59, in testPartExecutor
python3.10-Django>     yield
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 591, in run
python3.10-Django>     self._callTestMethod(testMethod)
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 549, in _callTestMethod
python3.10-Django>     method()
python3.10-Django>   File "/build/Django-4.1/tests/migrations/test_commands.py", line 3014, in test_fails_squash_migration_manual_porting
python3.10-Django>     with self.assertRaisesMessage(CommandError, msg):
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/contextlib.py", line 153, in __exit__
python3.10-Django>     self.gen.throw(typ, value, traceback)
python3.10-Django>   File "/nix/store/nnrafjbdp8rjmcqpadxhn4rs3s1h3y5y-python3.10-Django-4.1/lib/python3.10/site-packages/django/test/testcases.py", line 879, in _assert_raises_or_warns_cm
python3.10-Django>     self.assertIn(expected_message, str(getattr(cm, cm_attr)))
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 1112, in assertIn
python3.10-Django>     self.fail(self._formatMessage(msg, standardMsg))
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 675, in fail
python3.10-Django>     raise self.failureException(msg)
python3.10-Django> AssertionError: 'Migration will require manual porting but is already a squashed migration.\nTransition to a normal migration first: https://docs.djangoproject.com/en/dev/topics/migrations/#squashing-migrations' not found in 'Migration will require manual porting but is already a squashed migration.\nTransition to a normal migration first: https://docs.djangoproject.com/en/4.1/topics/migrations/#squashing-migrations'
python3.10-Django> 
python3.10-Django> ======================================================================
python3.10-Django> FAIL: test_incorrect_timezone (settings_tests.tests.SettingsTests)
python3.10-Django> ----------------------------------------------------------------------
python3.10-Django> Traceback (most recent call last):
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 59, in testPartExecutor
python3.10-Django>     yield
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 591, in run
python3.10-Django>     self._callTestMethod(testMethod)
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 549, in _callTestMethod
python3.10-Django>     method()
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/mock.py", line 1369, in patched
python3.10-Django>     return func(*newargs, **newkeywargs)
python3.10-Django>   File "/build/Django-4.1/tests/settings_tests/tests.py", line 348, in test_incorrect_timezone
python3.10-Django>     with self.assertRaisesMessage(ValueError, "Incorrect timezone setting: test"):
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/contextlib.py", line 142, in __exit__
python3.10-Django>     next(self.gen)
python3.10-Django>   File "/nix/store/nnrafjbdp8rjmcqpadxhn4rs3s1h3y5y-python3.10-Django-4.1/lib/python3.10/site-packages/django/test/testcases.py", line 877, in _assert_raises_or_warns_cm
python3.10-Django>     with func(expected_exception) as cm:
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 226, in __exit__
python3.10-Django>     self._raiseFailure("{} not raised".format(exc_name))
python3.10-Django>   File "/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py", line 163, in _raiseFailure
python3.10-Django>     raise self.test_case.failureException(msg)
python3.10-Django> AssertionError: ValueError not raised
python3.10-Django> 
python3.10-Django> ----------------------------------------------------------------------
python3.10-Django> Ran 15851 tests in 58.782s
python3.10-Django> 
python3.10-Django> FAILED (failures=9, skipped=1244, expected failures=5)
