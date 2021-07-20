From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ppp: 2.4.8 -> 2.4.9
Date: Tue, 20 Jul 2021 20:00:08 +0000
Message-ID: <130853.c883656665@nixpkgs.nixlore.dev>
In-Reply-To: <130853@nixpkgs.nixlore.dev>
References: <130853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130853#issuecomment-883656665
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Experiencing a lack of IPv6 connectivity and the systemd unit isn't happy, neither am I.
```
Jul 20 21:58:12 io pppd[8060]: rcvd [IPV6CP ConfAck id=0x1 <addr fe80::e8d5:24b4:fa14:db27>]
Jul 20 21:58:12 io pppd[8060]: sif6addr: setting remote peer address failed: Address family not supported by protocol
Jul 20 21:58:12 io pppd[8060]: sif6addr failed
Jul 20 21:58:12 io pppd[8060]: sent [IPV6CP TermReq id=0x2 "Interface configuration failed"]
Jul 20 21:58:12 io pppd[8060]: rcvd [IPV6CP TermAck id=0x2]
```
Not sure if my config is at fault.
```
        debug
        plugin rp-pppoe.so
        nic-vlan7
        user ...
        password ....
        mtu 1500
        mru 1500
        maxfail 0
        nomultilink
        novj
        +ipv6
        noauth
        defaultroute
        replacedefaultroute
        persist
        noaccomp
        default-asyncmap
        lcp-echo-interval 30
        lcp-echo-failure 4
        lcp-echo-adaptive
        lcp-max-configure 10
```
