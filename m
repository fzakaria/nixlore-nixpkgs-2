From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: allow system resolvconf implementation if available
Date: Tue, 23 Nov 2021 21:43:36 +0000
Message-ID: <139530.c977193994@nixpkgs.nixlore.dev>
In-Reply-To: <139530@nixpkgs.nixlore.dev>
References: <139530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139530#issuecomment-977193994
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also confirm that #147062 broke the `wg-quick` service for me.
```
Nov 23 22:33:16 thermidor wg-quick-wg0-start[5621]: Warning: `/nix/store/8l3w70hp6xb0ziiz1bh4sapkpw645klp-config-wg0/wg0.conf' is world accessible
Nov 23 22:33:16 thermidor wg-quick-wg0-start[5621]: [#] ip link add wg0 type wireguard
Nov 23 22:33:16 thermidor wg-quick-wg0-start[5621]: [#] wg setconf wg0 /dev/fd/63
Nov 23 22:33:16 thermidor wg-quick-wg0-start[5621]: [#] ip -4 address add 10.143.0.172/32 dev wg0
Nov 23 22:33:16 thermidor wg-quick-wg0-start[5621]: [#] ip -6 address add fdad:b10c:a::a8f:ac/64 dev wg0
Nov 23 22:33:16 thermidor wg-quick-wg0-start[5621]: [#] ip link set mtu 1400 up dev wg0
Nov 23 22:33:16 thermidor wg-quick-wg0-start[5683]: [#] resolvconf -a wg0 -m 0 -x
Nov 23 22:33:16 thermidor resolvconf[5685]: Failed to set DNS configuration: Unit dbus-org.freedesktop.resolve1.service not found.
Nov 23 22:33:16 thermidor wg-quick-wg0-start[5621]: [#] ip link delete dev wg0
Nov 23 22:33:16 thermidor systemd[1]: wg-quick-wg0.service: Main process exited, code=exited, status=1/FAILURE
```
