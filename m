From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdns resolution only works on the second try
Date: Wed, 17 Nov 2021 17:09:51 +0000
Message-ID: <146406.c971782563@nixpkgs.nixlore.dev>
In-Reply-To: <146406@nixpkgs.nixlore.dev>
References: <146406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146406#issuecomment-971782563
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I replaced `ping` with a simple program that does `getaddrinfo`. Here is what I am getting:

```
› ./resolve google.com
AF_INET6: 2607:f8b0:4006:80f::200e
AF_INET: 142.250.80.46

› ./resolve lechat.local
ERROR: getaddrinfo => -11 (System error)
  errno = 16 (Device or resource busy)

› ./resolve lechat.local
AF_INET: $ap
AF_INET6: $ap_v6
```

tcpdump (form the laptop):

```
# First query:
12:06:00.755634 IP (tos 0x0, ttl 64, id 15092, offset 0, flags [DF], proto UDP (17), length 82)
    $laptop.33557 > 1.1.1.1.53: [bad udp cksum 0xc313 -> 0x2f05!] 1735+ [1au] PTR? $ap.in-addr.arpa. ar: . OPT UDPsize=1200 (54)
12:06:00.773512 IP (tos 0x20, ttl 59, id 57242, offset 0, flags [DF], proto UDP (17), length 82)
    1.1.1.1.53 > $laptop.33557: [udp sum ok] 1735 NXDomain q: PTR? $ap.in-addr.arpa. 0/0/1 ar: . OPT UDPsize=1232 (54)
12:06:00.875717 IP6 (flowlabel 0x2ed18, hlim 255, next-header UDP (17) payload length: 51) 2601:182:d040:de0:fe21:5827:d517:e76f.5353 > ff02::fb.5353: [bad udp cksum 0x18b7 -> 0x3f86!] 0 PTR (QM)? $ap.in-addr.arpa. (43)
12:06:00.875840 IP (tos 0x0, ttl 255, id 40807, offset 0, flags [DF], proto UDP (17), length 71)
    $laptop.5353 > 224.0.0.251.5353: [bad udp cksum 0xa202 -> 0xb63a!] 0 PTR (QM)? $ap.in-addr.arpa. (43)
12:06:01.877142 IP6 (flowlabel 0x2ed18, hlim 255, next-header UDP (17) payload length: 51) 2601:182:d040:de0:fe21:5827:d517:e76f.5353 > ff02::fb.5353: [bad udp cksum 0x18b7 -> 0x3f86!] 0 PTR (QM)? $ap.in-addr.arpa. (43)
12:06:01.877239 IP (tos 0x0, ttl 255, id 41186, offset 0, flags [DF], proto UDP (17), length 71)
    $laptop.5353 > 224.0.0.251.5353: [bad udp cksum 0xa202 -> 0xb63a!] 0 PTR (QM)? $ap.in-addr.arpa. (43)
12:06:03.879151 IP6 (flowlabel 0x2ed18, hlim 255, next-header UDP (17) payload length: 51) 2601:182:d040:de0:fe21:5827:d517:e76f.5353 > ff02::fb.5353: [bad udp cksum 0x18b7 -> 0x3f86!] 0 PTR (QM)? $ap.in-addr.arpa. (43)
12:06:03.879233 IP (tos 0x0, ttl 255, id 41232, offset 0, flags [DF], proto UDP (17), length 71)
    $laptop.5353 > 224.0.0.251.5353: [bad udp cksum 0xa202 -> 0xb63a!] 0 PTR (QM)? $ap.in-addr.arpa. (43)
12:06:05.761132 IP (tos 0x0, ttl 64, id 16387, offset 0, flags [DF], proto UDP (17), length 69)
    $laptop.53190 > 1.1.1.1.53: [bad udp cksum 0xc306 -> 0xde15!] 12454+ [1au] A? lechat.local. ar: . OPT UDPsize=1200 (41)
12:06:05.761156 IP (tos 0x0, ttl 64, id 16388, offset 0, flags [DF], proto UDP (17), length 69)
    $laptop.53190 > 1.1.1.1.53: [bad udp cksum 0xc306 -> 0x82f6!] 35754+ [1au] AAAA? lechat.local. ar: . OPT UDPsize=1200 (41)
12:06:05.777055 IP (tos 0x20, ttl 59, id 24495, offset 0, flags [DF], proto UDP (17), length 144)
    1.1.1.1.53 > $laptop.53190: [udp sum ok] 12454 NXDomain* q: A? lechat.local. 0/1/1 ns: . SOA a.root-servers.net. nstld.verisign-grs.com. 2021111701 1800 900 604800 86400 ar: . OPT UDPsize=1232 (116)
12:06:05.784493 IP (tos 0x20, ttl 59, id 24498, offset 0, flags [DF], proto UDP (17), length 144)
    1.1.1.1.53 > $laptop.53190: [udp sum ok] 35754 NXDomain* q: AAAA? lechat.local. 0/1/1 ns: . SOA a.root-servers.net. nstld.verisign-grs.com. 2021111701 1800 900 604800 86400 ar: . OPT UDPsize=1232 (116)

# Second query:
(nothing)
```

So, pretty much the same as with `ping`.
