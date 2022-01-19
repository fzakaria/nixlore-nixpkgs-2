From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gigalixir: fix build
Date: Wed, 19 Jan 2022 01:52:30 +0000
Message-ID: <155497.r856163308@nixpkgs.nixlore.dev>
In-Reply-To: <155497@nixpkgs.nixlore.dev>
References: <155497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155497#pullrequestreview-856163308
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building the package locally but got a test failure, I've posted the log below. It appears the test for this package is attempting to make a real HTTP call.
```
============================= test session starts ==============================
platform darwin -- Python 3.9.9, pytest-6.2.5, py-1.11.0, pluggy-1.0.0
rootdir: /private/tmp/nix-build-gigalixir-1.2.4.drv-0/gigalixir-1.2.4
collected 54 items                                                             

test/test_gigalixir.py .........................F....................... [ 90%]
.....                                                                    [100%]

=================================== FAILURES ===================================
_____________________________ test_create_ssh_key ______________________________

    @httpretty.activate
    def test_create_ssh_key():
        httpretty.register_uri(httpretty.POST, 'https://api.gigalixir.com/api/ssh_keys', body='', content_type='application/json', status=201)
        runner = CliRunner()
        result = runner.invoke(gigalixir.cli, ['add_ssh_key', 'fake-ssh-key'])
        assert result.output == ''
>       assert result.exit_code == 0
E       assert 1 == 0
E        +  where 1 = <Result SystemExit(1)>.exit_code

test/test_gigalixir.py:382: AssertionError
------------------------------ Captured log call -------------------------------
WARNING  httpretty.core:core.py:638 real call to socket.connect() for ('api.rollbar.com', 443)
ERROR    gigalixir-cli:__init__.py:88 ('Connection aborted.', OSError(57, 'Socket is not connected'))
=========================== short test summary info ============================
FAILED test/test_gigalixir.py::test_create_ssh_key - assert 1 == 0
========================= 1 failed, 53 passed in 1.71s =========================
error: builder for '/nix/store/fiapfhdpd5pfhixk6mmcan2gll8kbvmv-gigalixir-1.2.4.drv' failed with exit code 1;
       last 10 log lines:
       > E       assert 1 == 0
       > E        +  where 1 = <Result SystemExit(1)>.exit_code
       >
       > test/test_gigalixir.py:382: AssertionError
       > ------------------------------ Captured log call -------------------------------
       > WARNING  httpretty.core:core.py:638 real call to socket.connect() for ('api.rollbar.com', 443)
       > ERROR    gigalixir-cli:__init__.py:88 ('Connection aborted.', OSError(57, 'Socket is not connected'))
       > =========================== short test summary info ============================
       > FAILED test/test_gigalixir.py::test_create_ssh_key - assert 1 == 0
       > ========================= 1 failed, 53 passed in 1.71s =========================
```
Unrelated, but I opened https://github.com/gigalixir/gigalixir-cli/pull/95 upstream to fix the underlying issue. Looks like that package changed naming schemes and has had newer versions released.
