From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS cannot print to network printer due to mdns timeouts
Date: Sat, 17 May 2025 22:50:39 +0000
Message-ID: <118628.c2888619354@nixpkgs.nixlore.dev>
In-Reply-To: <118628@nixpkgs.nixlore.dev>
References: <118628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118628#issuecomment-2888619354
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Curiously I always seem to get two discovered printers. And the connection is different on different computers (that might be my fault playing around trying to fix said issue).

On one computer (which I think I haven't played around with) I have three printers:

```
HP_Officejet_Pro_8630_765CE9_8
Description:	HP_Officejet_Pro_8630_765CE9_8
Location:	
Driver:	Local Raw Printer (grayscale, 2-sided printing)
Connection:	implicitclass://HP_Officejet_Pro_8630_765CE9_8/
Defaults:	job-sheets=none, none media=iso_a4_210x297mm sides=one-sided
```

and 

```
HP_Officejet_Pro_8630_765CE9_8@HPFC3FDB765CE9-7.local
Description:	HP_Officejet_Pro_8630_765CE9_8@HPFC3FDB765CE9-7.local
Location:	
Driver:	HP Officejet Pro 8630, driverless, cups-filters 1.28.17 (color, 2-sided printing)
Connection:	implicitclass://HP_Officejet_Pro_8630_765CE9_8%40HPFC3FDB765CE9-7.local/
Defaults:	job-sheets=none, none media=iso_a4_210x297mm sides=one-sided
```

and (this printer manually configured to solve the immediate problem):

```
Description:	HP Officejet Pro 8630
Location:	Local Printer
Driver:	Officejet Pro 8630 - IPP Everywhere (color, 2-sided printing)
Connection:	ipp://HPFC3FDB765CE9-7.local:631/ipp/print
Defaults:	job-sheets=none, none media=iso_a4_210x297mm sides=two-sided-long-edge
```

That DNS address supplied in the 2nd and 3rd printer is correct:

```console
$ ping HPFC3FDB765CE9-7.local
PING HPFC3FDB765CE9-7.local (192.168.3.4) 56(84) bytes of data.
64 bytes from pluto.pri (192.168.3.4): icmp_seq=1 ttl=254 time=0.633 ms
64 bytes from pluto.pri (192.168.3.4): icmp_seq=2 ttl=254 time=0.826 ms
64 bytes from pluto.pri (192.168.3.4): icmp_seq=3 ttl=254 time=0.917 ms
64 bytes from pluto.pri (192.168.3.4): icmp_seq=4 ttl=254 time=0.695 ms
64 bytes from pluto.pri (192.168.3.4): icmp_seq=5 ttl=254 time=0.693 ms
64 bytes from pluto.pri (192.168.3.4): icmp_seq=6 ttl=254 time=0.648 ms
^C
--- HPFC3FDB765CE9-7.local ping statistics ---
6 packets transmitted, 6 received, 0% packet loss, time 5037ms
rtt min/avg/max/mdev = 0.633/0.735/0.917/0.102 ms
```

The 1st printer gives the following status: `Paused - "No destination host name supplied by cups-browsed for printer "HP_Officejet_Pro_8630_765CE9_8", is cups-browsed running?"`

The 2nd printer gives the following status: `Paused - "No destination host name supplied by cups-browsed for printer "HP_Officejet_Pro_8630_765CE9_8@HPFC3FDB765CE9-7.local", is cups-browsed running?"`

The 3rd printer just works, no dramas.


On another printer/computer - one which I have been fiddling more, the autodetected address is `dnssd://HP%20Officejet%20Pro%208630%20%5B765CE9%5D%20(8)._ipp._tcp.local/?uuid=1c852a4d-b800-1f08-abcd-fc3fdb765ce9` or `HP Officejet Pro 8630 [765CE9] (8)._ipp._tcp.local`. This does not appear to be valid. (are spaces in DNS names even allowed???)

```console
$ ping 'HP Officejet Pro 8630 [765CE9] (8)._ipp._tcp.local'
ping: HP Officejet Pro 8630 [765CE9] (8)._ipp._tcp.local: Name or service not known
```

Note I used ping, not the host command to lookup DNS addresses, because the host command I believe bypasses the libc resolving, and as such bypasses MDNS (just in case this causes any confusion - I initially forgot).
