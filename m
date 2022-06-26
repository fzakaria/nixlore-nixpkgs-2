From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `python3Packages.klein` is broken (test failure) due to incompatibility with werkzeug `2.1.2`
Date: Sun, 26 Jun 2022 17:07:44 +0000
Message-ID: <179216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179216
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Packages.klein` (version `21.8.0`) is broken (test failure) with werkzeug version `2.1.2`, but works with werkzeug `2.1.0`.

#### Affected branches (as of 2022-06-26)
- nixos-22.05
- nixpkgs-unstable

#### Build log
```
python3.9-klein> ===============================================================================
python3.9-klein> [ERROR]
python3.9-klein> Traceback (most recent call last):
python3.9-klein>   File "/nix/store/wn395hf4q94521yvi3v4mqa6lhpkj8ny-python3.9-klein-21.8.0/lib/python3.9/site-packages/klein/test/test_resource.py", line 642, in test_addSlash
python3.9-klein>     request.setHeader.assert_has_calls(
python3.9-klein>   File "/nix/store/7l0dc127v4c2m3yar0bmqy9q6sfmypin-python3-3.9.13/lib/python3.9/unittest/mock.py", line 944, in assert_has_calls
python3.9-klein>     raise AssertionError(
python3.9-klein> builtins.AssertionError: Calls not found.
python3.9-klein> Expected: [call(b'Content-Type', b'text/html; charset=utf-8'),
python3.9-klein>  call(b'Content-Length', b'258'),
python3.9-klein>  call(b'Location', b'http://localhost:8080/foo/')]
python3.9-klein> Actual: [call(b'Content-Type', b'text/html; charset=utf-8'),
python3.9-klein>  call(b'Content-Length', b'239'),
python3.9-klein>  call(b'Location', b'http://localhost:8080/foo/')]
python3.9-klein> klein.test.test_resource.KleinResourceTests.test_addSlash
python3.9-klein> -------------------------------------------------------------------------------
python3.9-klein> Ran 242 tests in 50.854s
python3.9-klein> FAILED (errors=1, successes=241)
```

cc @exarkun (maintainer)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179216
