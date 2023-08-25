From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odoo: 15.20230317 -> 16.20230722
Date: Fri, 25 Aug 2023 19:32:05 +0000
Message-ID: <251412.rc1306077706@nixpkgs.nixlore.dev>
In-Reply-To: <251412.patch.19d745412302@nixpkgs.nixlore.dev>
References: <251412@nixpkgs.nixlore.dev> <251412.patch.19d745412302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251412#discussion_r1306077706
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/finance/odoo.nix b/nixos/modules/services/finance/odoo.nix
> @@ -112,11 +118,11 @@ in
>      services.postgresql = {
>        enable = true;
>  
> +      ensureDatabases = [ "odoo" ];
>        ensureUsers = [{
>          name = "odoo";
> -        ensurePermissions = { "DATABASE odoo" = "ALL PRIVILEGES"; };
> +        ensurePermissions."DATABASE odoo" = "ALL PRIVILEGES";

I don't think these formatting changes are necessary. Or at least add them and any other non-critical module changes in a separate commit
