From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Wed, 13 Jan 2021 04:06:25 +0000
Message-ID: <105739.rc556249764@nixpkgs.nixlore.dev>
In-Reply-To: <105739.rc545487995@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev> <105739.rc545487995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#discussion_r556249764
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -0,0 +1,74 @@
> [...]
> +  ##### implementation
> +  config = mkIf cfg.enable {
> +    environment = {
> +      etc."nomad.json".source = format.generate "nomad.json" cfg.settings;
> +      systemPackages = [ cfg.package ];
> +    };
> +
> +    systemd.services.nomad = {

> If the nomad service is running in client mode, then `iproute`, `iptables` and `coreutils` are necessary

I've added this.

> How about a config option `extraPackages`

I've added this.
