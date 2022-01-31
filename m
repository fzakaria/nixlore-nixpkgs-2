From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus-python not loading python-extension
Date: Mon, 31 Jan 2022 10:17:53 +0000
Message-ID: <126074.c1025579974@nixpkgs.nixlore.dev>
In-Reply-To: <126074@nixpkgs.nixlore.dev>
References: <126074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126074#issuecomment-1025579974
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`NAUTILUS_EXTENSION_DIR` can only contain a single directory. And that should be `/run/current-system/sw/lib/nautilus/extensions-3.0`, where all the Nautilus extensions are symlinked thanks to `environment.systemPackages`:

https://github.com/NixOS/nixpkgs/blob/bc97152537801d20561749f5cfa033de4632d80e/nixos/modules/services/x11/desktop-managers/gnome.nix#L556

`XDG_DATA_DIRS` should contain `/run/current-system/sw/share` on NixOS by default (note that it only contains the `share/` directory. If you do not use GNOME, you might also need [`environment.pathsToLink`](https://github.com/NixOS/nixpkgs/blob/bc97152537801d20561749f5cfa033de4632d80e/nixos/modules/services/x11/desktop-managers/gnome.nix#L561-L563) so that `environment.systemPackages` creates a symlink.

But yeah, something like the following should work:

```bash
env "NAUTILUS_EXTENSION_DIR=$(nix-build -A gnome.nautilus-python --no-out-link)/lib/nautilus/extensions-3.0" "XDG_DATA_DIRS=$(nix-build -A mat2 --no-out-link)/share:$XDG_DATA_DIRS" nautilus
```
