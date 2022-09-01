From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snipe-it: Add missing upload directories
Date: Thu, 01 Sep 2022 08:37:49 +0000
Message-ID: <187270.rc960376941@nixpkgs.nixlore.dev>
In-Reply-To: <187270.patch.8ac339533fe6@nixpkgs.nixlore.dev>
References: <187270@nixpkgs.nixlore.dev> <187270.patch.8ac339533fe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187270#discussion_r960376941
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/snipe-it.nix b/nixos/modules/services/web-apps/snipe-it.nix
> @@ -454,25 +454,43 @@ in {
>  
>            # migrate db
>            ${pkgs.php}/bin/php artisan migrate --force
> +
> +          # A placeholder file for invalid barcodes
> +          invalid_barcode_location="${cfg.dataDir}/public/uploads/barcodes/invalid_barcode.gif"
> +          [ ! -f "$invalid_barcode_location" ] \

```suggestion
          [ ! -e "$invalid_barcode_location" ] \
```
Just to be safe to not overwrite symlinks
