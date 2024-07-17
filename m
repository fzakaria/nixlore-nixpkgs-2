From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fluent-pygments: init at 1.0
Date: Wed, 17 Jul 2024 11:48:54 +0000
Message-ID: <255937.r2182684458@nixpkgs.nixlore.dev>
In-Reply-To: <255937@nixpkgs.nixlore.dev>
References: <255937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255937#pullrequestreview-2182684458
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There is now a test failure for fluent-runtime:
```
python3.12-fluent-runtime> =================================== FAILURES ===================================
python3.12-fluent-runtime> _________________________ TestFluentDate.test_timeZone _________________________
python3.12-fluent-runtime> self = <tests.test_types.TestFluentDate testMethod=test_timeZone>
python3.12-fluent-runtime>     def test_timeZone(self):
python3.12-fluent-runtime>         en_GB = Locale.parse('en_GB')
python3.12-fluent-runtime>         LondonTZ = pytz.timezone('Europe/London')
python3.12-fluent-runtime>         # 1st July is a date in British Summer Time
python3.12-fluent-runtime>         # datetime object with tzinfo set to BST
python3.12-fluent-runtime>         dt1 = datetime(2018, 7, 1, 23, 30, 0, tzinfo=pytz.UTC).astimezone(LondonTZ)
python3.12-fluent-runtime>         fd1 = fluent_date(dt1, dateStyle='short', timeStyle='short')
python3.12-fluent-runtime>         self.assertEqual(fd1.format(en_GB), '02/07/2018, 00:30')
python3.12-fluent-runtime>         fd1b = fluent_date(dt1, dateStyle='full', timeStyle='full')
python3.12-fluent-runtime> >       self.assertRegex(fd1b.format(en_GB), '^Monday, 2 July 2018(,| at) 00:30:00 British Summer Time$')
python3.12-fluent-runtime> E       AssertionError: Regex didn't match: '^Monday, 2 July 2018(,| at) 00:30:00 British Summer Time$' not found in 'Monday 2 July 2018, 00:30:00 British Summer Time'
python3.12-fluent-runtime> tests/test_types.py:249: AssertionError
python3.12-fluent-runtime> =============================== warnings summary ===============================
python3.12-fluent-runtime> tests/test_types.py::TestFluentDate::test_copy_attributes
python3.12-fluent-runtime>   /build/source/fluent.runtime/fluent/runtime/types.py:308: UserWarning: FluentDateType option hour12 is not yet supported
python3.12-fluent-runtime>     warnings.warn(f"FluentDateType option {k} is not yet supported")
python3.12-fluent-runtime> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
python3.12-fluent-runtime> =========================== short test summary info ============================
python3.12-fluent-runtime> FAILED tests/test_types.py::TestFluentDate::test_timeZone - AssertionError: Regex didn't match: '^Monday, 2 July 2018(,| at) 00:30:00 B...
python3.12-fluent-runtime> ============= 1 failed, 179 passed, 1 skipped, 1 warning in 0.31s ==============
python3.12-fluent-runtime> /nix/store/5r0df66ikad3xw06azlqvswcvncll8wa-stdenv-linux/setup: line 1641: pop_var_context: head of shell_variables not a function context
```
