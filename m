From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbd: add nbd service and test
Date: Mon, 07 Mar 2022 22:17:28 +0000
Message-ID: <163009.rc821150607@nixpkgs.nixlore.dev>
In-Reply-To: <163009.patch.252f20aaa274@nixpkgs.nixlore.dev>
References: <163009@nixpkgs.nixlore.dev> <163009.patch.252f20aaa274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163009#discussion_r821150607
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nbd.nix b/nixos/modules/services/networking/nbd.nix
> @@ -0,0 +1,87 @@
> [...]
> +          description = "Block devices to make available over the network.";
> +          default = { };
> +          type = with types; attrsOf
> +            (submodule {
> +              options = {
> +                device = mkOption {
> +                  type = types.str;
> +                  description = "Block device to export.";

it'd be nice to note here that plain files are also allowed
