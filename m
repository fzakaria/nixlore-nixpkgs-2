From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imlib2: 1.8.1 -> 1.9.1
Date: Sat, 09 Jul 2022 21:39:34 +0000
Message-ID: <180860.c1179610494@nixpkgs.nixlore.dev>
In-Reply-To: <180860@nixpkgs.nixlore.dev>
References: <180860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180860#issuecomment-1179610494
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes `feh` to fail its tests on macos 10.15 (cherry-picked to master for testing):

```
#   Failed test 'stderr_like: src/feh --list test/ok/gif test/ok/jpg test/ok/png test/ok/pnm test/fail/gif test/fail/jpg test/fail/png test/fail/pnm, (?^:feh WARNING: test/fail/... \- No Imlib2 loader for that file format\n)'
#   at test/feh.t line 104.  
#                   'feh WARNING: While loading test/fail/pnm - Unknown error (15)
# feh WARNING: While loading test/fail/png - Unknown error (15)
# feh WARNING: While loading test/fail/jpg - Unknown error (15)
# feh WARNING: While loading test/fail/gif - Unknown error (15)
# '
#     doesn't match '(?^:feh WARNING: test/fail/... \- No Imlib2 loader for that file format\n)'
```
...
```
test/feh.t ..... 62/73 # Looks like you failed 10 tests of 73.
test/feh.t ..... Dubious, test returned 10 (wstat 2560, 0xa00)
Failed 10/73 subtests 
test/mandoc.t .. # mandoc not installed, test skipped. This is NOT fatal.
test/mandoc.t .. ok

Test Summary Report
-------------------
test/feh.t   (Wstat: 2560 Tests: 73 Failed: 10)
  Failed tests:  23, 26, 29, 32, 35, 38, 41, 44, 47, 53
  Non-zero exit status: 10
Files=2, Tests=74,  1 wallclock secs ( 0.04 usr  0.01 sys +  0.41 cusr  0.43 csys =  0.89 CPU)
Result: FAIL
```

Could imlib2 have just changed the error it returns?
