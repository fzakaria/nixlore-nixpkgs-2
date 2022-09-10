From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Sat, 10 Sep 2022 12:15:08 +0000
Message-ID: <187639.rc967643132@nixpkgs.nixlore.dev>
In-Reply-To: <187639.rc967617275@nixpkgs.nixlore.dev>
References: <187639@nixpkgs.nixlore.dev> <187639.rc967617275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187639#discussion_r967643132
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -368,11 +391,27 @@ let format' = format; in let
>      diskImage=$out/${filename}
>    '';
>  
> +  createEFIVars = ''
> +    efiVars=$out/efi-vars.fd
> +    cp ${efiVariables} $efiVars

Of course. :)
