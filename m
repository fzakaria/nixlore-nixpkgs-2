From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarsnap: add package option
Date: Thu, 20 Jul 2023 15:06:56 +0000
Message-ID: <244467.rc1269601962@nixpkgs.nixlore.dev>
In-Reply-To: <244467.patch.a936b9edec45@nixpkgs.nixlore.dev>
References: <244467@nixpkgs.nixlore.dev> <244467.patch.a936b9edec45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244467#discussion_r1269601962
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/tarsnap.nix b/nixos/modules/services/backup/tarsnap.nix
> @@ -355,10 +362,10 @@ in
> [...]
>          requires    = [ "network-online.target" ];
>  
> -        path = with pkgs; [ iputils tarsnap util-linux ];
> +        path = with pkgs; [ iputils gcfg.package util-linux ];
>  
>          script = let
> -          tarsnap = ''tarsnap --configfile "/etc/tarsnap/${name}.conf"'';
> +          tarsnap = ''${gcfg.package}/bin/tarsnap --configfile "/etc/tarsnap/${name}.conf"'';

same here
