From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: losing network after "big" nixos-rebuild switch
Date: Wed, 23 Aug 2023 23:48:12 +0000
Message-ID: <198267.c1690784947@nixpkgs.nixlore.dev>
In-Reply-To: <198267@nixpkgs.nixlore.dev>
References: <198267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198267#issuecomment-1690784947
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue here (which I just ran face-first into) is that dhcpcd does not assign addresses to bridges by default, and `networking.interfaces.foo.useDHCP` relies on dhcpcd's interface autodiscovery, which means it doesn't work on bridges.

Specifically:
- including `lan0` in the bridge disables DHCP for `lan0`, because the addresses are meant to get assigned to the bridge
- setting `networking.interfaces.br0.useDHCP = true` requires dhcpcd to be enabled, even if system-wide DHCP is off
- if system-wide DHCP is off, br0 will get explicitly listed in dhcpcd.conf
- if it's **on**, it won't get explicitly listed and dhcpcd is assumed to do the right thing, except—
- per `dhcpcd(8)`, "Non-ethernet interfaces and some virtual ethernet interfaces such as TAP and bridge are ignored by default", even if they aren't listed in `denyInterfaces`

I think the solution is probably to emit `interface foo\n\n` at the end of `dhcpcd.conf` for each interface with DHCP explicitly enabled (note: the double newline is load-bearing). In the meantime, a workaround is:
```
networking.dhcpcd.extraConfig = ''
  interface br0

'';
```
