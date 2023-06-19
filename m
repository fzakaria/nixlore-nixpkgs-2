From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Mon, 19 Jun 2023 06:17:58 +0000
Message-ID: <234615.rc1233572726@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1227436606@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1227436606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1233572726
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -1,55 +1,174 @@
> [...]
> +                    options = {
> +                      keyfiles = lib.mkOption {
> +                        type = with lib.types; listOf (oneOf [ path package ]);
> +                        default = [ ];
> +                        description = lib.mdDoc "A list of dconf keyfiles.";
> +                      };
> +                      settings = lib.mkOption {
> +                        type = lib.types.attrs;

I'm not sure if I understand you correctly. Here is an example:

```
$ dconf dump /org/gnome/settings-daemon/plugins/
...
[media-keys]
...
custom-keybindings=['/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/']
...

[media-keys/custom-keybindings/custom0]
...
```

In this case we can't use

```nix
org.gnome.settings-daemon.plugins.media-keys.custom-keybindings = [ "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/" ];
org.gnome.settings-daemon.plugins.media-keys.custom-keybindings.custom0 = { ... };
```

but we can use

```nix
org.gnome.settings-daemon.plugins.media-keys.custom-keybindings = [ "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/" ];
org.gnome.settings-daemon.plugins.media-keys."custom-keybindings/custom0" = { ... };
```

instead. And if you want you can always use the `"path/to/the/directory"` format.
