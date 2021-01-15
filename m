From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: improve type-checking and hardening
Date: Fri, 15 Jan 2021 12:24:11 +0000
Message-ID: <97740.c760912159@nixpkgs.nixlore.dev>
In-Reply-To: <97740@nixpkgs.nixlore.dev>
References: <97740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97740#issuecomment-760912159
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I had previously been setting > > ```nix > services.tor.extraConfig = '' > ORPort [2001:ba8:1f1:f0bc::2]:${toString config.services.tor.relay.port} > ''; > ``` > > To make my relay reachable over IPv6 (which requires manually > specifying the IPv6 address in ORPort). As far as I can tell, > there’s no way to do that any more, because there’s no more > `extraConfig` option and `services.tor.settings.ORPort` does not > accept values of this format. So it should actually accept a string?
> I suppose so, unless we wanted to make it something more structured, like strMatching or an attribute set. I haven't looked too closely at the rest of this change yet, so I don't know what would be more consistent.

`ORPort` [can be an attrset](https://github.com/NixOS/nixpkgs/pull/97740/commits/0ccdd6f2b043e5123ffd1f76cd2187c39ce19b94#diff-88122b01c3f5098b2d800a5e2a50c8a715a6c95caa23c6cb6f1b87882f1c9d17R127-R147), I guess this should work:
```
services.tor.settings.ORPort.addr = "[2001:ba8:1f1:f0bc::2]";
```
