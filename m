From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add openFirewall option
Date: Wed, 23 Mar 2022 01:21:01 +0000
Message-ID: <165310.rc832756617@nixpkgs.nixlore.dev>
In-Reply-To: <165310.patch.07d5aafcf26c@nixpkgs.nixlore.dev>
References: <165310@nixpkgs.nixlore.dev> <165310.patch.07d5aafcf26c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165310#discussion_r832756617
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -31,6 +38,13 @@ in {
>  
>    config = mkIf cfg.enable {
>      environment.systemPackages = [ cfg.package ]; # for the CLI
> +    networking.firewall = mkIf cfg.openFirewall {
> +      trustedInterfaces = if cfg.interfaceName != "userspace-networking" then

Let us have one less `if .. then .. else ..`:
```suggestion
      trustedInterfaces = optional (cfg.interfaceName != "userspace-networking") cfg.interfaceName
```
