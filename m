From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Badly rendered font for gtk apps on Plasma Wayland
Date: Mon, 17 Jan 2022 17:42:48 +0000
Message-ID: <155291.c1014772774@nixpkgs.nixlore.dev>
In-Reply-To: <155291@nixpkgs.nixlore.dev>
References: <155291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155291#issuecomment-1014772774
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One difference between X and Wayland is that GTK only uses GSettings instead of XSettings on Wayland. You can see what Plasma set for the `gsettings-desktop-schemas` schemas using:

`nix-shell -I nixpkgs=channel:nixos-unstable -p gnome.dconf-editor --run 'dconf-editor /org/gnome/desktop/interface'`
