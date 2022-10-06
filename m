From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Migrate from glibc's libcrypt to libxcrypt
Date: Thu, 06 Oct 2022 01:09:02 +0000
Message-ID: <181764.c1269173931@nixpkgs.nixlore.dev>
In-Reply-To: <181764@nixpkgs.nixlore.dev>
References: <181764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181764#issuecomment-1269173931
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test failure of `python3.pkgs.twisted` looks suspicious.

```
python3.10-twisted> twisted.web.test.test_tap.ServiceTests.test_HTTPSFailureOnMissingSSL
python3.10-twisted> ===============================================================================
python3.10-twisted> [ERROR]
python3.10-twisted> Traceback (most recent call last):
python3.10-twisted>   File "/nix/store/kr37c537cx60b2j7km3rw4sx93p8wbwr-python3.10-twisted-22.8.0/lib/python3.10/site-packages/twisted/conch/test/test_checkers.py", line 104, in test_refuteCryptedPassword
python3.10-twisted>     crypted = crypt.crypt(password, password)
python3.10-twisted>   File "/nix/store/9cd6n41xfv06pv9n5yb558mc05h7lj5z-python3-3.10.7/lib/python3.10/crypt.py", line 82, in crypt
python3.10-twisted>     return _crypt.crypt(word, salt)
python3.10-twisted> builtins.OSError: [Errno 22] Invalid argument
python3.10-twisted> 
python3.10-twisted> twisted.conch.test.test_checkers.HelperTests.test_refuteCryptedPassword
python3.10-twisted> -------------------------------------------------------------------------------
python3.10-twisted> Ran 11905 tests in 362.704s
python3.10-twisted> 
python3.10-twisted> FAILED (skips=1694, errors=1, successes=10210)
