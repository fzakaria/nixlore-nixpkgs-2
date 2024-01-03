From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS cannot print to network printer due to mdns timeouts
Date: Wed, 03 Jan 2024 23:54:08 +0000
Message-ID: <118628.c1876124491@nixpkgs.nixlore.dev>
In-Reply-To: <118628@nixpkgs.nixlore.dev>
References: <118628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118628#issuecomment-1876124491
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, that commit is not sufficient for me. Current version of CUPS complains with:

_"No destination host name supplied by cups-browsed for printer "Brother_MFC_L2700DW_series_mDNS", is cups-browsed running?"_

The referenced commit makes my `/etc/nsswitch.conf` contain the following line:

    hosts:     mymachines mdns4_minimal [NOTFOUND=return] files myhostname dns mdns

With it, running `getent hosts printerCCB4509.local` returns an IPv6 address:

    fd76:76f3:2dcb:0:3205:5cff:fecb:4509 printerCCB4509.local

From the output of `strace -f -p $(pidof nsncd)` it seems that the command first asks for IPv6 address, so the `mdns4_minimal` is somehow ignored and the address is returned by `mdns` at the end of the line. I can ping and connect that address via `nc` so I don't know why CUPS cannot print to it.

Anyway, if I disable IPv6 in the printer, `getent hosts` returns the IPv4 address, but only after the 5 second timeout, which is too long for CUPS.

What I need is `mdns4` also at the end of `nsswitch.conf` line. I'll ask at #258424 and submit a PR to do that if people do not complain.
