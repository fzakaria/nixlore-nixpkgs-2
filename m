From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mat2: init at 0.12.0
Date: Fri, 12 Mar 2021 21:18:27 +0000
Message-ID: <116005.c797761064@nixpkgs.nixlore.dev>
In-Reply-To: <116005@nixpkgs.nixlore.dev>
References: <116005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116005#issuecomment-797761064
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, You need `NAUTILUS_EXTENSION_DIR` environment variable set up for Nautilus to find `nautilus-python`. GNOME NixOS module sets that variable in a way that finds extensions added to `environment.systemPackages`:

https://github.com/NixOS/nixpkgs/blob/e5deabe68b7f85467d2f8519efe1daabbd9a86b5/nixos/modules/services/x11/desktop-managers/gnome3.nix#L448

Then you also need to install the python scripts to a directory accessible from `$XDG_DATA_DIRS`, again `environment.systemPackages` will work:

https://github.com/NixOS/nixpkgs/blob/e5deabe68b7f85467d2f8519efe1daabbd9a86b5/nixos/modules/services/x11/desktop-managers/gnome3.nix#L453-L455

But if you have `~/.nix-profile/share` in `XDG_DATA_DIRS`, `nix-env` should work as well.

Nautilus, Gdk and Gtk typelibs should be inherited from Nautilus so no need to add these dependencies but libmat2 might be problematic. If `nautilus-python` imports the script, you might need wrapPython:

https://github.com/NixOS/nixpkgs/blob/e5deabe68b7f85467d2f8519efe1daabbd9a86b5/pkgs/development/interpreters/python/wrap-python.nix
