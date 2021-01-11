From: "prikhi" <prikhi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm-mini-greeter not starting none+bspwm session
Date: Mon, 11 Jan 2021 22:24:40 +0000
Message-ID: <108289.c758263467@nixpkgs.nixlore.dev>
In-Reply-To: <108289@nixpkgs.nixlore.dev>
References: <108289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108289#issuecomment-758263467
X-GitHub-Login: prikhi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this could be solved by adding `user-session = ${services.xserver.displayManager.defaultSession}`

Yes, setting this option is what mini-greeter expects you to do. This is what `lightdm.nix` used to do when `mini-greeter` was added:
https://github.com/NixOS/nixpkgs/blob/6b9a99e55d537c27c5b384d58c997839a0519df9/nixos/modules/services/x11/display-managers/lightdm.nix

I believe anything in `cfg.extraSeatDefaults` will be able to override this but I'm not sure why it's been removed.

CC @mnacamura
