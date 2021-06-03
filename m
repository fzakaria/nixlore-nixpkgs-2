From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohomekit: 0.2.66 -> 0.2.67
Date: Thu, 03 Jun 2021 19:00:52 +0000
Message-ID: <125529.c854104615@nixpkgs.nixlore.dev>
In-Reply-To: <125529@nixpkgs.nixlore.dev>
References: <125529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125529#issuecomment-854104615
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build for me.
```
________________________ test_receiving_events[pyloop] _________________________

pairings = (<aiohomekit.controller.ip.pairing.IpPairing object at 0x7ffff53a90a0>, <aiohomekit.controller.ip.pairing.IpPairing object at 0x7ffff51ec640>)

    async def test_receiving_events(pairings):
        """
        Test that can receive events when change happens in another session.

        We set up 2 controllers both with active secure sessions. One
        subscribes and then other does put() calls.

        This test is currently skipped because accessory server doesnt
        support events.
        """
        left, right = pairings

        event_value = None
        ev = asyncio.Event()

        def handler(data):
            print(data)
            nonlocal event_value
            event_value = data
            ev.set()

        # Set where to send events
        right.dispatcher_connect(handler)

        # Set what events to get
        await right.subscribe([(1, 9)])

        # Trigger an event by writing a change on the other connection
        await left.put_characteristics([(1, 9, True)])

        # Wait for event to be received for up to 5s
        await asyncio.wait_for(ev.wait(), 5)

>       assert event_value == {(1, 9): {"value": True}}
E       AssertionError: assert {} == {(1, 9): {'value': True}}
E         Right contains 1 more item:
E         {(1, 9): {'value': True}}
E         Use -v to get the full diff

tests/test_ip_pairing.py:185: AssertionError

=========================== short test summary info ============================
FAILED tests/test_ip_pairing.py::test_receiving_events[pyloop] - AssertionErr...
================= 1 failed, 141 passed, 4 deselected in 13.08s =================
```
