From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop (electron) audio not working with PipeWire
Date: Tue, 22 Feb 2022 22:43:04 +0000
Message-ID: <146887.c1048281803@nixpkgs.nixlore.dev>
In-Reply-To: <146887@nixpkgs.nixlore.dev>
References: <146887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146887#issuecomment-1048281803
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing to see there except indeed no signal/electron in pw-top, meaning it does not have an open connection to pipewire at all. I think your best bet is to increase the log verbosity of pipewire-pulse and pipewire and see what happens 1. when you launch signal-desktop and 2. when you play a voice message.

You could also see what happens if you remove [the libpulseaudio override](https://github.com/NixOS/nixpkgs/blob/nixos-21.11/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix#L133) from the derivation. It should not be a problem per se since pipewire-pulse just imitates a pulseaudio server and libpulseaudio does not seem to have any trouble connecting to that for example in [Discord](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/discord/linux.nix#L85). However as you can see Discord uses a different mechanism there so maybe there is a possibility that the patchelf way interferes with something?
