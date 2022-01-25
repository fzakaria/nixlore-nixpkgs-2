From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot see iptables masquerade rule set by systemd since 21.11
Date: Tue, 25 Jan 2022 00:50:10 +0000
Message-ID: <156041.c1020697871@nixpkgs.nixlore.dev>
In-Reply-To: <156041@nixpkgs.nixlore.dev>
References: <156041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156041#issuecomment-1020697871
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this is due to systemd since v248 preferring to use nftables if available, see https://github.com/systemd/systemd/blob/5efbd0bf897a990ebe43d7dc69141d87c404ac9a/src/shared/firewall-util.c#L29-L36. Systemd does not use the iptables binaries and but a separate library that creates iptables rules directly without translation to nft by iptables-nft.

So even without #81172 using the legacy iptables tools, these rules in nftables by networkd would not be visible. Other services that need to add firewall rules like libvirtd, docker or podman are likely getting proper nftables support soon and users still using iptables will run into the same issues.

Since we are not the only distribution dealing with this, this should either be solved in systemd (can rules be generated that are compatible to and can be parsed by iptables-nft?) or in iptables-nft by displaying a warning that other nftables rules are active.

The only related problem remaining in NixOS is that since our `networking.firewall` module is heavily based around iptables, our users assume NixOS is using iptables when in fact it is using nftables with iptables compatibility.

cc @flokli @Mic92 @misuzu
