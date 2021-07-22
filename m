From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.holidays: 0.11.1 -> 0.11.2
Date: Thu, 22 Jul 2021 20:02:29 +0000
Message-ID: <131043.c885195684@nixpkgs.nixlore.dev>
In-Reply-To: <131043@nixpkgs.nixlore.dev>
References: <131043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131043#issuecomment-885195684
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

had an issue with home-assistant, not sure how flakey the test is:
```
        await hass.async_block_till_done()
        lock_online_with_doorsense_name = hass.states.get("lock.online_with_doorsense_name")
>       assert lock_online_with_doorsense_name.state == STATE_LOCKED
E       AssertionError: assert 'unlocked' == 'locked'
E         - locked
E         + unlocked
E         ? ++

activities = [<LockOperationActivity action=lock activity_type=ActivityType.LOCK_OPERATION activity_start_time=2021-07-22 18:38:43....rated_remote>
config_entry = <tests.common.MockConfigEntry object at 0x7ffdcc5b4940>
hass       = <homeassistant.core.HomeAssistant object at 0x7ffdc51fef40>
lock_one   = <yalexs.lock.LockDetail object at 0x7ffdc45c61c0>
lock_online_with_doorsense_name = <state lock.online_with_doorsense_name=unlocked; battery_level=92, friendly_name=online_with_doorsense Name @ 20>
pubnub     = <yalexs.pubnub_async.AugustPubNub object at 0x7ffdc45c63d0>
```
