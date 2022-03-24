From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Thu, 24 Mar 2022 18:03:46 +0000
Message-ID: <164943.rc834588479@nixpkgs.nixlore.dev>
In-Reply-To: <164943.rc833215903@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.rc833215903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r834588479
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -286,17 +291,11 @@ in rec {
>      };
>    };
>  
> -  serviceConfig = { name, config, ... }: {
> +  mkServiceConfig = path: { name, config, ... }: {
>      config = mkMerge
>        [ { # Default path for systemd services.  Should be quite minimal.

Pushed to fc91cdb5bcd909f32496c4b69347fb1bd0755a77.
