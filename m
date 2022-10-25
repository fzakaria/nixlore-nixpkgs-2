From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.nautilus: use the gtk4 FileChooser settings schema (fixes crash-on-start)
Date: Tue, 25 Oct 2022 15:33:10 +0000
Message-ID: <195985.c1290755831@nixpkgs.nixlore.dev>
In-Reply-To: <195985@nixpkgs.nixlore.dev>
References: <195985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195985#issuecomment-1290755831
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gvolpe It was tested in GNOME Shell so the environment accidentally contains GTK 3 schemas, preventing this crash from being encountered.

Nautilus 43 switched to libadwaita so the expected way to switch to dark theme is using `nix-shell -p glib gsettings-desktop-schemas --run 'XDG_DATA_DIRS=$GSETTINGS_SCHEMAS_PATH gsettings set org.gnome.desktop.interface color-scheme prefer-dark'`

I have not encountered any slowness problems.
