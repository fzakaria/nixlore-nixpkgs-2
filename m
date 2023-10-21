From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.aiohttp: 3.8.5 -> 3.8.6
Date: Sat, 21 Oct 2023 23:22:27 +0000
Message-ID: <259904.c1773944238@nixpkgs.nixlore.dev>
In-Reply-To: <259904@nixpkgs.nixlore.dev>
References: <259904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259904#issuecomment-1773944238
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Home Assistant's tests fail with
```
__________________ test_multiple_runs_repeat_choose[action0] ___________________
[gw6] linux -- Python 3.11.4 /nix/store/3k7is7nc2xbav8a48vx7arad522d8czx-python3-3.11.4/bin/python3.11

hass = <HomeAssistant RUNNING>
caplog = <_pytest.logging.LogCaptureFixture object at 0x7fffa475f490>
action = {'repeat': {'count': 1, 'sequence': {'event': 'abc'}}}

    @pytest.mark.parametrize(
        "action",
        [
            {"repeat": {"count": 1, "sequence": {"event": "abc"}}},
            {"choose": {"conditions": [], "sequence": {"event": "abc"}}},
            {"choose": [], "default": {"event": "abc"}},
        ],
    )
    async def test_multiple_runs_repeat_choose(
        hass: HomeAssistant, caplog: pytest.LogCaptureFixture, action
    ) -> None:
        """Test parallel runs with repeat & choose actions & max_runs > default."""
        max_runs = script.DEFAULT_MAX + 1
        script_obj = script.Script(
            hass,
            cv.SCRIPT_SCHEMA(action),
            "Test Name",
            "test_domain",
            script_mode="parallel",
            max_runs=max_runs,
        )

        events = async_capture_events(hass, "abc")
        for _ in range(max_runs):
            hass.async_create_task(script_obj.async_run(context=Context()))
        await hass.async_block_till_done()

>       assert "WARNING" not in caplog.text
E       AssertionError: assert 'WARNING' not in '2023-10-21 ...nt abc[L]>\n'
E         'WARNING' is contained here:
E           15:41.723 WARNING  MainThread asyncio:base_events.py:1917 Executing <Task pending name='Task-3956' coro=<Script.async_run() running at /build/homeassistant-2023.10.4/homeassistant/helpers/script.py:1578> wait_for=<Future pending cb=[shield.<locals>._outer_done_callback() at /nix/store/3k7is7nc2xbav8a48vx7arad522d8czx-python3-3.11.4/lib/python3.11/asyncio/tasks.py:898, Task.task_wakeup()] created at /nix/store/3k7is7nc2xbav8a48vx7arad522d8czx-python3-3.11.4/lib/python3.11/asyncio/base_events.py:427> cb=[set.remove(), _wait.<locals>._on_completion() at /nix/sto...
E
E         ...Full output truncated (35 lines hidden), use '-vv' to show

_          = 10
action     = {'repeat': {'count': 1, 'sequence': {'event': 'abc'}}}
caplog     = <_pytest.logging.LogCaptureFixture object at 0x7fffa475f490>
events     = [<Event abc[L]>, <Event abc[L]>, <Event abc[L]>, <Event abc[L]>, <Event abc[L]>, <Event abc[L]>, ...]
hass       = <HomeAssistant RUNNING>
max_runs   = 11
script_obj = <homeassistant.helpers.script.Script object at 0x7fffa3f46c10>
```
