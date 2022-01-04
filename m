From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] systemd v250
Date: Tue, 04 Jan 2022 19:10:24 +0000
Message-ID: <150491.c1005095864@nixpkgs.nixlore.dev>
In-Reply-To: <150491@nixpkgs.nixlore.dev>
References: <150491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150491#issuecomment-1005095864
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linking to https://github.com/systemd/systemd/issues/21964, which might cause a regression in some setups.

From the linked [wireguard ML PSA](https://lists.zx2c4.com/pipermail/wireguard/2022-January/007403.html):

```
This means that if you're currently using systemd-networkd v250 with
0.0.0.0/0 or ::/0 or similar in your allowed IPs, those allowed IPs
will be automatically added to the main routing table, which might
prove problematic for folks who are already manually doing fancy
fwmark things with systemd-networkd. If this applies to you, you may
want to set `RouteTable=off` explicitly.

At the moment, I suspect this mostly affects Arch Linux users who
followed fwmark instructions on their wiki.
```
