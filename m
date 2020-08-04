From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sunpy: fix build
Date: Tue, 04 Aug 2020 11:31:18 +0000
Message-ID: <94113.c668541957@nixpkgs.nixlore.dev>
In-Reply-To: <94113@nixpkgs.nixlore.dev>
References: <94113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94113#issuecomment-668541957
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 94113` [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:
- python27Packages.towncrier

- python37Packages.sunpy

  3 packages built:
- python37Packages.towncrier

- python38Packages.sunpy

- python38Packages.towncrier

<pre>
error: build of '/nix/store/zbdwgjx7251z41l9nlpz32br2y7ichld-python3.7-asynctest-0.13.0.drv' on 'ssh://hexa@phoibe.cysec.de' failed: builder for '/nix/store/zbdwgjx7251z41l9nlpz32br2y7ichld-python3.7-asynctest-0.13.0.drv' failed with exit code 1
builder for '/nix/store/zbdwgjx7251z41l9nlpz32br2y7ichld-python3.7-asynctest-0.13.0.drv' failed with exit code 1; last 10 log lines:
      return await coroutine(*args, **kwargs)
    File "/build/asynctest-0.13.0/asynctest/mock.py", line 985, in patched_factory
      patching.__exit__(*exc_info)
    File "/nix/store/wpw6qdjbrv7s72kk81n1lwf3vj6fldk2-python3-3.7.8/lib/python3.7/unittest/mock.py", line 1437, in __exit__
      return exit_stack.__exit__(*exc_info)
    File "/nix/store/wpw6qdjbrv7s72kk81n1lwf3vj6fldk2-python3-3.7.8/lib/python3.7/contextlib.py", line 482, in __exit__
      received_exc = exc_details[0] is not None
  IndexError: tuple index out of range

  ======================================================================
cannot build derivation '/nix/store/gsi09jx8clv9sghab7m94s2shdpv8f5h-python3.7-aioresponses-0.6.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bp3ffc9jgaqsjyjvrarav89112qzx2gd-python3.7-zeep-3.4.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bxvli87kk2sckdhg7xqcg0dmjzx5vs2g-python2.7-towncrier-19.2.0.drv' on 'ssh://hexa@phoibe.cysec.de' failed: builder for '/nix/store/bxvli87kk2sckdhg7xqcg0dmjzx5vs2g-python2.7-towncrier-19.2.0.drv' failed with exit code 2
builder for '/nix/store/bxvli87kk2sckdhg7xqcg0dmjzx5vs2g-python2.7-towncrier-19.2.0.drv' failed with exit code 1; last 10 log lines:
  /nix/store/11m6l05aqmh81mdxlyjwbq0r4xk1g8xa-python2.7-Twisted-20.3.0/lib/python2.7/site-packages/twisted/trial/unittest.py:12: in <module>
      from twisted.trial._synctest import (
  /nix/store/11m6l05aqmh81mdxlyjwbq0r4xk1g8xa-python2.7-Twisted-20.3.0/lib/python2.7/site-packages/twisted/trial/_synctest.py:17: in <module>
      from twisted.python import failure, log, monkey
  /nix/store/11m6l05aqmh81mdxlyjwbq0r4xk1g8xa-python2.7-Twisted-20.3.0/lib/python2.7/site-packages/twisted/python/log.py:17: in <module>
      from zope.interface import Interface
  E   ImportError: No module named zope.interface
  !!!!!!!!!!!!!!!!!!! Interrupted: 6 errors during collection !!!!!!!!!!!!!!!!!!!!
  =========================== 6 error in 0.59 seconds ============================
  builder for '/nix/store/bxvli87kk2sckdhg7xqcg0dmjzx5vs2g-python2.7-towncrier-19.2.0.drv' failed with exit code 2
</pre>

I propose to disable asynctest tests on python 3.7 in #94655.
