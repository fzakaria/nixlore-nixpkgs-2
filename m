From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/system/boot/networkd: enable socket activation
Date: Thu, 28 May 2020 09:09:55 +0000
Message-ID: <89064.rc431692441@nixpkgs.nixlore.dev>
In-Reply-To: <89064.patch.55c09a884adc@nixpkgs.nixlore.dev>
References: <89064@nixpkgs.nixlore.dev> <89064.patch.55c09a884adc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89064#discussion_r431692441
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -501,6 +501,38 @@ systemd.services.nginx.serviceConfig.ReadWritePaths = [ "/var/www" ];
> [...]
> +    <para>
> +     With this release <literal>systemd-networkd</literal> (when enabled through <xref linkend="opt-networking.useNetworkd"/>)
> +     has it's netlink socket created through a <literal>systemd.socket</literal> unit. This gives us control over
> +     socket buffer sizes and other parameters. For larger setups where networkd has to create a lot of (soft) devices
> +     the default buffer size (currently 128MB) is not enough.
> +    </para>
> +    <para>
> +     On a machine with &gt;100 soft interfaces (e.g., wireguard tunnels, VLANs, …), that all have to

```suggestion
     On a machine with &gt;100 virtual interfaces (e.g., wireguard tunnels, VLANs, …), that all have to
```

same goes for the commit msg.
