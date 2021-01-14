From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: improve type-checking and hardening
Date: Thu, 14 Jan 2021 21:20:52 +0000
Message-ID: <97740.c760483693@nixpkgs.nixlore.dev>
In-Reply-To: <97740@nixpkgs.nixlore.dev>
References: <97740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97740#issuecomment-760483693
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had previously been setting

```nix
  services.tor.extraConfig = ''
    ORPort [2001:ba8:1f1:f0bc::2]:${toString config.services.tor.relay.port}
  '';
```

To make my relay reachable over IPv6 (which requires manually specifying the IPv6 address in ORPort).  As far as I can tell, there’s no way to do that any more, because there’s no more `extraConfig` option and `services.tor.settings.ORPort` does not accept values of this format.
