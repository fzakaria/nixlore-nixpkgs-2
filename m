From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zeroconf: 0.33.4 -> 0.34.3
Date: Mon, 09 Aug 2021 19:32:54 +0000
Message-ID: <133229.c895485260@nixpkgs.nixlore.dev>
In-Reply-To: <133229@nixpkgs.nixlore.dev>
References: <133229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133229#issuecomment-895485260
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on macos 10.15:
```
tests/test_core.py::test_open_close_twice_from_async
  /nix/store/2yl2grx71p46zyf62g46sy07c9g8bnm7-python3.8-pytest-6.2.4/lib/python3.8/site-packages/_pytest/unraisableexception.py:78: PytestUnraisableExceptionWarning: Exception ignored in: <coroutine object AsyncEngine._async_setup at 0x10598bec0>
  
  Traceback (most recent call last):
    File "/nix/store/vxgnw3468p06jb6n98wfsbiwz1q2xxhc-python3-3.8.11/lib/python3.8/asyncio/base_events.py", line 1349, in create_datagram_endpoint
      await waiter
  GeneratorExit
  
  During handling of the above exception, another exception occurred:
  
  Traceback (most recent call last):
    File "/private/tmp/nix-build-python3.8-zeroconf-0.34.3.drv-0/source/zeroconf/_core.py", line 136, in _async_setup
      await self._async_create_endpoints()
    File "/private/tmp/nix-build-python3.8-zeroconf-0.34.3.drv-0/source/zeroconf/_core.py", line 161, in _async_create_endpoints
      transport, protocol = await loop.create_datagram_endpoint(lambda: AsyncListener(self.zc), sock=s)
    File "/nix/store/vxgnw3468p06jb6n98wfsbiwz1q2xxhc-python3-3.8.11/lib/python3.8/asyncio/base_events.py", line 1351, in create_datagram_endpoint
      transport.close()
    File "/nix/store/vxgnw3468p06jb6n98wfsbiwz1q2xxhc-python3-3.8.11/lib/python3.8/asyncio/selector_events.py", line 692, in close
      self._loop.call_soon(self._call_connection_lost, None)
    File "/nix/store/vxgnw3468p06jb6n98wfsbiwz1q2xxhc-python3-3.8.11/lib/python3.8/asyncio/base_events.py", line 719, in call_soon
      self._check_closed()
    File "/nix/store/vxgnw3468p06jb6n98wfsbiwz1q2xxhc-python3-3.8.11/lib/python3.8/asyncio/base_events.py", line 508, in _check_closed
      raise RuntimeError('Event loop is closed')
  RuntimeError: Event loop is closed
```
many tests failing this way.
