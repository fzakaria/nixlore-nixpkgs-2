From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slimserver fails to communicate with Spotify on Raspberry Pi 4
Date: Fri, 22 Jan 2021 17:39:46 +0000
Message-ID: <109270.c765576318@nixpkgs.nixlore.dev>
In-Reply-To: <109270@nixpkgs.nixlore.dev>
References: <109270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109270#issuecomment-765576318
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for your hint on `systemd.services.slimserver.path`!

[I tested it here](https://github.com/mfrischknecht/nixos-slimserver-raspi4/blob/9633768f2db9098d22b7219801494c403a442878/services/slimserver/default.nix#L7), and the `spotty` plugin for `slimserver` indeed picks up the correct helper binary if it's provided in this way, making further changes to the `slimserver` derivation unnecessary.

Since my nix derivation for `spotty` currently won't work on every platform (see my comment above), I decided to just pull it in through a custom nix file in my own config (at least until #30742 is fixed). If anyone runs into the same issues, they're welcome to just copy the [spotty.nix](https://github.com/mfrischknecht/nixos-slimserver-raspi4/blob/9633768f2db9098d22b7219801494c403a442878/services/slimserver/spotty.nix) and [use-cargo-rust-crypto.patch](https://github.com/mfrischknecht/nixos-slimserver-raspi4/blob/9633768f2db9098d22b7219801494c403a442878/services/slimserver/use-cargo-rust-crypto.patch) files from my configuration.

Since this setup works for my device (the only issue being some long rust compilation times), I'll close this issue. Thanks again for your help, @phile314! :-)
