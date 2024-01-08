From: "pnelson" <pnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextDNS activate
Date: Mon, 08 Jan 2024 03:59:19 +0000
Message-ID: <225634.c1880353935@nixpkgs.nixlore.dev>
In-Reply-To: <225634@nixpkgs.nixlore.dev>
References: <225634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225634#issuecomment-1880353935
X-GitHub-Login: pnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things changed some time ago and since I was busy I just followed the NextDNS "Setup Guide" instructions to go through `systemd-resolved` instead of the CLI which was at one time the recommended setup and what lead to the current implementation of `services.nextdns`.

Here's what I use now, instead of `services.nextdns`:

```nix
  services.resolved = {
    enable = true;
    extraConfig = ''
      [Resolve]
      DNS=45.90.28.0#xxxxxx.dns.nextdns.io
      DNS=2a07:a8c0::#xxxxxx.dns.nextdns.io
      DNS=45.90.30.0#xxxxxx.dns.nextdns.io
      DNS=2a07:a8c1::#xxxxxx.dns.nextdns.io
      DNSOverTLS=yes
    '';
  };
```

NextDNS now recommends (blue badge) using `systemd-resolved` under the setup guide for Linux so maybe we could simplify this by simply taking a profile identifier to configure as above.
