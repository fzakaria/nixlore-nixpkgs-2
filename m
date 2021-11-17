From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mdns resolution only works on the second try
Date: Wed, 17 Nov 2021 16:27:32 +0000
Message-ID: <146406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146406
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I have been living with this issue for a very long time now, I think I am finally fed up enough to start looking into it.

My setup:

* OpenWrt ap running `umdns` (this does not really matter) and publishing its mdns name as `lechat.local`
* My laptop with NixOS and `services.avahi.nssmdns = true;`

Here is what I see on my laptop:
```
› ping lechat.local
ping: lechat.local: System error
› ping lechat.local  
PING lechat.local ($ap) 56(84) bytes of data.
64 bytes from $ap ($ap): icmp_seq=1 ttl=64 time=10.9 ms
<...>
```
So, the symptom is: every time it tries to resolve an mdns name, it fails with “System error”, then if I retry immediately, it works. It will keep working as long as I retry within a certain period of time (no idea, a minute? maybe a couple of minutes?).

-----

Here is what I’ve got so far.

I am pretty sure that the dns-sd is setup correctly outside of my laptop name resolution, i.e. Avahi sees everything:
```
› avahi-browse -at
+ wlp0s20f3 IPv6 lechat                                        _ssh._tcp            local
+ wlp0s20f3 IPv4 lechat                                        _ssh._tcp            local
<...>
```
and, in general, in `tcpdump` I see the ap correctly responding to mdns resolution requests with its name.

Generated `nsswitch.conf`:
```
<...>
hosts:     files mdns_minimal [NOTFOUND=return] mymachines dns mdns myhostname`
<...>
```
The weird thing is that I don’t see any mdns requests _at all_ whenever I run either of the `ping` commands. However, I do see a regular dns request which takes some time and, I think, “System error” is printed once it fails:
```
root@lechat:~# tcpdump -i br-wan -n -vv '(host $laptop or host $ap) and (port 53 or port 5353)'
tcpdump: listening on br-wan, link-type EN10MB (Ethernet), capture size 262144 bytes
11:01:24.157270 IP (tos 0x0, ttl 64, id 51108, offset 0, flags [DF], proto UDP (17), length 82)
    $laptop.53843 > 1.1.1.1.53: [udp sum ok] 45562+ [1au] PTR? $ap.in-addr.arpa. ar: . OPT UDPsize=1200 (54)
11:01:24.170454 IP (tos 0x20, ttl 59, id 41245, offset 0, flags [DF], proto UDP (17), length 82)
    1.1.1.1.53 > $laptop.53843: [udp sum ok] 45562 NXDomain q: PTR? $ap.in-addr.arpa. 0/0/1 ar: . OPT UDPsize=1232 (54)
11:01:24.286164 IP (tos 0x0, ttl 255, id 20680, offset 0, flags [DF], proto UDP (17), length 71)
    $laptop.5353 > 224.0.0.251.5353: [udp sum ok] 0 PTR (QM)? $ap.in-addr.arpa. (43)
11:01:25.302306 IP (tos 0x0, ttl 255, id 20784, offset 0, flags [DF], proto UDP (17), length 71)
    $laptop.5353 > 224.0.0.251.5353: [udp sum ok] 0 PTR (QM)? $ap.in-addr.arpa. (43)
11:01:27.288300 IP (tos 0x0, ttl 255, id 22381, offset 0, flags [DF], proto UDP (17), length 71)
    $laptop.5353 > 224.0.0.251.5353: [udp sum ok] 0 PTR (QM)? $ap.in-addr.arpa. (43)
11:01:29.169397 IP (tos 0x0, ttl 64, id 53011, offset 0, flags [DF], proto UDP (17), length 69)
    $laptop.40954 > 1.1.1.1.53: [udp sum ok] 40974+ [1au] A? lechat.local. ar: . OPT UDPsize=1200 (41)
11:01:29.169457 IP (tos 0x0, ttl 64, id 53012, offset 0, flags [DF], proto UDP (17), length 69)
    $laptop.40954 > 1.1.1.1.53: [udp sum ok] 59199+ [1au] AAAA? lechat.local. ar: . OPT UDPsize=1200 (41)
11:01:29.183826 IP (tos 0x20, ttl 59, id 37590, offset 0, flags [DF], proto UDP (17), length 144)
    1.1.1.1.53 > $laptop.40954: [udp sum ok] 40974 NXDomain* q: A? lechat.local. 0/1/1 ns: . SOA a.root-servers.net. nstld.verisign-grs.com. 2021111701 1800 900 604800 86400 ar: . OPT UDPsize=1232 (116)
11:01:29.183870 IP (tos 0x20, ttl 59, id 37591, offset 0, flags [DF], proto UDP (17), length 144)
    1.1.1.1.53 > $laptop.40954: [udp sum ok] 59199 NXDomain* q: AAAA? lechat.local. 0/1/1 ns: . SOA a.root-servers.net. nstld.verisign-grs.com. 2021111701 1800 900 604800 86400 ar: . OPT UDPsize=1232 (116)
```
To sum up, currently:

* My best theory is that `mdns_minimal` just returns nothing straight away and the resolution proceeds to `dns`.
* On the first try it waits for `dns` to return nothing and then fails with “System error”.
* On the second try the error is cached, it proceeds to `mdns` and is somehow able to resolve the name.
* I have no idea how it manages resolves the name, since I don’t see any mdns requests in the network.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146406
