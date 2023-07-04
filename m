From: "br337" <br337@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager + fortisslvpn can no longer connect after update
Date: Tue, 04 Jul 2023 15:31:17 +0000
Message-ID: <231038.c1620450535@nixpkgs.nixlore.dev>
In-Reply-To: <231038@nixpkgs.nixlore.dev>
References: <231038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231038#issuecomment-1620450535
X-GitHub-Login: br337
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With VPN:
```
$ ping google.com
PING google.com(fra16s51-in-x0e.1e100.net (2a00:1450:4001:811::200e)) 56 data bytes
64 bytes from fra16s51-in-x0e.1e100.net (2a00:1450:4001:811::200e): icmp_seq=1 ttl=59 time=20.4 ms
64 bytes from fra16s51-in-x0e.1e100.net (2a00:1450:4001:811::200e): icmp_seq=2 ttl=59 time=21.0 ms
64 bytes from fra16s51-in-x0e.1e100.net (2a00:1450:4001:811::200e): icmp_seq=3 ttl=59 time=21.9 ms
64 bytes from fra16s51-in-x0e.1e100.net (2a00:1450:4001:811::200e): icmp_seq=4 ttl=59 time=24.1 ms
64 bytes from fra16s51-in-x0e.1e100.net (2a00:1450:4001:811::200e): icmp_seq=5 ttl=59 time=21.9 ms

--- google.com ping statistics ---
5 packets transmitted, 5 received, 0% packet loss, time 32124ms
rtt min/avg/max/mdev = 20.383/21.854/24.053/1.247 ms
```
Without VPN:
```
$ ping google.com
PING google.com(fra16s51-in-x0e.1e100.net (2a00:1450:4001:811::200e)) 56 data bytes
64 bytes from fra16s51-in-x0e.1e100.net (2a00:1450:4001:811::200e): icmp_seq=1 ttl=59 time=23.3 ms
64 bytes from fra16s51-in-x0e.1e100.net (2a00:1450:4001:811::200e): icmp_seq=2 ttl=59 time=23.2 ms
64 bytes from fra16s51-in-x0e.1e100.net (2a00:1450:4001:811::200e): icmp_seq=3 ttl=59 time=27.0 ms
64 bytes from fra16s51-in-x0e.1e100.net (2a00:1450:4001:811::200e): icmp_seq=4 ttl=59 time=26.5 ms
64 bytes from fra16s51-in-x0e.1e100.net (2a00:1450:4001:811::200e): icmp_seq=5 ttl=59 time=19.8 ms
^C
--- google.com ping statistics ---
5 packets transmitted, 5 received, 0% packet loss, time 4005ms
rtt min/avg/max/mdev = 19.803/23.963/26.961/2.603 ms
```

As you can see, to send 5 packets with the VPN on it takes over 30s, whereas with the VPN disabled it takes only 4s.

The package is installed with the expression present in `configuration.nix` and should - *in theory* - work fine:
```nix
  environment.systemPackages = with pkgs; [
    networkmanager-fortisslvpn
  ];
```

I will try to look further into it and see if I can come up with a fix. Thanks a lot for your assistance
