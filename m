From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub: debug output is unreproducible
Date: Tue, 04 Apr 2023 19:16:02 +0000
Message-ID: <201143.c1496473321@nixpkgs.nixlore.dev>
In-Reply-To: <201143@nixpkgs.nixlore.dev>
References: <201143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201143#issuecomment-1496473321
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I cannot reproduce this: `nixos/modules/system/boot/loader/grub/grub.nix` does not seem to include a `debug` output.

Oops, sorry about that, indeed `nix-build '<nixpkgs>' -A grub.debug` does not work :/

> Also, creating an ISO image using `nix-build '<nixpkgs/nixos>' -A config.system.build.isoImage -I nixos-config=...` does not pull in any `grub-2.06-debug`-like paths in the Nix store.

You can find the derivations with `nix-store -q --requisites $(nix-instantiate ./nixos/release-combined.nix -A nixos.iso_minimal.x86_64-linux) | grep grub`: this returns 3 results: the source and two derivations.

Then I *thought* you could build them with `nix-build /path/to/drv -A debug`, but that doesn't seem to work?
