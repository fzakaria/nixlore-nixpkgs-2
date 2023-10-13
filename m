From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pyuv: fix build
Date: Fri, 13 Oct 2023 05:08:11 +0000
Message-ID: <260798.c1760833055@nixpkgs.nixlore.dev>
In-Reply-To: <260798@nixpkgs.nixlore.dev>
References: <260798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260798#issuecomment-1760833055
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 260798` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python311Packages.powerline
- python311Packages.powerline.dist

  6 packages built:

- powerline (python310Packages.powerline)
- powerline.dist (python310Packages.powerline.dist)
- python310Packages.pyuv
- python310Packages.pyuv.dist
- python311Packages.pyuv
- python311Packages.pyuv.dist

Error log
```
python-hglib> FAILED (errors=1)
error: builder for '/nix/store/9f1ksnmzvyrw5zvb0bdffy95pk8zirm6-python3.11-python-hglib-2.6.1.drv' failed with exit code 1;
       last 10 log lines:
       >     try_run(context, names)
       >   File "/nix/store/1nliqvw5px2i17gqx339driryhgnl4km-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/util.py", line 453, in try_run
       >     inspect.getargspec(func)
       >     ^^^^^^^^^^^^^^^^^^
       > AttributeError: module 'inspect' has no attribute 'getargspec'
       >
       > ----------------------------------------------------------------------
       > Ran 0 tests in 0.033s
       >
       > FAILED (errors=1)
       For full logs, run 'nix log /nix/store/9f1ksnmzvyrw5zvb0bdffy95pk8zirm6-python3.11-python-hglib-2.6.1.drv'.
error: 1 dependencies of derivation '/nix/store/50h0ilac1igwavhm3y7pq1c67bpyry27-python3.11-powerline-2.8.3.drv' failed to build
```
There are no failures related to this patch.
