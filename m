From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networkmanager: default firewallBackend to nftables, remove firewallBackend
Date: Thu, 21 Sep 2023 13:45:36 +0000
Message-ID: <240918.rc1333085209@nixpkgs.nixlore.dev>
In-Reply-To: <240918.patch.9a85d7715274@nixpkgs.nixlore.dev>
References: <240918@nixpkgs.nixlore.dev> <240918.patch.9a85d7715274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240918#discussion_r1333085209
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -413,6 +402,9 @@ in
>        them via the DNS server in your network, or use environment.etc
>        to add a file into /etc/NetworkManager/dnsmasq.d reconfiguring hostsdir.
>      '')
> +    (mkRemovedOptionModule [ "networking" "networkmanager" "firewallBackend" ] ''
> +      This option was removed as nixos is now using iptables-nftables-compat even when using iptables, therefore Networkmanager now uses the nftables backend unconditionally.

```suggestion
      This option was removed as NixOS is now using iptables-nftables-compat even when using iptables, therefore Networkmanager now uses the nftables backend unconditionally.
```
