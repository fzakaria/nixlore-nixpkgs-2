From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.certbot: 2.3.0 -> 2.4.0
Date: Thu, 23 Mar 2023 23:01:30 +0000
Message-ID: <222226.c1482021460@nixpkgs.nixlore.dev>
In-Reply-To: <222226@nixpkgs.nixlore.dev>
References: <222226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222226#issuecomment-1482021460
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a failing test in `snitun`
```
error: builder for '/nix/store/d0hfi3k3j9jlbdn4fv5xn1ri3gvn4anr-python3.11-snitun-0.33.0.drv' failed with exit code 1;
       last 10 log lines:
       > ---------------------------- Captured log teardown -----------------------------
       > DEBUG    asyncio:selector_events.py:54 Using selector: EpollSelector
       > =========================== short test summary info ============================
       > FAILED tests/server/test_run.py::test_snitun_runner_updown - TypeError: Passing coroutines is forbidden, use tasks explicitly.
       > ======================== 1 failed, 103 passed in 27.80s ========================
       > sys:1: RuntimeWarning: coroutine 'SNIProxy.start' was never awaited
       > RuntimeWarning: Enable tracemalloc to get the object allocation traceback
       > sys:1: RuntimeWarning: coroutine 'PeerListener.start' was never awaited
       > RuntimeWarning: Enable tracemalloc to get the object allocation traceback
       > /nix/store/pw17yc3mwmsci4jygwalj8ppg0drz31v-stdenv-linux/setup: line 1593: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/d0hfi3k3j9jlbdn4fv5xn1ri3gvn4anr-python3.11-snitun-0.33.0.drv'
```

I am currently running the review script.
