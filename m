From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: khal won't build on master because of failing tests
Date: Sun, 22 Jan 2023 17:10:32 +0000
Message-ID: <205014.c1399548865@nixpkgs.nixlore.dev>
In-Reply-To: <205014@nixpkgs.nixlore.dev>
References: <205014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205014#issuecomment-1399548865
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like it started to fail again, with a different set of tests:

```
error: builder for '/nix/store/bbbcrp1jxfmm1sw2nz6h0n03mjwnhwjm-khal-0.10.5.drv' failed with exit code 1;
       last 10 log lines:
       > FAILED tests/parse_datetime_test.py::test_leap_year - AssertionError: assert b'BEGIN:VEVEN...ND:VEVENT\r\n' == b'BEGIN:VEVEN...ND...
       > FAILED tests/parse_datetime_test.py::test_description - AssertionError: assert b'BEGIN:VEVEN...ND:VEVENT\r\n' == b'BEGIN:VEVEN...ND...
       > FAILED tests/parse_datetime_test.py::test_repeat_floating - AssertionError: assert ('VEVENT', b'..., frozenset()) == ('VEVENT', b'..., ...
       > FAILED tests/parse_datetime_test.py::test_repeat_localized - AssertionError: assert ('VEVENT', b'..., frozenset()) == ('VEVENT', b'..., ...
       > FAILED tests/parse_datetime_test.py::test_alarm - AssertionError: assert b'BEGIN:VEVEN...ND:VEVENT\r\n' == b'BEGIN:VEVEN...ND...
       > FAILED tests/parse_datetime_test.py::test_description_and_location_and_categories - AssertionError: assert b'BEGIN:VEVEN...ND:VEVENT\r\n' == b'BEGIN:VEVEN...ND...
       > FAILED tests/vtimezone_test.py::test_berlin - AssertionError: assert b'BEGIN:STANDARD\r\nDTSTART;VALUE=DATE-TIME:20141026...
       > FAILED tests/vtimezone_test.py::test_berlin_rdate - AssertionError: assert b'BEGIN:STANDARD\r\nDTSTART;VALUE=DATE-TIME:20141026...
       > ===== 19 failed, 282 passed, 6 deselected, 1 xfailed, 2 xpassed in 55.76s ======
       > /nix/store/chilfhdcsnmwjl7igrw26j1lrc0zar35-stdenv-linux/setup: line 1570: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/bbbcrp1jxfmm1sw2nz6h0n03mjwnhwjm-khal-0.10.5.drv'.
```

Maybe we should just disable testing on this package?
