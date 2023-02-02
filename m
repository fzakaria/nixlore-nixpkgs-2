From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: support abode component
Date: Thu, 02 Feb 2023 16:13:09 +0000
Message-ID: <214108.c1413997826@nixpkgs.nixlore.dev>
In-Reply-To: <214108@nixpkgs.nixlore.dev>
References: <214108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214108#issuecomment-1413997826
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to successfully install jaraco-abode with the previously missing file events.csv. But now the component tests still fail with
```
______________________ ERROR at teardown of test_step_mfa ______________________
[gw3] linux -- Python 3.10.9 /nix/store/sp5x6s8n36gjlwck74xhj1i61p66vcpa-python3-3.10.9/bin/python3.10

event_loop = <_UnixSelectorEventLoop running=False closed=True debug=False>

    @pytest.fixture(autouse=True)
    def verify_cleanup(event_loop: asyncio.AbstractEventLoop):
        """Verify that the test has cleaned up resources correctly."""
        threads_before = frozenset(threading.enumerate())
        tasks_before = asyncio.all_tasks(event_loop)
        yield

        event_loop.run_until_complete(event_loop.shutdown_default_executor())

        if len(INSTANCES) >= 2:
            count = len(INSTANCES)
            for inst in INSTANCES:
                inst.stop()
            pytest.exit(f"Detected non stopped instances ({count}), aborting test run")

        # Warn and clean-up lingering tasks and timers
        # before moving on to the next test.
        tasks = asyncio.all_tasks(event_loop) - tasks_before
        for task in tasks:
            _LOGGER.warning("Linger task after test %r", task)
            task.cancel()
        if tasks:
            event_loop.run_until_complete(asyncio.wait(tasks))

        for handle in event_loop._scheduled:
            if not handle.cancelled():
                _LOGGER.warning("Lingering timer after test %r", handle)
                handle.cancel()

        # Verify no threads where left behind.
        threads = frozenset(threading.enumerate()) - threads_before
        for thread in threads:
>           assert isinstance(thread, threading._DummyThread) or thread.name.startswith(
                "waitpid-"
            )
E           AssertionError: assert (False or False)
E            +  where False = isinstance(<Thread(SyncWorker_5, started 140736272000576)>, <class 'threading._DummyThread'>)
E            +    where <class 'threading._DummyThread'> = threading._DummyThread
E            +  and   False = <built-in method startswith of str object at 0x7fffc4d40bf0>('waitpid-')
E            +    where <built-in method startswith of str object at 0x7fffc4d40bf0> = 'SyncWorker_5'.startswith
E            +      where 'SyncWorker_5' = <Thread(SyncWorker_5, started 140736272000576)>.name

event_loop = <_UnixSelectorEventLoop running=False closed=True debug=False>
handle     = <TimerHandle cancelled when=359094.634692218>
tasks      = set()
tasks_before = set()
thread     = <Thread(SyncWorker_5, started 140736272000576)>
threads    = frozenset({<Thread(SyncWorker_5, started 140736272000576)>, <Thread(SocketIOThread, started 140736255215168)>})
threads_before = frozenset({<_MainThread(MainThread, started 140737352562496)>})

tests/conftest.py:256: AssertionError
```
@ofborg build home-assistant.tests.components.abode
