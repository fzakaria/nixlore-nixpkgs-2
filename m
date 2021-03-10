From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: enable login and fix journal logging
Date: Wed, 10 Mar 2021 06:08:56 +0000
Message-ID: <115615.rc591088634@nixpkgs.nixlore.dev>
In-Reply-To: <115615.rc590826367@nixpkgs.nixlore.dev>
References: <115615@nixpkgs.nixlore.dev> <115615.rc590826367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115615#discussion_r591088634
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -31,6 +31,30 @@ let
> [...]
> +          username = mkOption {
> +            type = with types; nullOr str;
> +            default = null;
> +            description = "Username for login.";
> +          };
> +
> +          passwordFile = mkOption {
> +            type = with types; nullOr str;

This file contains a password which would be stored world readable in nix store when converted to a path.
