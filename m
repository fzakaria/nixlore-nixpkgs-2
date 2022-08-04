From: "curbengh" <curbengh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflared: init
Date: Thu, 04 Aug 2022 10:30:52 +0000
Message-ID: <171875.c1205069231@nixpkgs.nixlore.dev>
In-Reply-To: <171875@nixpkgs.nixlore.dev>
References: <171875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171875#issuecomment-1205069231
X-GitHub-Login: curbengh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cloudflared is also a DoH client. The [official doc](https://developers.cloudflare.com/1.1.1.1/encryption/dns-over-https/dns-over-https-client/) doesn't mention any option. I found following example in the [pi-hole doc](https://docs.pi-hole.net/guides/dns/cloudflared/#automatic-way):
``` yml
proxy-dns: true
proxy-dns-port: 5053
proxy-dns-upstream:
  - https://1.1.1.1/dns-query
  - https://1.0.0.1/dns-query
```
Edit: [Arch](https://wiki.archlinux.org/title/Cloudflared) has more options:
``` yml
logfile: /var/log/cloudflared.log
proxy-dns: true
proxy-dns-upstream:
 - <endpoint>
 - <endpoint>
 - <endpoint>
proxy-dns-port: 53
proxy-dns-address: 0.0.0.0
```
