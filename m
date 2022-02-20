From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma Mobile Can Work With Pipewire Too.
Date: Sun, 20 Feb 2022 18:28:59 +0000
Message-ID: <161055.c1046295147@nixpkgs.nixlore.dev>
In-Reply-To: <161055@nixpkgs.nixlore.dev>
References: <161055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161055#issuecomment-1046295147
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have the time to implement the change, but I suppose it would work since pipewire is (AFAIUI) compatible with pulseaudio.

The main problematic part is here:

 - https://github.com/NixOS/nixpkgs/blob/912bc45da66c084cc68059d66f76d1b205169816/nixos/modules/services/x11/desktop-managers/plasma5.nix#L510-L514

And this could be switched to `mkDefault`, maybe even `mkIf`'d on pipewire not being enabled?

 - https://github.com/NixOS/nixpkgs/blob/912bc45da66c084cc68059d66f76d1b205169816/nixos/modules/services/x11/desktop-managers/plasma5.nix#L550

The assertion would need to be changed to check conditionally that any "pulseaudio-compatible" sound server is present.

Another option would be to verify if the UI still breaks when no sound server is present. Though I suspect enabling a sound server by default would still be beneficial.
