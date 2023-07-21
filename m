From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarsnap: add package option
Date: Fri, 21 Jul 2023 07:14:54 +0000
Message-ID: <244467.rc1270307506@nixpkgs.nixlore.dev>
In-Reply-To: <244467.rc1269601863@nixpkgs.nixlore.dev>
References: <244467@nixpkgs.nixlore.dev> <244467.rc1269601863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244467#discussion_r1270307506
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/tarsnap.nix b/nixos/modules/services/backup/tarsnap.nix
> @@ -318,7 +325,7 @@ in
>          '';
>  
>          script = let
> -          tarsnap = ''tarsnap --configfile "/etc/tarsnap/${name}.conf"'';
> +          tarsnap = ''${gcfg.package}/bin/tarsnap --configfile "/etc/tarsnap/${name}.conf"'';

also added meta.mainProgram to the tarsnap package
