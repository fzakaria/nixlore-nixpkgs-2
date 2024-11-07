From: "LennyPenny" <LennyPenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.spleeter: init at 2.2.2
Date: Thu, 07 Nov 2024 19:56:18 +0000
Message-ID: <133039.c2463094901@nixpkgs.nixlore.dev>
In-Reply-To: <133039@nixpkgs.nixlore.dev>
References: <133039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133039#issuecomment-2463094901
X-GitHub-Login: LennyPenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this on master here: https://github.com/LennyPenny/nixpkgs/tree/lenny-spleeter

I then went ahead and cherry-picked the commits to `nixpkgs-unstable` to get more cache hits and tried  building it.

     > INTERNALERROR>   File "/nix/store/vrkr01fqh2ifydwasf5yl1bd3n62k9b4-python3.11-pytest-forked-1.6.0/lib/python3.11/site-packages/pytest_forked/__init__.py", line 51, in pytest_runtest_protocol
       > INTERNALERROR>     reports = forked_run_report(item)
       > INTERNALERROR>               ^^^^^^^^^^^^^^^^^^^^^^^
       > INTERNALERROR>   File "/nix/store/vrkr01fqh2ifydwasf5yl1bd3n62k9b4-python3.11-pytest-forked-1.6.0/lib/python3.11/site-packages/pytest_forked/__init__.py", line 73, in forked_run_report
       > INTERNALERROR>     ff = py.process.ForkedFunc(runforked)
       > INTERNALERROR>          ^^^^^^^^^^
       > INTERNALERROR> AttributeError: module 'py' has no attribute 'process'
       >
       > ============================ 28 deselected in 4.08s ============================
       > /nix/store/d3dzfy4amjl826fb8j00qp1d9887h7hm-stdenv-linux/setup: line 1579: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/5zcvfl6z85n66zwnn30gif9j3rgzh6fh-python3.11-spleeter-2.2.2.drv'.

Is what I'm getting. [This](https://github.com/pytest-dev/pytest-forked/issues/88#issuecomment-2080437062) comment mentions manually installing `py` solving the issue, I have not yet figured out how to add that to the derivation. 

@risicle are you still interested in pursuing this? Otherwise, I'm happy to reach out to the python packaging matrix and get some help in fixing this.
