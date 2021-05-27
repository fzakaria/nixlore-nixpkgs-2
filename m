From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman: Add docker socket support
Date: Thu, 27 May 2021 01:40:38 +0000
Message-ID: <123841.rc640229897@nixpkgs.nixlore.dev>
In-Reply-To: <123841.rc639303341@nixpkgs.nixlore.dev>
References: <123841@nixpkgs.nixlore.dev> <123841.rc639303341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123841#discussion_r640229897
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman.nix b/nixos/modules/virtualisation/podman.nix
> @@ -121,6 +121,9 @@ in
>  
>        systemd.packages = [ cfg.package ];
>  
> +      systemd.services.podman.path = [
> +        pkgs.iproute2

It's also worth noting that we want `iproute2` in `$PATH` for non-nixos root podman.
