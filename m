From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: added navidrome module
Date: Sun, 19 Jul 2020 12:55:15 +0000
Message-ID: <92621.rc456905611@nixpkgs.nixlore.dev>
In-Reply-To: <92621.rc454188170@nixpkgs.nixlore.dev>
References: <92621@nixpkgs.nixlore.dev> <92621.rc454188170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92621#discussion_r456905611
X-GitHub-Login: aciceri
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

> Well, to change `navidrome.settings` they are supposed to read the documentation you linked anyway, no?

Oh. yes, you're right, I thought you meant the NixOS docs, not the navidrome one.
```nix 
optionalAttrs (hasAttrByPath ["Port"] cfg.settings) {
      Port = builtins.toString cfg.settings.Port;
}
```

I cannot build this:
```
error: infinite recursion encountered, at /path/to/.../nixpkgs/lib/modules.nix:383:9
(use '--show-trace' to show detailed location information)
```
Any suggestion?
