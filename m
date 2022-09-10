From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Sat, 10 Sep 2022 08:05:40 +0000
Message-ID: <187639.rc967617275@nixpkgs.nixlore.dev>
In-Reply-To: <187639@nixpkgs.nixlore.dev>
References: <187639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187639#discussion_r967617275
X-GitHub-Login: rnhmjoj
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

I've noticed a number of potential quoting issues around this module (here, line 406, 429, 430, 452, ...)
Can you run the resulting scripts through shellscript and fix them?
