From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.tempAddresses = "disabled" and networking.networkmanager
Date: Sat, 25 Sep 2021 15:38:54 +0000
Message-ID: <139306.c927138443@nixpkgs.nixlore.dev>
In-Reply-To: <139306@nixpkgs.nixlore.dev>
References: <139306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139306#issuecomment-927138443
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setting it to `"default"` seems to not change the ipv6 address, so I guess it does not...

I think the problem is that the udev rule is not applied for some reason. 
/etc/udev/rules.d/98-ipv6-privacy-extensions.rules
```
# enable and prefer IPv6 privacy addresses by default
ACTION=="add", SUBSYSTEM=="net", RUN+="/nix/store/wv35g5lff84rray15zlzarcqi9fxzz84-bash-4.4-p23/bin/sh -c 'echo 2 > /proc/sys/net/ipv6/conf/%k/use_tempaddr'"
```
which is what I would expect for this setting but
cat /proc/sys/net/ipv6/conf/default/use_tempaddr
`0`
(same for the interface I use)
Lastly the contents of are what I would expect
```
[main]
dhcp=internal
dns=default
firewall-backend=iptables
plugins=keyfile
rc-manager=resolvconf

[keyfile]


[logging]
audit=no
level=WARN

[connection]
ethernet.cloned-mac-address=preserve
wifi.cloned-mac-address=preserve

[device]
wifi.backend=wpa_supplicant
wifi.scan-rand-mac-address=yes
```
