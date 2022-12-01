From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: Add `useRoutingFeatures` option
Date: Thu, 01 Dec 2022 13:42:38 +0000
Message-ID: <201119.rc1037123185@nixpkgs.nixlore.dev>
In-Reply-To: <201119.patch.68e514ed1cf5@nixpkgs.nixlore.dev>
References: <201119@nixpkgs.nixlore.dev> <201119.patch.68e514ed1cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201119#discussion_r1037123185
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -75,6 +81,13 @@ in {
>        stopIfChanged = false;
>      };
>  
> +    boot.kernel.sysctl = mkIf (cfg.useRoutingFeatures == "server" || cfg.useRoutingFeatures == "both") {

Can you make it so the individual options are `mkDefault true` rather than `true`?
Otherwise, it would prevent fine-grained `net.ipv4.conf.$interface.forwarding = true`.

BTW, I think it would be better to have by-default fine-grained option, but I do not have enough Tailscale knowledge / context to make propositions.
