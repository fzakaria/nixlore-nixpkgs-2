From: "e-tho" <e-tho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `qtct` is generally poorly supported by NixOS/HM
Date: Thu, 19 Oct 2023 21:00:32 +0000
Message-ID: <260696.c1771699537@nixpkgs.nixlore.dev>
In-Reply-To: <260696@nixpkgs.nixlore.dev>
References: <260696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260696#issuecomment-1771699537
X-GitHub-Login: e-tho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I ended up just sourcing all environment variables from Home-Manager like this

Thanks for the tip, `extraSessionCommands` is not available in the Hyprland module but I did find a way to import HM-defined variables using the `env` option in the configuration file.

```
wayland.windowManager.hyprland.env = lib.mapAttrsToList (name: value: "${name},${builtins.toString value}") config.home.sessionVariables;
```

> Yes, setting the module for both Home-Manager and NixOS is ugly, but it works right now.

Indeed, setting the module for both worked, and even enabled `pinentry-qt` to use the Kvantum style correctly.
Unfortunately, the same problem occurs as with ` xdg-desktop-portal-lxqt `: the application doesn't use the icon theme set by `qt5ct`.

> Are you talking about systemd services launched by Home-Manager right?

After checking, this also affects `pinentry-qt` which is defined by the NixOS module `gnupg`.
