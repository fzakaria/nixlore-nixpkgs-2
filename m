From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sun, 22 Nov 2020 20:51:05 +0000
Message-ID: <89572.rc528402560@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc528354875@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc528354875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r528402560
X-GitHub-Login: rissson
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

I wasn't sure we needed them so I left them here. Will remove those.
