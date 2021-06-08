From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dnsmasq unable to restart after nixos-rebuild switch
Date: Tue, 08 Jun 2021 08:09:22 +0000
Message-ID: <126177.c856556129@nixpkgs.nixlore.dev>
In-Reply-To: <126177@nixpkgs.nixlore.dev>
References: <126177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126177#issuecomment-856556129
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that `libvirtd` has it's own instance of `dnsmasq` running:
```
 > sudo journalctl -n 7 -u libvirtd    
-- Journal begins at Fri 2021-01-08 20:10:08 CET, ends at Tue 2021-06-08 10:08:36 CEST. --
Jun 08 10:07:42 caspair dnsmasq-dhcp[427688]: DHCP, IP range 192.168.122.2 -- 192.168.122.254, lease time 1h
Jun 08 10:07:42 caspair dnsmasq-dhcp[427688]: DHCP, sockets bound exclusively to interface virbr0
Jun 08 10:07:42 caspair dnsmasq[427688]: reading /etc/resolv.conf
Jun 08 10:07:42 caspair dnsmasq[427688]: using nameserver 127.0.0.1#53
Jun 08 10:07:42 caspair dnsmasq[427688]: read /etc/hosts - 10 addresses
Jun 08 10:07:42 caspair dnsmasq[427688]: read /var/lib/libvirt/dnsmasq/default.addnhosts - 0 addresses
Jun 08 10:07:42 caspair dnsmasq-dhcp[427688]: read /var/lib/libvirt/dnsmasq/default.hostsfile
```
And they appear to be clashing.
