From: "voidzero" <voidzero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Suggestions for improvements to the network-interfaces.nix implementation of networking
Date: Sun, 09 Apr 2023 00:01:18 +0000
Message-ID: <225353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225353
X-GitHub-Login: voidzero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
There are a couple of (in my opion) bugs / missing features pertaining to static IP address setup. I'd like to summarize them here and get a discussion or maybe someone to implement my suggested changes. I'm not skilled enough to make a pull request for these changes so I hope someone can work this out together with me.

**Bug number 1**. Incorrect broadcast address for IPv4 hosts. Right now, let's say my data center gave me a couple of IPs in the subnet: 192.0.2.0/24. I configure them as follows in my flake:
```
networking = {
  interfaces = {
    eth0 = {
      ipv4.addresses  = [
        { address = "192.0.2.10"; prefixLength = 24; }
        { address = "192.0.2.11"; prefixLength = 24; }
        { address = "192.0.2.12"; prefixLength = 24; }
        { address = "192.0.2.13"; prefixLength = 24; }
      ];
    };
  };
};
```
When running the flake, the problem is that these addresses do not get added with a valid broadcast address. The broadcast address is 0.0.0.0. We can see this in two ways.
1. `ifconfig eth0`:
```
eth0: flags=4163<UP,BROADCAST,RUNNING,MULTICAST>  mtu 1500
        inet 192.0.2.10  netmask 255.255.255.0  broadcast 0.0.0.0
```
2. `ip addr list dev eth0`:
```
2: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc mq state UP group default qlen 1000
    link/ether xx:xx:xx:xx:xx:xx brd ff:ff:ff:ff:ff:ff
    inet 192.0.2.10/24 scope global eth0
```
This last line _should_ actually read: `inet 192.0.2.10/24 brd 192.0.2.255` et cetera.

This should easily be replaced by adding `brd +` to the `ip address add` command. A fully working command should look as follows:
`ip address add 192.0.2.10/24 brd + dev eth0`

Background:
In my case this wrong broadcast address causes other servers that are connected to the same switch to not be able to get the ARP messages. So, other servers on the same switch cannot connect to this server and I have to manually change the addresses with e.g. `ip address replace 192.0.2.10/24 brd + dev eth0`. That doesn't really work either because it adds the address, and it creates unnecessary cruft in my config.

So that's bug 1: incorrect broadcast address.

**Bug number 2**: a bug which might also be regarded as a feature request, it's a bit in between both. The issue is as follows: currently, networking does not support any way to set a preferred_lft 0 option to an IP address. But this is something I really want to be able to do, because this allows me to set the default IP address to bind services to and so on. What I henceforth would want is the following:
```
interfaces = {
  eth0 = {
    ipv4.addresses = [
      { address = "192.0.2.10"; prefixLength = 24; }
      { address = "192.0.2.11"; prefixLength = 24; preferred_lft = 0; }
    ];
  };
};
```
Why do it like this? Well, with many IP addresses bound to eth0, setting all-but-one to preferred_lft = 0 makes sure that services will not choose any of those preferred_lft = 0 addresses as its outgoing address. So, this is a method to make 192.0.2.10 the default address for outgoing packets, and the other ones have to be configured into a service explicitly.

In other words - Linux will never choose an address with preferred_lft 0 as an outgoing IP address unless explicitly stated.

Currently, in NixOS, this cannot be done.

*note*: This applies to both IPv4 and IPv6 addresses. Solution: allow users to specify the preferred_lft option in an address.

Onward to **bug number 3**, which is a bit separate from the other two but still just as important. It is about IPv6 addresses, routes, and an issue with "dad" = duplicate address detection.

Let's say I have the following config:
```
interfaces = {
  eth1 = {
    ipv6.addresses = [ 
      { address = "2001:db8:b33f:1a00::1"; prefixLength = 60; }
    ];
    ipv6.routes = [
      { address = "2001:db8:b33f:1a10::"; prefixLength = 60; options.src = "2001:db8:b33f:1a00::1"; }
    ];
  };
};
```
Here, by the startup script, the route will not be added. It will error with "invalid src address" even though the src address is correct. The reason is, that when the IPv6 is added to eth1 in this case, Linux will do a "dad" - duplicate address detection. Until it's done, that IP address is not yet 'ready for use.'. But the route is trying to be added *during* this detection. And since the detection is still busy, the IPv6 address is not yet fully assigned, and as such, the addition to the routing table is being rejected and the startup script for eth1 fails, exits uncleanly.

Solution: add a 3 second sleep between the IP allocation and the route addition.

Let me know what you guys think and whether someone who understands network-interfaces.nix is willing to implement these changes. Much thanks - Mark.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225353
