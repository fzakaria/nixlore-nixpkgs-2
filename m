From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] NixOS `networking.nat`: only port-forward traffic destined for externalIP
Date: Sat, 21 Oct 2023 17:47:46 +0000
Message-ID: <254025.c1773876187@nixpkgs.nixlore.dev>
In-Reply-To: <254025@nixpkgs.nixlore.dev>
References: <254025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254025#issuecomment-1773876187
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unless it's possible to have arbitrary combinations of dports and daddrs within one entry, but I don't think so.

It is possible 😀. You may try this

```
sudo nft add ip nixos-nat pre iifname wlp1s0 dnat ip daddr . meta l4proto . th dport map '{ 123.123.123.123 . tcp . 80 : 192.168.1.1 . 80 }'
```
