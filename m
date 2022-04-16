From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xournalpp crashes complaining on missing icons
Date: Sat, 16 Apr 2022 04:28:28 +0000
Message-ID: <163107.c1100566253@nixpkgs.nixlore.dev>
In-Reply-To: <163107@nixpkgs.nixlore.dev>
References: <163107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163107#issuecomment-1100566253
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce with `env XDG_DATA_DIRS= $(nix-build -A xournalpp)/bin/xournalpp`, works with `env XDG_DATA_DIRS=$(nix-build -A gnome.adwaita-icon-theme)/share $(nix-build -A xournalpp)/bin/xournalpp`.

But GTK should fallback to its built-in `image-missing`, not sure why it fails:

https://gitlab.gnome.org/GNOME/gtk/-/blob/a47f81804deb6f2d6dbfcac29b44f77ea17186f4/gtk/gtkiconhelper.c#L487-492
