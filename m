From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireplumber completely broke audio and video playback
Date: Wed, 09 Mar 2022 00:30:57 +0000
Message-ID: <163066.c1062429079@nixpkgs.nixlore.dev>
In-Reply-To: <163066@nixpkgs.nixlore.dev>
References: <163066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163066#issuecomment-1062429079
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've backtraced this and `services.pipewire.enable = true` is set by `services.gnome.gnome-remote-desktop.enable = true`, which is in turn enabled by default on Gnome (nixos/modules/services/x11/desktop-managers/gnome.nix:411). It might be worth to open an issue for that.
