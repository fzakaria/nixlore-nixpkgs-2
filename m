From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fail2Ban does not spawn server when using nftables
Date: Sun, 01 Aug 2021 19:59:00 +0000
Message-ID: <129736.c890577146@nixpkgs.nixlore.dev>
In-Reply-To: <129736@nixpkgs.nixlore.dev>
References: <129736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129736#issuecomment-890577146
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The table is created automatically when the fail2ban filter is triggered:
```
...
table inet f2b-table {
        set addr-set-postfix {
                type ipv4_addr
                elements = { 1.2.3.4 }
        }

        chain f2b-chain {
                type filter hook input priority filter - 1; policy accept;
                tcp dport { 25, 465, 587 } ip saddr @addr-set-postfix reject with icmp type port-unreachable
        }
}

```
