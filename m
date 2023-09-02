From: "nalves599" <nalves599@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pixiecore: fix port 4011 from tcp to udp
Date: Sat, 02 Sep 2023 00:46:46 +0000
Message-ID: <252117.c1703592689@nixpkgs.nixlore.dev>
In-Reply-To: <252117@nixpkgs.nixlore.dev>
References: <252117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252117#issuecomment-1703592689
X-GitHub-Login: nalves599
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I typed incorrectly the issue number on my comment but I have already corrected it sorry.

What I'm trying to fix is to allow PXE boot with `networking.firewall.enable = true;` and `services.pixiecore.openFirewall = true;`.

As mentioned in [this document](https://github.com/danderson/netboot/blob/main/pixiecore/README.booting.md):
> Once the UEFI client has configured its network, it will then send a DHCPREQUEST packet to port 4011 of our ProxyDHCP server. 

And DHCPREQUEST is a broadcast message that uses UDP protocol.

Reference:
- https://en.wikipedia.org/wiki/Dynamic_Host_Configuration_Protocol#Request
- https://nixos.wiki/wiki/Netboot
