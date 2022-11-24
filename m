From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: Add `useRoutingFeatures` option
Date: Thu, 24 Nov 2022 23:15:03 +0000
Message-ID: <201119.rc1031905389@nixpkgs.nixlore.dev>
In-Reply-To: <201119.rc1031761352@nixpkgs.nixlore.dev>
References: <201119@nixpkgs.nixlore.dev> <201119.rc1031761352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201119#discussion_r1031905389
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -75,6 +81,13 @@ in {
>        stopIfChanged = false;
>      };
>  
> +    boot.kernel.sysctl = mkIf (cfg.useRoutingFeatures == "server" || cfg.useRoutingFeatures == "both") {
> +      "net.ipv4.ip_forward" = true;

I took it from here: https://tailscale.com/kb/1019/subnets/#enable-ip-forwarding

From the [kernel documentation](https://www.kernel.org/doc/Documentation/networking/ip-sysctl.txt):

```
ip_forward - BOOLEAN
	0 - disabled (default)
	not 0 - enabled

	Forward Packets between interfaces.

	This variable is special, its change resets all configuration
	parameters to their default state (RFC1122 for hosts, RFC1812
	for routers)
```

```
/proc/sys/net/ipv4/* Variables:
forwarding - BOOLEAN
	Enable IP forwarding on this interface.  This controls whether packets
	received _on_ this interface can be forwarded.
```

I think the main difference is whether it resets all configuration parameters to their default state. I'll test if `net.ipv4.conf.all.forwarding` works with Tailscale.
