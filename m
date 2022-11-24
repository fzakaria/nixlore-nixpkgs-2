From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: Add `useRoutingFeatures` option
Date: Thu, 24 Nov 2022 18:17:59 +0000
Message-ID: <201119.rc1031761352@nixpkgs.nixlore.dev>
In-Reply-To: <201119.patch.68e514ed1cf5@nixpkgs.nixlore.dev>
References: <201119@nixpkgs.nixlore.dev> <201119.patch.68e514ed1cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201119#discussion_r1031761352
X-GitHub-Login: LunNova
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

Is this different to
```
      "net.ipv4.conf.all.forwarding" = true;
      "net.ipv6.conf.all.forwarding" = true;
```
?
