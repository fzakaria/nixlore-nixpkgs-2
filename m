From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry: fix build on x86_64-darwin
Date: Sat, 09 Sep 2023 19:14:30 +0000
Message-ID: <254277.c1712581737@nixpkgs.nixlore.dev>
In-Reply-To: <254277@nixpkgs.nixlore.dev>
References: <254277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254277#issuecomment-1712581737
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason `poetry.python.pkgs.deepdiff` fails to build:
```
=================================== FAILURES ===================================
______________________ TestDiffOther.test_repeated_timer _______________________

self = <tests.test_diff_other.TestDiffOther object at 0x1133c97e0>
MockDiffLevel = <MagicMock name='DiffLevel' id='4625369840'>

    @mock.patch('deepdiff.diff.DiffLevel', side_effect=SlowDiffLevel)
    def test_repeated_timer(self, MockDiffLevel):
        t1 = [1, [2]]
        t2 = [1, [3]]

        progress_logger = mock.Mock()
        DeepDiff(t1, t2, log_frequency_in_sec=0.02, progress_logger=progress_logger)
>       assert PROGRESS_MSG.format(0, 0, 0) == progress_logger.call_args[0][0]
E       TypeError: 'NoneType' object is not subscriptable

tests/test_diff_other.py:28: TypeError
```
Help appreciated.
