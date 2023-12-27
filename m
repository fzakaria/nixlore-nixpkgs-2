From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flood-for-transmission: init at 2023-11-17T12-46-13
Date: Wed, 27 Dec 2023 07:40:46 +0000
Message-ID: <241247.rc1436814415@nixpkgs.nixlore.dev>
In-Reply-To: <241247.patch.9f32ad8ff84e@nixpkgs.nixlore.dev>
References: <241247@nixpkgs.nixlore.dev> <241247.patch.9f32ad8ff84e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241247#discussion_r1436814415
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -492,6 +503,10 @@ in
>          # https://gitlab.com/apparmor/apparmor/-/wikis/AppArmorStacking#seccomp-and-no_new_privs
>          px ${cfg.settings.script-torrent-done-filename} -> &@{dirs},
>        ''}
> +
> +      ${optionalString (cfg.webHome != null) ''
> +        r ${cfg.webHome}/**,
> +      ''}

This is great. Regarding the `extraAppArmorPaths` option added in https://github.com/NixOS/nixpkgs/pull/259663 , I'm not familiar with using AppArmor, so I'll ask: In general with transmission, if these AppArmor paths are considered only when the daemon runs - in the NixOS service, perhaps we should add an `extraAppArmorPaths` option to the NixOS service instead of the package?

The guiding principle is that overriding a package is more expensive in terms of building resources in comparison to changing options in the service. If the above suggestion would be acceptable for you, I'd also revert 71ab0b6c1c94fdc5d702bbe401bbf841f0d2257b in the same commit.
