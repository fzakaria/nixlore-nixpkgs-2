From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networkd just stops managing my wlan0 after some generation changes
Date: Thu, 13 Oct 2022 07:49:17 +0000
Message-ID: <195777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195777
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I really don't know what's going on here, but it's not great.

This is what `networkctl status wlan0` should look like:
```
● 3: wlan0
                     Link File: /etc/systemd/network/80-iwd.link
                  Network File: /etc/systemd/network/30-network-defaults-wireless.network
                          Type: wlan
                          Kind: n/a
                         State: routable (configured)
                  Online state: online
                          Path: pci-0000:02:00.0
                        Driver: rtw89_8852ae
                        Vendor: Realtek Semiconductor Co., Ltd.
                         Model: RTL8852AE 802.11ax PCIe Wireless Network Adapter
              Hardware Address: e0:0a:f6:5f:6a:6d (Liteon Technology Corporation)
                           MTU: 1500 (min: 256, max: 2304)
                         QDisc: noqueue
  IPv6 Address Generation Mode: eui64
             WiFi access point: chimera-wifi (f0:9f:c2:ff:57:46)
      Number of Queues (Tx/Rx): 1/1
                       Address: 192.168.220.89 (DHCP4 via 192.168.1.1)
                                2604:4080:1368:8040:e20a:f6ff:fe5f:6a6d
                                fe80::e20a:f6ff:fe5f:6a6d
                       Gateway: 192.168.1.1
                                192.168.1.1
                                fe80::7a8a:20ff:fe42:dd6c
                                fe80::7a8a:20ff:fe42:dd6c
                           DNS: 192.168.1.1
                                fe80::7a8a:20ff:fe42:dd6c
             Activation Policy: up
           Required For Online: yes
               DHCP4 Client ID: IAID:0xbad208e7/DUID
             DHCP6 Client DUID: DUID-EN/Vendor:0000ab11976114a852b754ce0000
```

This is how I often find it when I undock it, and `rfkill unblock wlan0`:

```
● 8: wlan0
                     Link File: n/a
                  Network File: n/a
                          Type: wlan
                          Kind: n/a
                         State: degraded (pending)
                  Online state: unknown
              Hardware Address: e0:0a:f6:5f:6a:6d (Liteon Technology Corporation)
                           MTU: 1500 (min: 256, max: 2304)
                         QDisc: noqueue
  IPv6 Address Generation Mode: eui64
             WiFi access point: chimera-wifi (f0:9f:c2:ff:57:46)
      Number of Queues (Tx/Rx): 1/1
                       Address: fe80::e20a:f6ff:fe5f:6a6d
             Activation Policy: up
           Required For Online: yes
```

It's not always, though, so I've taken to assuming it's after a big nixos-unstable shift and a generation change.

And of course `/etc/systemd/networkd/*` still looks like I'd expect.

No amount of `systemctl restart systemd-network` or `networkctl reload` or `networkctl reconfigure wlan0` helps.

A telltale sign is that iwd connects, and then the interface doesn't get an IP. `networkctl forcerenew wlan0` states that networkd is not managing wlan0. Which, yeah, it isn't, but it should be.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195777
