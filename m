From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: add option "restrictNetwork"
Date: Tue, 10 Jan 2023 05:58:03 +0000
Message-ID: <200225.c1376770782@nixpkgs.nixlore.dev>
In-Reply-To: <200225@nixpkgs.nixlore.dev>
References: <200225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200225#issuecomment-1376770782
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Idea: Create a [SLiRP](https://wiki.qemu.org/Documentation/Networking#User_Networking_.28SLIRP.29) network that subsequent VMs can join:

Node creating the network:

```
qemu-system
 ...
 -nic hubport,hubid=1,id=n1,mac=DE:AD:BE:EF:00:00
 -netdev socket,id=netsock,listen=:57300
 -netdev hubport,id=h0,hubid=1,netdev=netsock
 -netdev user,id=m1
 -netdev hubport,id=h1,hubid=1,netdev=m1
```

> This command creates a virtual hub [other VMs can connect to](https://wiki.qemu.org/Documentation/Networking#Socket).
> The option `user`, enables slirp on one of the ports.
> The other port is exported to the guest.

Nodes attaching to the network
```
qemu-system
 ...
 -nic hubport,hubid=1,id=n1,mac=DE:AD:BE:EF:00:01
 -netdev socket,id=netsock,connect=localhost:57300
 -netdev hubport,id=h0,hubid=1,netdev=netsock
```

> This command creates a virtual hub that connects to that of the first guest.
> Notice the lack of the `user`. No effort is made by QEMU to provide a usable network other than linking the port to the first guest.
