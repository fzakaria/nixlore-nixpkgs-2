From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flood-for-transmission: init at 2023-11-17T12-46-13
Date: Wed, 27 Dec 2023 09:12:45 +0000
Message-ID: <241247.rc1436867744@nixpkgs.nixlore.dev>
In-Reply-To: <241247.rc1436814415@nixpkgs.nixlore.dev>
References: <241247@nixpkgs.nixlore.dev> <241247.rc1436814415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241247#discussion_r1436867744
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

> I added `extraAppArmorPaths` to the derivation in order to support `flood-for-transmission` with AppArmor enabled. I think it's reasonable to revert it there; I'm not sure if it's worth porting it over to the module if there's no other use for it.

I think that reverting that commit in this PR, in a separate commit is most appropriate - since the `webHome` committed here is a better solution to the AppArmor issue you fixed there.

I also think that there could be other usages for additional AppArmor paths, but that could be left to another PR or for another user to find the need for it.
