From: "clhodapp" <clhodapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Sun, 23 Jul 2023 21:51:58 +0000
Message-ID: <231951.rc1271562625@nixpkgs.nixlore.dev>
In-Reply-To: <231951.rc1271560175@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.rc1271560175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1271562625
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

Alternately, if it _is_ the right thing for the bootloader backends to manage this, it seems like each one should get passed a properly-lengthed list of profile toplevels (instead of just passing the latest one).
