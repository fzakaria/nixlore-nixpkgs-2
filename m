From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager + fortisslvpn can no longer connect after update
Date: Wed, 17 Sep 2025 10:20:16 +0000
Message-ID: <231038.c3302325160@nixpkgs.nixlore.dev>
In-Reply-To: <231038@nixpkgs.nixlore.dev>
References: <231038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231038#issuecomment-3302325160
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:/etc/NetworkManager/system-connections]# tcpdump host 10.0.4.12 -i any
tcpdump: WARNING: any: That device doesn't support promiscuous mode
(Promiscuous mode not supported on the "any" device)
tcpdump: verbose output suppressed, use -v[v]... for full protocol decode
listening on any, link-type LINUX_SLL2 (Linux cooked v2), snapshot length 262144 bytes
12:19:12.786025 ppp0  Out IP nb-01.36766 > 10.0.4.12.ms-wbt-server: Flags [S], seq 3054864603, win 65280, options [mss 1360,sackOK,TS val 3403035487 ecr 0,nop,wscale 7], length 0
12:19:13.812386 ppp0  Out IP nb-01.36766 > 10.0.4.12.ms-wbt-server: Flags [S], seq 3054864603, win 65280, options [mss 1360,sackOK,TS val 3403036514 ecr 0,nop,wscale 7], length 0
```
I see traffic going out on the interface so I'm guessing that the network manager plugin is broken and is not routing the packages
