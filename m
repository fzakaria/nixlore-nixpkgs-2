From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus: 1.5.24 -> 1.5.26
Date: Mon, 14 Mar 2022 14:11:52 +0000
Message-ID: <164105.c1066842665@nixpkgs.nixlore.dev>
In-Reply-To: <164105@nixpkgs.nixlore.dev>
References: <164105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164105#issuecomment-1066842665
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying `env GTK_PATH=$(nix-build -A ibus)/lib/gtk-4.0 $(nix-build -A gnome-text-editor)/bin/gnome-text-editor` in this branch works for me (with Japanase (mozc) & ctrl-shift-e in Czech). And it does not work without the GTK_PATH. The only difference I noticed comparing it with `gedit` (GTK 3) is that the emoji character chooser is placed onto a wrong screen with GTK 4.

So it should be as simple as adding the `ibus` package to `systemPackages`, ensuring `lib/gtk-4.0` is in `pathsToLink`, and adding that to https://github.com/NixOS/nixpkgs/blob/aee602ac0ee907c7b7d0a15c815b29d098a0bbd7/nixos/modules/programs/environment.nix#L43.
