From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snipe-it: Add missing upload directories
Date: Sat, 22 Oct 2022 11:55:13 +0000
Message-ID: <187270.rc1002453165@nixpkgs.nixlore.dev>
In-Reply-To: <187270.rc960378393@nixpkgs.nixlore.dev>
References: <187270@nixpkgs.nixlore.dev> <187270.rc960378393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187270#discussion_r1002453165
X-GitHub-Login: yayayayaka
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

We symlink the public/ directory with the dataDir so this likely won't work.
