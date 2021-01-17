From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add a read-only option for the FQDN
Date: Sun, 17 Jan 2021 19:58:07 +0000
Message-ID: <100155.c761870333@nixpkgs.nixlore.dev>
In-Reply-To: <100155@nixpkgs.nixlore.dev>
References: <100155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100155#issuecomment-761870333
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I've added a PoC example for SmokePing that should work (at least it passes `nix-build nixos/release.nix -A manualHTML.x86_64-linux`).

> Given this is mostly intended to be used as tooling in other NixOS modules/configuration we definitely need more documentation on how it can be used.

Not sure what to do here as this issue doesn't only affect the new `networking.fqdn` option. IIRC setting the default of a NixOS option to another NixOS option is discouraged (and IIRC this used to rebuild the various manuals if the user changes the other NixOS option, which would be very undesirable; but then again this wouldn't make much sense with the current behaviour where it failed due to the default of `networking.domain` suggesting that changing it wouldn't matter when building the manuals).

Has anyone else any ideas or feedback regarding this?
