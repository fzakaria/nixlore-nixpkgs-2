From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.nats-py: 2.1.4 -> 2.1.7
Date: Sun, 21 Aug 2022 12:22:27 +0000
Message-ID: <187722.c1221535294@nixpkgs.nixlore.dev>
In-Reply-To: <187722@nixpkgs.nixlore.dev>
References: <187722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187722#issuecomment-1221535294
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests fail for me, macos 10.15:
```
__________________ ClientTest.test_subscribe_iterate_next_msg __________________

self = <tests.test_client.ClientTest testMethod=test_subscribe_iterate_next_msg>

    @async_test
    async def test_subscribe_iterate_next_msg(self):
        nc = NATS()
        msgs = []

        ...

        # FIXME: This message would be lost because cannot
        # reuse the future from the iterator that timed out.
        await nc.publish(f"tests.2", b'bar')
    
        await nc.publish(f"tests.3", b'bar')
        await nc.flush()
        msg = await next_msg()
>       self.assertEqual("tests.3", msg.subject)
E       AssertionError: 'tests.3' != 'tests.2'
E       - tests.3
E       ?       ^
E       + tests.2
E       ?       ^
```
Also a timeout on `ClusterDiscoveryReconnectTest.test_buf_size_force_flush_timeout`
