From: "hax404" <hax404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: Bind to localhost by default
Date: Sun, 28 Aug 2022 17:42:00 +0000
Message-ID: <188644.rc956760378@nixpkgs.nixlore.dev>
In-Reply-To: <188644.patch.080757c6c53d@nixpkgs.nixlore.dev>
References: <188644@nixpkgs.nixlore.dev> <188644.patch.080757c6c53d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188644#discussion_r956760378
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -59,7 +59,13 @@ in {
>  
>      config = mkOption {
>        type = attrsOf (nullOr (oneOf [ bool int str ]));
> -      default = {};
> +      default = {
> +        config = {
> +          # Default to localhost, see e.g.: https://github.com/NixOS/nixpkgs/issues/100192
> +          ROCKET_ADDRESS = "127.0.0.1";

I suggest to bind on IPv6 `::1`.
