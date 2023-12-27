From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flood-for-transmission: init at 2023-11-17T12-46-13
Date: Wed, 27 Dec 2023 08:39:27 +0000
Message-ID: <241247.rc1436847029@nixpkgs.nixlore.dev>
In-Reply-To: <241247.rc1436814415@nixpkgs.nixlore.dev>
References: <241247@nixpkgs.nixlore.dev> <241247.rc1436814415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241247#discussion_r1436847029
X-GitHub-Login: al3xtjames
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

I added `extraAppArmorPaths` to the derivation in order to support `flood-for-transmission` with AppArmor enabled. I think it's reasonable to revert it there; I'm not sure if it's worth porting it over to the module if there's no other use for it.
