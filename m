From: "imxade" <imxade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broadcom_sta still fails to build (again, again) on kernel 5.18
Date: Wed, 10 Aug 2022 23:27:53 +0000
Message-ID: <177798.c1211398805@nixpkgs.nixlore.dev>
In-Reply-To: <177798@nixpkgs.nixlore.dev>
References: <177798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177798#issuecomment-1211398805
X-GitHub-Login: imxade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I ended up with `boot.kernelPackages = pkgs.linuxPackages;` instead of `pkgs.linuxPackages_latest` and using `boot.blacklistedKernelModules = [ "b43" "bcma" ];`

Thanks for the workaround, broadcom interface is visible now.

but unable to **scan** anything
```sh
$ lsmod | awk '/wl/'

wl                   6471680  0
cfg80211             1048576  1 wl

$ ip a

1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
    inet6 ::1/128 scope host 
       valid_lft forever preferred_lft forever
2: wlp6s0: <NO-CARRIER,BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc pfifo_fast state DORMANT group default qlen 1000
    link/ether 90:48:9a:f6:ae:8b brd ff:ff:ff:ff:ff:ff
    inet6 fe80::9248:9aff:fef6:ae8b/64 scope link 
       valid_lft forever preferred_lft forever
3: enp7s0: <NO-CARRIER,BROADCAST,MULTICAST,UP> mtu 1500 qdisc pfifo_fast state DOWN group default qlen 1000
    link/ether b8:2a:72:c4:5c:8c brd ff:ff:ff:ff:ff:ff
4: enp0s20u1: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc pfifo_fast state UNKNOWN group default qlen 1000
    link/ether ca:47:dd:21:68:a2 brd ff:ff:ff:ff:ff:ff
    inet 192.168.62.25/24 brd 192.168.62.255 scope global dynamic noprefixroute enp0s20u1
       valid_lft 3261sec preferred_lft 2811sec
    inet6 fe80::c847:ddff:fe21:68a2/64 scope link 
       valid_lft forever preferred_lft forever

$ wpa_cli

Selected interface 'wlp6s0'

Interactive mode

<3>CTRL-EVENT-SCAN-FAILED ret=-22 retry=1
<3>CTRL-EVENT-SCAN-FAILED ret=-22 retry=1
<3>CTRL-EVENT-SCAN-FAILED ret=-22 retry=1
<3>CTRL-EVENT-SCAN-FAILED ret=-22 retry=1
<3>CTRL-EVENT-SCAN-FAILED ret=-22 retry=1
<3>CTRL-EVENT-SCAN-FAILED ret=-22 retry=1
<3>CTRL-EVENT-SCAN-FAILED ret=-22 retry=1
<3>CTRL-EVENT-SCAN-FAILED ret=-22 retry=1
<3>CTRL-EVENT-SCAN-FAILED ret=-22 retry=1
<3>CTRL-EVENT-SCAN-FAILED ret=-22 retry=1
<3>CTRL-EVENT-SCAN-FAILED ret=-22 retry=1
<3>CTRL-EVENT-SCAN-FAILED ret=-22 retry=1
<3>CTRL-EVENT-SCAN-FAILED ret=-22 retry=1
<3>CTRL-EVENT-SCAN-FAILED ret=-22 retry=1
<3>CTRL-EVENT-SCAN-FAILED ret=-22 retry=1
<3>CTRL-EVENT-SCAN-FAILED ret=-22 retry=1
<3>CTRL-EVENT-SCAN-FAILED ret=-22 retry=1
```
