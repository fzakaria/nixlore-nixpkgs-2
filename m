From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: test systemd-networkd-ipv6-prefix-delegation broken
Date: Mon, 24 Aug 2020 17:48:28 +0000
Message-ID: <96188.c679273040@nixpkgs.nixlore.dev>
In-Reply-To: <96188@nixpkgs.nixlore.dev>
References: <96188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96188#issuecomment-679273040
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so from the test log the issue is (just to post it here as well):
```
router: waiting for success: ping -6 -c1 2001:DB8::
router # ping: connect: Network is unreachable
[...]
```

And in `nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix`:
```
    # wait until the uplink interface has a good status
    router.wait_for_unit("network-online.target")
    router.wait_until_succeeds("ping -6 -c1 2001:DB8::")

    # shortly after that the client should have received it's global IPv6
    # address and thus be able to ping the ISP
    client.wait_until_succeeds("ping -6 -c1 2001:DB8::")
```

Since we usually shouldn't disable forwarding on the router (even only for eth1 (ISP interface)) it would seem like the best solution to assign a different static IPv6 address to `eth1` of `isp` as the test comments suggest that `2001:DB8::` is meant to ping the ISP.
