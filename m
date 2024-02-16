From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/netboot: repair testing
Date: Fri, 16 Feb 2024 23:54:02 +0000
Message-ID: <228346.rc1493083733@nixpkgs.nixlore.dev>
In-Reply-To: <228346.patch.95582ade4c1c@nixpkgs.nixlore.dev>
References: <228346@nixpkgs.nixlore.dev> <228346.patch.95582ade4c1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228346#discussion_r1493083733
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
> @@ -41,6 +41,34 @@ with lib;
>      environment.systemPackages = [ pkgs.grub2_efi ]
>        ++ (lib.optionals (pkgs.stdenv.hostPlatform.system != "aarch64-linux") [pkgs.grub2 pkgs.syslinux]);
>  
> +    # We only want to set those options in the context of
> +    # the QEMU infrastructure.
> +    virtualisation = lib.optionalAttrs (options ? virtualisation.directBoot) {

I don't really understand why we need to set this here. If this needs to be re-usable between tests it should be a fixure in tests/common IMO
