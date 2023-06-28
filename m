From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Wed, 28 Jun 2023 17:27:45 +0000
Message-ID: <231951.rc1245546282@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1245546282
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -66,6 +66,30 @@ let
> [...]
> +
> +  finalLanzabooteBuilder = pkgs.writeShellScript "install-lanzaboote.sh" ''
> +    ${cfg.secureBoot.package}/bin/lzbt install \
> +      --systemd ${config.systemd.package} \
> +      --systemd-boot-loader-config ${loaderConfigFile} \
> +      --public-key ${cfg.secureBoot.publicKeyFile} \
> +      --private-key ${cfg.secureBoot.privateKeyFile} \
> +      --configuration-limit ${toString (if cfg.configurationLimit == null then 0 else cfg.configurationLimit)} \

Would it be possible to add a apply to set configurationLimit to 0 if it is null or remove null altogether instead?
