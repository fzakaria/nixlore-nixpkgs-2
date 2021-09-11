From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] python39Packages.python-openstackclient: init at 5.6.0
Date: Sat, 11 Sep 2021 14:10:48 +0000
Message-ID: <137368.c917414096@nixpkgs.nixlore.dev>
In-Reply-To: <137368@nixpkgs.nixlore.dev>
References: <137368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137368#issuecomment-917414096
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Numerous test failures for eventlet on macos 10.15, starting with:
```
running install tests
.............S..EFFTraceback (most recent call last):
  File "/private/tmp/nix-build-python3.8-eventlet-0.32.0.drv-0/eventlet-0.32.0/eventlet/hubs/kqueue.py", line 105, in wait
    readers.get(fileno, hub.noop).cb(fileno)
  File "/private/tmp/nix-build-python3.8-eventlet-0.32.0.drv-0/eventlet-0.32.0/eventlet/greenthread.py", line 221, in main
    result = function(*args, **kwargs)
  File "/private/tmp/nix-build-python3.8-eventlet-0.32.0.drv-0/eventlet-0.32.0/eventlet/convenience.py", line 135, in serve
    conn, addr = sock.accept()
  File "/private/tmp/nix-build-python3.8-eventlet-0.32.0.drv-0/eventlet-0.32.0/eventlet/greenio/base.py", line 230, in accept
    self._trampoline(fd, read=True, timeout=self.gettimeout(), timeout_exc=_timeout_exc)
  File "/private/tmp/nix-build-python3.8-eventlet-0.32.0.drv-0/eventlet-0.32.0/eventlet/greenio/base.py", line 208, in _trampoline
    return trampoline(fd, read=read, write=write, timeout=timeout,
  File "/private/tmp/nix-build-python3.8-eventlet-0.32.0.drv-0/eventlet-0.32.0/eventlet/hubs/__init__.py", line 159, in trampoline
    return hub.switch()
  File "/private/tmp/nix-build-python3.8-eventlet-0.32.0.drv-0/eventlet-0.32.0/eventlet/hubs/hub.py", line 313, in switch
    return self.greenlet.switch()
  File "/private/tmp/nix-build-python3.8-eventlet-0.32.0.drv-0/eventlet-0.32.0/eventlet/convenience.py", line 91, in _stop_checker
    t.wait()
  File "/private/tmp/nix-build-python3.8-eventlet-0.32.0.drv-0/eventlet-0.32.0/eventlet/greenthread.py", line 181, in wait
    return self._exit_event.wait()
  File "/private/tmp/nix-build-python3.8-eventlet-0.32.0.drv-0/eventlet-0.32.0/eventlet/event.py", line 132, in wait
    current.throw(*self._exc)
  File "/private/tmp/nix-build-python3.8-eventlet-0.32.0.drv-0/eventlet-0.32.0/eventlet/greenthread.py", line 221, in main
    result = function(*args, **kwargs)
  File "/private/tmp/nix-build-python3.8-eventlet-0.32.0.drv-0/eventlet-0.32.0/tests/convenience_test.py", line 41, in crasher
    0 // 0
ZeroDivisionError: integer division or modulo by zero
```
Including many similar to:
```
FAIL: test_exiting_server (tests.convenience_test.TestServe)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-python3.8-eventlet-0.32.0.drv-0/eventlet-0.32.0/tests/convenience_test.py", line 22, in tearDown
    super(TestServe, self).tearDown()
  File "/private/tmp/nix-build-python3.8-eventlet-0.32.0.drv-0/eventlet-0.32.0/tests/__init__.py", line 208, in tearDown
    verify_hub_empty()
  File "/private/tmp/nix-build-python3.8-eventlet-0.32.0.drv-0/eventlet-0.32.0/tests/__init__.py", line 260, in verify_hub_empty
    assert num_readers == 0 and num_writers == 0, \
AssertionError: Readers: Listener FdListener('read', 7, <built-in method switch of GreenThread object at 0x110274d50>, <built-in method throw of GreenThread object at 0x110274d50>) for greenlet <GreenThread object at 0x110274d50 (otid=0x10f12dcc0) suspended active started> with run callback None (1) Writers:  (0)
```
