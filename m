From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: add `dhcpServerStaticLeaseConfig` option
Date: Thu, 11 Nov 2021 15:57:12 +0000
Message-ID: <145183.c966417565@nixpkgs.nixlore.dev>
In-Reply-To: <145183@nixpkgs.nixlore.dev>
References: <145183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145183#issuecomment-966417565
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I intercepted all the UDP port 67 and 68 traffic on `router`. Unfortunately, I still don't see why it wouldn't work.

```shell
# tcpdump -i eth1 "udp port 67 or udp port 68"
16:23:06.173849 IP (tos 0xc0, ttl 64, id 0, offset 0, flags [none], proto UDP (17), length 316)
    0.0.0.0.68 > 255.255.255.255.67: BOOTP/DHCP, Request from 02:de:ad:be:ef:01, length 288, xid 0x294e07b2, secs 1, Flags [none]
          Client-Ethernet-Address 02:de:ad:be:ef:01
          Vendor-rfc1048 Extensions
            Magic Cookie 0x63825363
            DHCP-Message Option 53, length 1: Discover
            Client-ID Option 61, length 19: hardware-type 255, b7:b0:95:87:00:02:00:00:ab:11:44:3b:62:af:cf:49:d4:de
            Parameter-Request Option 55, length 9:
              Subnet-Mask, Default-Gateway, Domain-Name-Server, Hostname
              Domain-Name, Static-Route, NTP, Option 120
              Classless-Static-Route
            MSZ Option 57, length 2: 576
            Hostname Option 12, length 6: "client"
16:23:06.188218 IP (tos 0xc0, ttl 64, id 0, offset 0, flags [none], proto UDP (17), length 296)
    10.0.0.1.67 > 10.0.0.190.68: BOOTP/DHCP, Reply, length 268, xid 0x294e07b2, Flags [none]
          Your-IP 10.0.0.190
          Client-Ethernet-Address 02:de:ad:be:ef:01
          Vendor-rfc1048 Extensions
            Magic Cookie 0x63825363
            DHCP-Message Option 53, length 1: Offer
            Lease-Time Option 51, length 4: 3600
            Subnet-Mask Option 1, length 4: 255.255.255.0
            Default-Gateway Option 3, length 4: 10.0.0.1
            Server-ID Option 54, length 4: 10.0.0.1
16:23:06.242605 IP (tos 0xc0, ttl 64, id 0, offset 0, flags [none], proto UDP (17), length 328)
    0.0.0.0.68 > 255.255.255.255.67: BOOTP/DHCP, Request from 02:de:ad:be:ef:01, length 300, xid 0x294e07b2, secs 1, Flags [none]
          Client-Ethernet-Address 02:de:ad:be:ef:01
          Vendor-rfc1048 Extensions
            Magic Cookie 0x63825363
            DHCP-Message Option 53, length 1: Request
            Client-ID Option 61, length 19: hardware-type 255, b7:b0:95:87:00:02:00:00:ab:11:44:3b:62:af:cf:49:d4:de
            Parameter-Request Option 55, length 9:
              Subnet-Mask, Default-Gateway, Domain-Name-Server, Hostname
              Domain-Name, Static-Route, NTP, Option 120
              Classless-Static-Route
            MSZ Option 57, length 2: 576
            Server-ID Option 54, length 4: 10.0.0.1
            Requested-IP Option 50, length 4: 10.0.0.190
            Hostname Option 12, length 6: "client"
16:23:06.245152 IP (tos 0xc0, ttl 64, id 0, offset 0, flags [none], proto UDP (17), length 301)
    10.0.0.1.67 > 10.0.0.190.68: BOOTP/DHCP, Reply, length 273, xid 0x294e07b2, Flags [none]
          Your-IP 10.0.0.190
          Client-Ethernet-Address 02:de:ad:be:ef:01
          Vendor-rfc1048 Extensions
            Magic Cookie 0x63825363
            DHCP-Message Option 53, length 1: ACK
            Lease-Time Option 51, length 4: 3600
            Subnet-Mask Option 1, length 4: 255.255.255.0
            Default-Gateway Option 3, length 4: 10.0.0.1
            TZ-Name Option 101, length 3: "UTC"
            Server-ID Option 54, length 4: 10.0.0.1
```

The `systemd-networkd` log output, although using a debug level, is not particularly helpful:

```
client # [   87.441352] systemd-networkd[486]: eth1: LLDP: Started LLDP client
client # [   87.450405] systemd-networkd[486]: eth1: Started LLDP.
client # [   87.476871] systemd-networkd[486]: eth1: Gained carrier
client # [   87.496019] systemd-networkd[486]: eth1: Acquiring DHCPv4 lease
client # [   87.517864] systemd-networkd[486]: eth1: DHCPv4 client: STARTED on ifindex 3
client # [   87.543969] systemd-networkd[486]: eth1: Requesting address: 192.168.1.1/24 (valid forever, preferred forever), flags: n/a
router # [  193.162496] systemd-networkd[486]: eth1: DHCPv4 server: DISCOVER (0x294e07b2)
router # [  193.169192] systemd-networkd[486]: eth1: DHCPv4 server: OFFER (0x294e07b2)
router # [  193.223725] systemd-networkd[486]: eth1: DHCPv4 server: REQUEST (selecting) (0x294e07b2)
router # [  193.229719] systemd-networkd[486]: eth1: DHCPv4 server: ACK (0x294e07b2)
```
