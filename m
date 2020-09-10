From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moinmoin: Fix usage of different root
Date: Thu, 10 Sep 2020 19:18:19 +0000
Message-ID: <94259.c690652967@nixpkgs.nixlore.dev>
In-Reply-To: <94259@nixpkgs.nixlore.dev>
References: <94259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94259#issuecomment-690652967
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe this is unrelated. but the moinmoin test fails for me with this:
```
machine # [   33.118880] gunicorn[917]: ImportError: No module named zope.interface
machine # [   33.122139] gunicorn[917]: [2020-09-10 19:14:08 +0000] [917] [INFO] Worker exiting (pid: 917)
machine # [   33.125676] gunicorn[920]: [2020-09-10 19:14:08 +0000] [920] [INFO] Booting worker with pid: 920
machine # [   33.132851] gunicorn[920]: [2020-09-10 19:14:08 +0000] [920] [ERROR] Exception in worker process
machine # [   33.134865] gunicorn[920]: Traceback (most recent call last):
machine # [   33.138355] gunicorn[920]:   File "/nix/store/9s229sz7yfkf2lc7xgzsc9p0k7vhycnk-python2.7-gunicorn-19.10.0/lib/python2.7/site-packages/gunicorn/arbiter.py", line 586, in spawn_worker
machine # [   33.144295] gunicorn[920]:     worker.init_process()
machine # [   33.146342] gunicorn[920]:   File "/nix/store/9s229sz7yfkf2lc7xgzsc9p0k7vhycnk-python2.7-gunicorn-19.10.0/lib/python2.7/site-packages/gunicorn/workers/ggevent.py", line 196, in init_process
machine # [   33.153342] gunicorn[920]:     self.patch()
machine # [   33.154587] gunicorn[920]:   File "/nix/store/9s229sz7yfkf2lc7xgzsc9p0k7vhycnk-python2.7-gunicorn-19.10.0/lib/python2.7/site-packages/gunicorn/workers/ggevent.py", line 65, in patch
machine # [   33.160320] gunicorn[920]:     monkey.patch_all(subprocess=True)
machine # [   33.163336] gunicorn[920]:   File "/nix/store/m2glggrq45ba5485hzvvzgszxi19nizw-python-2.7.18-env/lib/python2.7/site-packages/gevent/monkey.py", line 1160, in patch_all
machine # [   33.169330] gunicorn[920]:     from gevent import events
machine # [   33.173026] gunicorn[920]:   File "/nix/store/m2glggrq45ba5485hzvvzgszxi19nizw-python-2.7.18-env/lib/python2.7/site-packages/gevent/events.py", line 67, in <module>
machine # [   33.178330] gunicorn[920]:     from zope.interface import Interface
machine # [   33.181422] gunicorn[920]: ImportError: No module named zope.interface
(0.17 seconds)
error:
Traceback (most recent call last):
  File "/nix/store/kcy6z1kbf4qd6jvv6y9c9g43sdsxy466-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 898, in run_tests
    exec(tests, globals())
  File "<string>", line 1, in <module>
  File "<string>", line 7, in <module>
AssertionError
cleaning up
killing machine (pid 9)
(0.00 seconds)
builder for '/nix/store/ksja5pr4n4b8a25j3j2d80660yas1zfz-vm-test-run-moinmoin.drv' failed with exit code 1
error: build of '/nix/store/ksja5pr4n4b8a25j3j2d80660yas1zfz-vm-test-run-moinmoin.drv' failed
```
