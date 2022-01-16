From: "swdunlop" <swdunlop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nats-server: 2.6.3 -> 2.7.0
Date: Sun, 16 Jan 2022 03:56:11 +0000
Message-ID: <155150.c1013805721@nixpkgs.nixlore.dev>
In-Reply-To: <155150@nixpkgs.nixlore.dev>
References: <155150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155150#issuecomment-1013805721
X-GitHub-Login: swdunlop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nats-server` is a check input of `python310Packages.asyncio-nats-client`, which appears to be failing its tests with many variations of the following:
```
=== RUN ProtocolParserTest.test_parse_pong
__________________ ProtocolParserTest.test_parse_split_msg_op __________________

test_case = <tests.parser_test.ProtocolParserTest testMethod=test_parse_split_msg_op>
args = (), kw = {}

    @wraps(test_case_fun)
    def wrapper(test_case, *args, **kw):
        return test_case.loop.run_until_complete(
>           asyncio.wait_for(
                test_case_fun(test_case, *args, **kw),
                timeout,
                loop=test_case.loop
            )
        )
E       TypeError: wait_for() got an unexpected keyword argument 'loop'

tests/utils.py:449: TypeError
```
This failure occurs with this PR, but it also fails with the master branch, as of 73757db5fbf4e970e6b75256424d3060a0f71ba7.  This suggests the issue is not with nats-server 2.7.0 or this PR, but with Python 3.10 and Asyncio.  The same package failed to build [here](https://github.com/NixOS/nixpkgs/pull/154059#pullrequestreview-848454579), suggesting all is not right with Python 3.10.
