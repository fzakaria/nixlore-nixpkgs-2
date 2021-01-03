From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.loader.grub: add extraInstallCommands option
Date: Sun, 03 Jan 2021 01:59:03 +0000
Message-ID: <108242.rc550943873@nixpkgs.nixlore.dev>
In-Reply-To: <108242.patch.771ba47d564b@nixpkgs.nixlore.dev>
References: <108242@nixpkgs.nixlore.dev> <108242.patch.771ba47d564b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108242#discussion_r550943873
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -327,6 +327,27 @@ in
> [...]
>  
> +      extraInstallCommands = mkOption {
> +        default = "";
> +        example = literalExample ''
> +          # the example below generates detached signatures that GRUB can verify
> +          # https://www.gnu.org/software/grub/manual/grub/grub.html#Using-digital-signatures
> +          ''${pkgs.findutils}/bin/find /boot -not -path "/boot/efi/*" -type f -name '*.sig' -delete
> +          mkdir gpgtmp

This literal script might better use a temporary directory (maybe `mktemp -d`) so there is no risk of it leaving the directory if a power outage happens during its execution.
