From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.zeroconf: 0.28.8 -> 0.29.0
Date: Sat, 03 Apr 2021 14:12:32 +0000
Message-ID: <117733.c812870780@nixpkgs.nixlore.dev>
In-Reply-To: <117733@nixpkgs.nixlore.dev>
References: <117733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117733#issuecomment-812870780
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something is flaky around here. Don't we all love timeout-based tests?
```
_______________________ test_get_characteristics[pyloop] _______________________

self = <aiohomekit.controller.ip.pairing.IpPairing object at 0x7ffff5434f10>

    async def _ensure_connected(self):
        try:
>           await asyncio.wait_for(self.connection.ensure_connection(), 10)

aiohomekit/controller/ip/pairing.py:94:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

fut = <Task cancelled name='Task-23' coro=<HomeKitConnection.ensure_connection() done, defined at /build/source/aiohomekit/controller/ip/connection.py:253>>
timeout = 10

    async def wait_for(fut, timeout, *, loop=None):
        """Wait for the single Future or coroutine to complete, with timeout.

        Coroutine will be wrapped in Task.

        Returns result of the Future or coroutine.  When a timeout occurs,
        it cancels the task and raises TimeoutError.  To avoid the task
        cancellation, wrap it in shield().

        If the wait is cancelled, the task is also cancelled.

        This function is a coroutine.
        """
        if loop is None:
            loop = events.get_running_loop()
        else:
            warnings.warn("The loop argument is deprecated since Python 3.8, "
                          "and scheduled for removal in Python 3.10.",
                          DeprecationWarning, stacklevel=2)

        if timeout is None:
            return await fut

        if timeout <= 0:
            fut = ensure_future(fut, loop=loop)

            if fut.done():
                return fut.result()

            await _cancel_and_wait(fut, loop=loop)
            try:
                fut.result()
            except exceptions.CancelledError as exc:
                raise exceptions.TimeoutError() from exc
            else:
                raise exceptions.TimeoutError()

        waiter = loop.create_future()
        timeout_handle = loop.call_later(timeout, _release_waiter, waiter)
        cb = functools.partial(_release_waiter, waiter)

        fut = ensure_future(fut, loop=loop)
        fut.add_done_callback(cb)

        try:
            # wait until the future completes or the timeout
            try:
                await waiter
            except exceptions.CancelledError:
                if fut.done():
                    return fut.result()
                else:
                    fut.remove_done_callback(cb)
                    # We must ensure that the task is not running
                    # after wait_for() returns.
                    # See https://bugs.python.org/issue32751
                    await _cancel_and_wait(fut, loop=loop)
                    raise

            if fut.done():
                return fut.result()
            else:
                fut.remove_done_callback(cb)
                # We must ensure that the task is not running
                # after wait_for() returns.
                # See https://bugs.python.org/issue32751
                await _cancel_and_wait(fut, loop=loop)
>               raise exceptions.TimeoutError()
E               asyncio.exceptions.TimeoutError

/nix/store/5kznrncnp9v828a7i723j72bh9wkbkg7-python3-3.8.8/lib/python3.8/asyncio/tasks.py:501: TimeoutError

During handling of the above exception, another exception occurred:

pairing = <aiohomekit.controller.ip.pairing.IpPairing object at 0x7ffff5434f10>

    async def test_get_characteristics(pairing):
>       characteristics = await pairing.get_characteristics([(1, 9)])

tests/test_ip_pairing.py:19:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
aiohomekit/controller/ip/pairing.py:217: in get_characteristics
    await self._ensure_connected()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <aiohomekit.controller.ip.pairing.IpPairing object at 0x7ffff5434f10>

    async def _ensure_connected(self):
        try:
            await asyncio.wait_for(self.connection.ensure_connection(), 10)
        except asyncio.TimeoutError:
>           raise AccessoryDisconnectedError(
                "Timeout while waiting for connection to device"
            )
E           aiohomekit.exceptions.AccessoryDisconnectedError: Timeout while waiting for connection to device

aiohomekit/controller/ip/pairing.py:96: AccessoryDisconnectedError
```
Result of `nixpkgs-review pr 117733` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- dpt-rp1-py
- home-assistant
- python38Packages.aiohomekit

  38 packages built:

- calibre
- catt
- cinnamon.warpinator
- cura
- curaLulzbot
- expliot
- gnomecast
- home-assistant-cli
- mkchromecast
- octoprint
- python38Packages.HAP-python
- python38Packages.PyChromecast
- python38Packages.aioesphomeapi
- python38Packages.devolo-home-control-api
- python38Packages.libpurecool
- python38Packages.libsoundtouch
- python38Packages.netdisco
- python38Packages.openwebifpy
- python38Packages.pyatv
- python38Packages.pynetdicom
- python38Packages.python-miio
- python38Packages.pyvizio
- python38Packages.webthing
- python38Packages.zeroconf
- python39Packages.HAP-python
- python39Packages.PyChromecast
- python39Packages.aioesphomeapi
- python39Packages.devolo-home-control-api
- python39Packages.libpurecool
- python39Packages.libsoundtouch
- python39Packages.netdisco
- python39Packages.openwebifpy
- python39Packages.pyatv
- python39Packages.pynetdicom
- python39Packages.python-miio
- python39Packages.pyvizio
- python39Packages.webthing
- python39Packages.zeroconf
