From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: `ensure`-style options in NixOS modules
Date: Fri, 10 Nov 2023 21:13:06 +0000
Message-ID: <206467.c1806441531@nixpkgs.nixlore.dev>
In-Reply-To: <206467@nixpkgs.nixlore.dev>
References: <206467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206467#issuecomment-1806441531
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about it, not even `switch/boot` is fully atomic, thus not fully declarative: What if something goes wrong after setting `/nix/var/nix/profiles` and before/during writing the bootloader? What about buggy state transitions in `switch`?

Maybe it's time to include the update process in the "what is", that @grahamc mentioned?

What about if we approach the problem as a generalization of the bootloader problem, and have nixos-rebuild declare a sort of "letter of intent" of pending stateful actions, each one monitored to hell and back as well as preferrably undoable?

One huge benefit would be that this would allow to check for more errors that wouldn't show up during eval, before actually eating them at runtime, see https://matrix.to/#/!aGqRytqbCECitOFhbt:nixos.org/$-Luxmact8b2jLtsAnJxBIZM9FDi2C7Gmx0ypVPLnF2E?via=matrix.org&via=lpc.events
