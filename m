From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shotcut: GLib-GIO-ERROR: Settings schema 'org.gtk.Settings.ColorChooser' is not installed
Date: Wed, 27 Nov 2024 18:20:17 +0000
Message-ID: <154150.c2504538852@nixpkgs.nixlore.dev>
In-Reply-To: <154150@nixpkgs.nixlore.dev>
References: <154150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154150#issuecomment-2504538852
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this still an issue? I couldn't reproduce it with `env -i HOME="$HOME" DISPLAY="$DISPLAY" WAYLAND_DISPLAY="$WAYLAND_DISPLAY" XDG_RUNTIME_DIR="$XDG_RUNTIME_DIR" QT_QPA_PLATFORM="xcb" ./result/bin/shotcut`

If it still is in then add `--prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/"` 
to https://github.com/NixOS/nixpkgs/blob/a3a67865fbbd5309e4f90d48b68a05da26434e18/pkgs/by-name/sh/shotcut/package.nix#L60
