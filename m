From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: Allow running multiple netbird networks in parallel
Date: Tue, 23 Jan 2024 17:03:17 +0000
Message-ID: <246055.rc1463636807@nixpkgs.nixlore.dev>
In-Reply-To: <246055.patch.c2d822e6b02a@nixpkgs.nixlore.dev>
References: <246055@nixpkgs.nixlore.dev> <246055.patch.c2d822e6b02a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246055#discussion_r1463636807
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,60 +1,169 @@
> [...]
>      package = mkPackageOption pkgs "netbird" { };
> -  };
> -
> -  config = mkIf cfg.enable {
> -    boot.extraModulePackages = optional (versionOlder kernel.kernel.version "5.6") kernel.wireguard;
>  
> -    environment.systemPackages = [ cfg.package ];
> +    tunnels = mkOption {

This probably needs a release note.
Also it's not clear how to actually use this option, what arguments should be passed to `netbird up`? Is `services.netbird.enabled` should be set? This kind of stuff deserves a documentation in `meta.doc`
