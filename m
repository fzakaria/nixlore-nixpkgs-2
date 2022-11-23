From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-keyring: 100%CPU since glib 2.74.1
Date: Wed, 23 Nov 2022 16:28:37 +0000
Message-ID: <201324.c1325343674@nixpkgs.nixlore.dev>
In-Reply-To: <201324@nixpkgs.nixlore.dev>
References: <201324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201324#issuecomment-1325343674
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac It is not, because `pam_gnome_keyring.so` doesn't use the commandlines in `$out/etc/xdg/autostart/* $out/share/dbus-1/services/*` that are patched in `gnome-keyring.nix`.

They are running the binary directly from `$PREFIX/bin/gnome-keyring-daemon`, (which is `/nix/store/…-gnome-keyring-42.1`), or use `GNOME_KEYRING_DAEMON` when it is defined.
