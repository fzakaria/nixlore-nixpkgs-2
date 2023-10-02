From: "acarrico" <acarrico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome keyboard selection misses "English (intl., with AltGr dead keys)"
Date: Mon, 02 Oct 2023 14:26:18 +0000
Message-ID: <253474.c1743122079@nixpkgs.nixlore.dev>
In-Reply-To: <253474@nixpkgs.nixlore.dev>
References: <253474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253474#issuecomment-1743122079
X-GitHub-Login: acarrico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rck, thanks for the tip. This issue might be worth keeping open or alerting whoever makes the installer.

In these live images:
  nixos-gnome-22.11.1315.6a0d2701705-x86_64-linux.iso
  nixos-gnome-23.05.3759.261abe8a44a7-x86_64-linux.iso

22.11 works fine, but there is only one English (United States) variant listed in 23.05. Specifically, in "Gnome settings->Keyboard->Input Sources->"+"->Add an Input Source->English(United States)" only one variant is listed, "English (US)". All the normal variants seem to be missing.

I used @rck's  dconf-editor trick to set org.gnome.desktop.input-sources.sources to ```[('xkb', 'us') ('xkb' 'us+dvorak')]``` , then both input sources work. ```$ nix-shell -p gnome.dconf-editor``` makes dconf-editor available.
