From: "sudosubin" <sudosubin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyopenssl fails to build on aarch64-darwin
Date: Tue, 05 Jul 2022 08:09:18 +0000
Message-ID: <175875.c1174750945@nixpkgs.nixlore.dev>
In-Reply-To: <175875@nixpkgs.nixlore.dev>
References: <175875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175875#issuecomment-1174750945
X-GitHub-Login: sudosubin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, wasn't able to rebuild my system even with `nixpkgs.config.allowBroken = true;`. My nixpkgs is still pinned on 2 month old nixpkgs / nixos-unstable.
> 
> Why the heck I even need twisted, no clue:
> 
> ```
> python3.10-twisted> Ran 11095 tests in 591.935s
> python3.10-twisted> FAILED (skips=2019, failures=10, errors=100, successes=9009)
> error: builder for '/nix/store/zwwkj80ynamf3k2g5zg7fawqzpyhwv07-python3.10-twisted-22.4.0.drv' failed with exit code 1;
>        last 10 log lines:
>        >   File "/nix/store/wwy5jhcykcdv13a9b9rs0zbsf20np1fg-python3.10-pyopenssl-22.0.0/lib/python3.10/site-packages/OpenSSL/SSL.py", line 359, in __init__
>        >     self.callback = _ffi.callback(
>        > builtins.MemoryError: Cannot allocate write+execute memory for ffi.callback(). You might be running on a system that prevents this. For more information, see https://cffi.readthedocs.io/en/latest/using.html#callbacks
>        >
>        > twisted.words.test.test_jabberxmlstream.TLSInitiatingInitializerTests.test_certificateVerify
>        > twisted.words.test.test_jabberxmlstream.TLSInitiatingInitializerTests.test_wantedSupported
>        > -------------------------------------------------------------------------------
>        > Ran 11095 tests in 591.935s
>        >
>        > FAILED (skips=2019, failures=10, errors=100, successes=9009)
>        For full logs, run 'nix log /nix/store/zwwkj80ynamf3k2g5zg7fawqzpyhwv07-python3.10-twisted-22.4.0.drv'.
> ```

That is the reason why `pyopenssl` was marked as broken in `aarch64-darwin`. It should be fixed with upstream work.
Also check this PR: https://github.com/NixOS/nixpkgs/pull/172117
