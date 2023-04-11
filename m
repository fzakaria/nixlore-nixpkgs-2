From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpd: warn of pending removal
Date: Tue, 11 Apr 2023 20:20:31 +0000
Message-ID: <225785.rc1163283338@nixpkgs.nixlore.dev>
In-Reply-To: <225785.patch.e3702c078896@nixpkgs.nixlore.dev>
References: <225785@nixpkgs.nixlore.dev> <225785.patch.e3702c078896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225785#discussion_r1163283338
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpd.nix b/nixos/modules/services/networking/dhcpd.nix
> @@ -218,6 +218,13 @@ in
>  
>      systemd.services = dhcpdService "4" cfg4 // dhcpdService "6" cfg6;
>  
> +    warnings = [
> +      ''
> +        The dhcpd4 and dhcpd6 modules will be removed from NixOS 23.11, because ISC DHCP reached its end of life.
> +        See https://www.isc.org/blogs/isc-dhcp-eol/ for details.
> +        Please switch to a different implementation like kea or dnsmasq.

```suggestion
        Please switch to a different implementation like kea, systemd-networkd or dnsmasq.
```

Not sure if their dhcp implementation is viable?
