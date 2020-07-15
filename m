From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: added navidrome module
Date: Wed, 15 Jul 2020 07:05:26 +0000
Message-ID: <92621.rc454836599@nixpkgs.nixlore.dev>
In-Reply-To: <92621.rc454188170@nixpkgs.nixlore.dev>
References: <92621@nixpkgs.nixlore.dev> <92621.rc454188170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92621#discussion_r454836599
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

> could you provide an example on how you intend to edit the code?

Sure, I meant something like this:

```nix
{
  config = mkIf cfg.enable {

    environment.etc."navidrome/settings.json".text = 
      builtins.toJSON cfg.settings;

    services.navidrome.settings = {
      DataFolder = dataFolder;
      ConfigFile = configFile;
    } // optionalAttrs (hasAttrByPath ["Port"] cfg.settings) {
      Port = builtins.toString cfg.settings.Port;
    };

  };

}
```

> moreover an user reading the documentation has no idea that such an option exists.

Well, to change `navidrome.settings` they are supposed to read the documentation you linked anyway, no?
