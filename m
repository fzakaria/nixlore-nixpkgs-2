From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sun, 22 Nov 2020 15:57:17 +0000
Message-ID: <89572.rc528354875@nixpkgs.nixlore.dev>
In-Reply-To: <89572.patch.52f673320339@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.patch.52f673320339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r528354875
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -106,62 +88,150 @@ in
> [...]
> +      networkmanager.dns = "unbound";
> +    };
> 
>      environment.etc."unbound/unbound.conf".source = confFile;
> 
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.stateDir}' 0755 ${cfg.user} nogroup - -"
> +      "d '${cfg.stateDir}/dev' 0755 ${cfg.user} nogroup - -"

Why do we suddenly need these again? In my previous PR to unbound I made sure that all of that comes from the systemd unit. There is no need to create them.
