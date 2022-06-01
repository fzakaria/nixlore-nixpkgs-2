From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflare-warp: init
Date: Wed, 01 Jun 2022 00:58:37 +0000
Message-ID: <168092.c1142929583@nixpkgs.nixlore.dev>
In-Reply-To: <168092@nixpkgs.nixlore.dev>
References: <168092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168092#issuecomment-1142929583
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And yeah, by using `warp-cli connect` and running listing the tables generated, I can see the ones from `cloudflare-warp`:

```
·> doas nft list tables
table inet cloudflare-warp

·> doas nft list table inet cloudflare-warp
table inet cloudflare-warp {
        chain input {
                type filter hook input priority filter; policy drop;
                iif "lo" accept
                iif "CloudflareWARP" accept
                meta nfproto ipv4 udp sport 67 udp dport 68 accept
                ip6 saddr fe80::/10 ip6 daddr fe80::/10 udp sport 547 udp dport 546 accept
                meta l4proto ipv6-icmp accept
                icmp type destination-unreachable accept
                icmp type time-exceeded accept
                ip saddr 172.64.156.22 tcp sport 443 accept
                ip saddr 104.18.47.234 tcp sport 443 accept
                ip saddr 162.159.192.6 accept
                ip6 saddr 2606:4700:d0::a29f:c006 accept
                ip saddr 10.0.0.0/8 accept
                ip saddr 100.64.0.0/10 accept
                ip saddr 169.254.0.0/16 accept
                ip saddr 172.16.0.0/12 accept
                ip saddr 192.0.0.0/24 accept
                ip saddr 192.168.0.0/16 accept
                ip saddr 224.0.0.0/24 accept
                ip saddr 240.0.0.0/4 accept
                ip saddr 255.255.255.255 accept
                ip6 saddr fe80::/10 accept
                ip6 saddr fd00::/8 accept
                ip6 saddr ff01::/16 accept
                ip6 saddr ff02::/16 accept
                ip6 saddr ff03::/16 accept
                ip6 saddr ff04::/16 accept
                ip6 saddr ff05::/16 accept
        }

        chain output {
                type filter hook output priority filter; policy drop;
                oif "lo" accept
                oif "CloudflareWARP" accept
                ip saddr 0.0.0.0 ip daddr 255.255.255.255 udp sport 68 udp dport 67 accept
                ip6 saddr fe80::/10 ip6 daddr ff02::1:2 udp sport 546 udp dport 547 accept
                ip6 saddr fe80::/10 ip6 daddr ff05::1:3 udp sport 546 udp dport 547 accept
                meta l4proto ipv6-icmp accept
                ip daddr 172.64.156.22 tcp dport 443 accept
                ip daddr 104.18.47.234 tcp dport 443 accept
                ip daddr 162.159.192.6 accept
                ip6 daddr 2606:4700:d0::a29f:c006 accept
                ip daddr 10.0.0.0/8 accept
                ip daddr 100.64.0.0/10 accept
                ip daddr 169.254.0.0/16 accept
                ip daddr 172.16.0.0/12 accept
                ip daddr 192.0.0.0/24 accept
                ip daddr 192.168.0.0/16 accept
                ip daddr 224.0.0.0/24 accept
                ip daddr 240.0.0.0/4 accept
                ip daddr 255.255.255.255 accept
                ip6 daddr fe80::/10 accept
                ip6 daddr fd00::/8 accept
                ip6 daddr ff01::/16 accept
                ip6 daddr ff02::/16 accept
                ip6 daddr ff03::/16 accept
                ip6 daddr ff04::/16 accept
                ip6 daddr ff05::/16 accept
        }
}
```
