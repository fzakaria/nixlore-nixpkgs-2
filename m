From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/home-assistant: harden systemd service
Date: Sat, 24 Apr 2021 12:58:07 +0000
Message-ID: <120526.c826089216@nixpkgs.nixlore.dev>
In-Reply-To: <120526@nixpkgs.nixlore.dev>
References: <120526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120526#issuecomment-826089216
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
14:27 <hexa-> is setting +eip (in any combination) on a capability in a systemd unit useful?
14:27 <hexa-> like from what I understand CapabilityBoundingSet is basically the "p" (permitted)
14:27 <hexa-> and AmbientCapabilities could be interpreted as "e" (effective)
14:29 <hexa-> the manpage only states "Note that this option also affects the respective capabilities in the effective, permitted and inheritable capability sets."
14:30 <hexa-> so I feel like there is no point in setting +eip or any combination thereof
```
I've removed `+eip` from `cap_net_admin` for this reason. Sadly I believe @peterhoeg, who originally added those capabilities (presumably due to the bluetooth tracker component) migrated to OpenHAB. So we'd need someone else to test or confirm this.
