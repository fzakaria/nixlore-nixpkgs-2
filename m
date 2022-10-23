From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snipe-it: Add missing upload directories
Date: Sun, 23 Oct 2022 18:47:42 +0000
Message-ID: <187270.rc1002752457@nixpkgs.nixlore.dev>
In-Reply-To: <187270.rc960378393@nixpkgs.nixlore.dev>
References: <187270@nixpkgs.nixlore.dev> <187270.rc960378393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187270#discussion_r1002752457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/snipe-it/default.nix b/pkgs/servers/web-apps/snipe-it/default.nix
> @@ -7,12 +7,19 @@ let
>      noDev = true; # Disable development dependencies
>    }).overrideAttrs (attrs : {
>      installPhase = attrs.installPhase + ''
> +      # Before symlinking the following directories, copy the invalid_barcode.gif
> +      # to a different location. The `snipe-it-setup` oneshot service will then
> +      # copy the file back during bootstrap.
> +      cp $out/public/uploads/barcodes/invalid_barcode.gif $out/

Then maybe some other directory except plain $out? $out/share/snipe-it/invalid_barcode.gif
