From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.transitions: 0.8.11 -> 0.9.0
Date: Sat, 03 Sep 2022 18:52:50 +0000
Message-ID: <189575.c1236181593@nixpkgs.nixlore.dev>
In-Reply-To: <189575@nixpkgs.nixlore.dev>
References: <189575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189575#issuecomment-1236181593
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And its tests fail on macos 10.15:
```
___________________ TestAsyncGraphMachine.test_async_timeout ___________________

self = <tests.test_async.TestAsyncGraphMachine testMethod=test_async_timeout>

    def test_async_timeout(self):
        from transitions.extensions.states import add_state_features
        from transitions.extensions.asyncio import AsyncTimeout
    
        timeout_called = MagicMock()
    
        @add_state_features(AsyncTimeout)
        class TimeoutMachine(self.machine_cls):  # type: ignore
            pass
    
        states = ['A',
                  {'name': 'B', 'timeout': 0.2, 'on_timeout': ['to_C', timeout_called]},
                  {'name': 'C', 'timeout': 0, 'on_timeout': 'to_D'}, 'D']
        m = TimeoutMachine(states=states, initial='A')
        with self.assertRaises(AttributeError):
            m.add_state('Fail', timeout=1)
    
        async def run():
            await m.to_B()
            await asyncio.sleep(0.1)
            self.assertTrue(m.is_B())  # timeout shouldn't be triggered
            await m.to_A()  # cancel timeout
            self.assertTrue(m.is_A())
            await m.to_B()
            await asyncio.sleep(0.3)
            self.assertTrue(m.is_C())  # now timeout should have been processed
            self.assertTrue(timeout_called.called)
            m.get_state('C').timeout = 0.05
            await m.to_B()
            await asyncio.sleep(0.3)
            self.assertTrue(m.is_D())
            self.assertEqual(2, timeout_called.call_count)
    
>       asyncio.run(run())

tests/test_async.py:370: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/mzqyncrwr5cs3xij1prmpw2f0bz8zmc4-python3-3.9.13/lib/python3.9/asyncio/runners.py:44: in run
    return loop.run_until_complete(main)
/nix/store/mzqyncrwr5cs3xij1prmpw2f0bz8zmc4-python3-3.9.13/lib/python3.9/asyncio/base_events.py:647: in run_until_complete
    return future.result()
tests/test_async.py:362: in run
    self.assertTrue(m.is_C())  # now timeout should have been processed
E   AssertionError: False is not true
```
