From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Cannot Launch Orca Configuration
Date: Sun, 27 Mar 2022 22:05:22 +0000
Message-ID: <165987.c1080028381@nixpkgs.nixlore.dev>
In-Reply-To: <165987@nixpkgs.nixlore.dev>
References: <165987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165987#issuecomment-1080028381
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most GNOME apps require `programs.dconf.enable = true;` (The `ca.desrt.dconf` service is used for configuration.)

Though the error message seems to come from KDE:

https://github.com/KDE/plasma-desktop/blob/42480e30a63130e9cc6a7835d697d46342918672/kcms/access/kcmaccess.cpp#L182

So it needs to be [wrapped](https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-packaging) to have access to `org.gnome.desktop.a11y.applications` GSettings schema from `gsettings-desktop-schemas` package in `XDG_DATA_DIRS` and `gsettings` program from `glib` on `PATH`.
