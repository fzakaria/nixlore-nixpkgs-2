From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.debugpy: 1.1.0 -> 1.2.0
Date: Wed, 18 Nov 2020 03:23:53 +0000
Message-ID: <104117.c729353537@nixpkgs.nixlore.dev>
In-Reply-To: <104117@nixpkgs.nixlore.dev>
References: <104117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104117#issuecomment-729353537
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests are failing on python 3.7 and 3.8.
```
builder for '/nix/store/8jj9yychxvb64s5ks9cnklpm46kvwx6p-python3.8-debugpy-1.2.0.drv' failed with exit code 1; last 10 log lines:
  INTERNALERROR>     self.loop_once()
  INTERNALERROR>   File "/nix/store/ykcfjixirydid3gx9xfxrpjks6rnwx9n-python3.8-pytest-xdist-1.34.0/lib/python3.8/site-packages/xdist/dsession.py", line 135, in loop_once
  INTERNALERROR>     call(**kwargs)
  INTERNALERROR>   File "/nix/store/ykcfjixirydid3gx9xfxrpjks6rnwx9n-python3.8-pytest-xdist-1.34.0/lib/python3.8/site-packages/xdist/dsession.py", line 177, in worker_workerfinished
  INTERNALERROR>     assert not crashitem, (crashitem, node)
  INTERNALERROR> AssertionError: ('tests/debugpy/test_run.py::test_frame_eval[no-code-launch(externalTerminal)]', <WorkerController gw64>)
  INTERNALERROR> assert not 'tests/debugpy/test_run.py::test_frame_eval[no-code-launch(externalTerminal)]'
  
  ======== 1 failed, 915 passed, 8 skipped, 1 error in 127.60s (0:02:07) =========
  builder for '/nix/store/8jj9yychxvb64s5ks9cnklpm46kvwx6p-python3.8-debugpy-1.2.0.drv' failed with exit code 3
```
```
builder for '/nix/store/dvz94w6s9rar7rynaywcign4dswv6fdm-python3.7-debugpy-1.2.0.drv' failed with exit code 1; last 10 log lines:
  INTERNALERROR>     self.loop_once()
  INTERNALERROR>   File "/nix/store/lj27xm1l35kxiyyn08yfms61izkrdbbj-python3.7-pytest-xdist-1.34.0/lib/python3.7/site-packages/xdist/dsession.py", line 135, in loop_once
  INTERNALERROR>     call(**kwargs)
  INTERNALERROR>   File "/nix/store/lj27xm1l35kxiyyn08yfms61izkrdbbj-python3.7-pytest-xdist-1.34.0/lib/python3.7/site-packages/xdist/dsession.py", line 177, in worker_workerfinished
  INTERNALERROR>     assert not crashitem, (crashitem, node)
  INTERNALERROR> AssertionError: ('tests/debugpy/test_stop_on_entry.py::test_stop_on_entry[module-launch(externalTerminal)-]', <WorkerController gw64>)
  INTERNALERROR> assert not 'tests/debugpy/test_stop_on_entry.py::test_stop_on_entry[module-launch(externalTerminal)-]'
  
  ======== 1 failed, 935 passed, 8 skipped, 1 error in 132.45s (0:02:12) =========
  builder for '/nix/store/dvz94w6s9rar7rynaywcign4dswv6fdm-python3.7-debugpy-1.2.0.drv' failed with exit code 3
```
Result of `nixpkgs-review pr 104117` [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python37Packages.debugpy
- python38Packages.debugpy

  1 package built:

- python27Packages.debugpy
