From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Sun, 23 Jul 2023 21:52:00 +0000
Message-ID: <231951.rc1271562645@nixpkgs.nixlore.dev>
In-Reply-To: <231951.rc1271560175@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.rc1271560175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1271562645
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -66,6 +68,30 @@ let
> [...]
> +    ${cfg.secureBoot.package}/bin/lzbt install \
> +      --systemd ${config.systemd.package} \
> +      --systemd-boot-loader-config ${loaderConfigFile} \
> +      --public-key ${cfg.secureBoot.publicKeyFile} \
> +      --private-key ${cfg.secureBoot.privateKeyFile} \
> +      --configuration-limit ${toString (if cfg.configurationLimit == null then 0 else cfg.configurationLimit)} \
> +      ${efi.efiSysMountPoint} \
> +      /nix/var/nix/profiles/system-*-link

cc @nikstur who wrote this code originally.

More specifically, we had harder problems like https://github.com/nix-community/lanzaboote/issues/135 too.

Anyway, 

> It kinda seems like managing the limit on the number of profiles should be something that nixos-rebuild does, instead of the bootloader installers. Perhaps there should be an extension/companion to bootspec where the various installers update a JSON manifest on the boot partition, to indicate what they've installed?

Potentially. This should be brought to the next Bootspec v2 discussion.
