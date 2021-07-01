From: "curbengh" <curbengh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflared: init
Date: Thu, 01 Jul 2021 12:29:00 +0000
Message-ID: <123432.rc662245054@nixpkgs.nixlore.dev>
In-Reply-To: <123432.rc640619433@nixpkgs.nixlore.dev>
References: <123432@nixpkgs.nixlore.dev> <123432.rc640619433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123432#discussion_r662245054
X-GitHub-Login: curbengh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
> @@ -0,0 +1,95 @@
> [...]
> +      '';
> +      type = types.attrsOf (types.submodule ({ name, ... }: {
> +        options = {
> +          tunnel = mkOption {
> +            type = with types; nullOr str;
> +            default = null;
> +            description = ''
> +              Tunnel ID

"Tunnel ID" is half-correct, you can specify a name too. Suggest "Tunnel ID or name."
https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/configuration/config
