From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unbound module: forward-zone generated incorrectly
Date: Fri, 18 Jun 2021 19:48:58 +0000
Message-ID: <127386.c864241785@nixpkgs.nixlore.dev>
In-Reply-To: <127386@nixpkgs.nixlore.dev>
References: <127386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127386#issuecomment-864241785
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have something like this in my unbound configuration, so it's weird it's not working for you:
```
forward-zone:
  forward-addr: 45.90.28.0#61ba3a.dns1.nextdns.io
  forward-addr: 2a07:a8c0::#61ba3a.dns1.nextdns.io
  forward-addr: 45.90.30.0#61ba3a.dns2.nextdns.io
  forward-addr: 2a07:a8c1::#61ba3a.dns2.nextdns.io
  forward-addr: 1.1.1.1@853#cloudflare-dns.com
  forward-addr: 1.0.0.1@853#cloudflare-dns.com
  forward-tls-upstream: yes
  name: .
```
I'm running Unbound 1.13.1, which is the latest version on 21.05.
