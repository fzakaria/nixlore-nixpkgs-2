From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.httplib2: disable failing test
Date: Fri, 11 Mar 2022 21:57:36 +0000
Message-ID: <163703.c1065571046@nixpkgs.nixlore.dev>
In-Reply-To: <163703@nixpkgs.nixlore.dev>
References: <163703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163703#issuecomment-1065571046
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure I addressed `python3Packages.httplib2`'s build failure due to failing tests on `darwin` in #162257, and it wasn't the `test_get_301_no_redirect` that was the issue but, `test_connection_close`.

```
XFAIL tests/test_http.py::test_get_301_no_redirect
  FIXME: 301 cache works only with follow_redirects, should work regardless
XPASS tests/test_other.py::test_timeout_global FIXME: for unknown reason global timeout test fails in Python3 with response 200
FAILED tests/test_other.py::test_connection_close - ConnectionResetError: [Er...
= 1 failed, 478 passed, 8 skipped, 2 deselected, 1 xfailed, 1 xpassed in 9.32s =
```
