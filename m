From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.stateVersion set in configuration.nix is not respected
Date: Wed, 30 Sep 2020 14:27:33 +0000
Message-ID: <99168.c701427011@nixpkgs.nixlore.dev>
In-Reply-To: <99168@nixpkgs.nixlore.dev>
References: <99168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99168#issuecomment-701427011
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`system.stateVersion` does not pin your system to a specific version of NixOS, it's to ensure that stateful parts of your system keep working when otherwise backwards-incompatible changes to e.g. options might happen in the future. [See the option description for a more thorough explanation.](https://search.nixos.org/options?show=system.stateVersion&query=system.stateVersion&from=0&size=30&sort=relevance&channel=unstable#disabled)

> - channels(root): `"nixos-21.03pre244669.5aba0fe9766"`

Your system got upgraded to 21.03 because that's seemingly what your root channel is pointing at. You can run `nix-channel --list` as root to confirm that; To keep running with 20.03, it should point at `https://nixos.org/channels/nixos-20.03`.
