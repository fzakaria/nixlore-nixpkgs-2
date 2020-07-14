From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: added navidrome module
Date: Tue, 14 Jul 2020 08:23:07 +0000
Message-ID: <92621.rc454188170@nixpkgs.nixlore.dev>
In-Reply-To: <92621.patch.fa452a0e58ac@nixpkgs.nixlore.dev>
References: <92621@nixpkgs.nixlore.dev> <92621.patch.fa452a0e58ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92621#discussion_r454188170
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/navidrome.nix b/nixos/modules/services/misc/navidrome.nix
> @@ -0,0 +1,116 @@
> [...]
> +  config = mkIf cfg.enable {
> +
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.settings.MusicFolder}' '${cfg.musicFolderPermissions}' '${cfg.user}' '${cfg.group}' - -"
> +    ];
> +
> +    environment.etc."navidrome/settings.json".text = builtins.toJSON (cfg.settings // {
> +      # These settings are always overwritten by NixOS i.e. they are not settable

A better idea to set these settings would be using `services.navidrome.settings` itself.
I'm not sure but I think that it would also give an error in case a user tries to change `settings.DataFolder` directly, because the option is already defined in this module (it still can be done but requires `lib.mkForce`).
