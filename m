From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/image: systemd-repart based GPT image builder
Date: Mon, 24 Jul 2023 23:11:43 +0000
Message-ID: <245250.rc1272843698@nixpkgs.nixlore.dev>
In-Reply-To: <245250.rc1272825929@nixpkgs.nixlore.dev>
References: <245250@nixpkgs.nixlore.dev> <245250.rc1272825929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245250#discussion_r1272843698
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/appliance-gpt-image.nix b/nixos/tests/appliance-gpt-image.nix
> @@ -0,0 +1,114 @@
> [...]
> +            let
> +              efiArch = config.nixpkgs.hostPlatform.efiArch;
> +            in
> +            {
> +              "/EFI/BOOT/BOOT${lib.toUpper efiArch}.EFI".source =
> +                "${pkgs.systemd}/lib/systemd/boot/efi/systemd-boot${efiArch}.efi";
> +
> +              "${bootLoaderConfigPath}".source = pkgs.writeText "nixos.conf" ''

A simple wrapper around a structural setting for boot loader configs would be nice. A time for this is if/when we add another abstraction for building appliances.
