From: "b3nj5m1n" <b3nj5m1n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swww: init at 0.7.3
Date: Wed, 26 Apr 2023 16:02:58 +0000
Message-ID: <227917.c1523673153@nixpkgs.nixlore.dev>
In-Reply-To: <227917@nixpkgs.nixlore.dev>
References: <227917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227917#issuecomment-1523673153
X-GitHub-Login: b3nj5m1n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This module is for the swww daemon, while actually setting a wallpaper is handled by a client. (The client would be the `swww` binary, `swww init` actually calls the `swww-daemon` binary)

AFAIK, there's currently no option to specify an image on startup, and during all other calls you'll probably want to take advantage of swww's features, like transitions, which would add a lot of complexity to the module. (I've implemented a mechanism for changing wallpapers based on time of day in my personal config, so look [here](https://github.com/b3nj5m1n/dotfiles/blob/1da98eb2745ea4b0e4b789c38a037080bbf8347f/nix/modules/nixos/dynamic-wallpaper.nix) if you're interested)

I'd definitely be open to trying to implement some way of setting a default image on startup (`ExecStartPost` should work), but I think it would probably make more sense to implement that upstream instead of doing it through the systemd services.

Tldr: people who use swww probably set their wallpapers through scripts anyway; adding an option for setting the initial wallpaper may be a good idea, but it would probably be best to implement that as an option upstream.
I think our options are probably either merging this without such an option or implementing it in the systemd service and possibly changing it later, should swww get support for specifying this while starting the daemon.
