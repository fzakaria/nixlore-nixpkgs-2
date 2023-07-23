From: "clhodapp" <clhodapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Sun, 23 Jul 2023 21:29:22 +0000
Message-ID: <231951.rc1271560175@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1271560175
X-GitHub-Login: clhodapp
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

I believe that the bootloader installer gets passed the toplevel of the current profile as an argument, so this seems weird. You can see the place where it seems to get passed here: https://github.com/NixOS/nixpkgs/blob/aa958deeb9542b516db9f71129fa166f208cb604/nixos/modules/system/activation/switch-to-configuration.pl#L101C12-L101C44

I know it's a super-edge-case for them to differ, but who's to say that system profiles really match the path-pattern that you gave?

It kinda seems like managing the limit on the number of profiles should be something that `nixos-rebuild` does, instead of the bootloader installers. Perhaps there should be an extension/companion to bootspec where the various installers update a JSON manifest on the boot partition, to indicate what they've installed?
