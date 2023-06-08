From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixosTests: fix tests that relies on an empty rootfs using a bootloader
Date: Thu, 08 Jun 2023 14:12:12 +0000
Message-ID: <234030.rc1223102996@nixpkgs.nixlore.dev>
In-Reply-To: <234030.rc1207301896@nixpkgs.nixlore.dev>
References: <234030@nixpkgs.nixlore.dev> <234030.rc1207301896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234030#discussion_r1223102996
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/initrd-luks-empty-passphrase.nix b/nixos/tests/initrd-luks-empty-passphrase.nix
> @@ -18,6 +18,12 @@ in {
> [...]
>        useBootLoader = true;
>        useEFIBoot = true;
> +      # This requires to have access
> +      # to a host Nix store as
> +      # the new root device is /dev/vdb
> +      # an empty 512MiB drive, containing no Nix store.
> +      mountHostNixStore = true;
> +      # TODO: noNixStore = true;

Can drop it I guess
