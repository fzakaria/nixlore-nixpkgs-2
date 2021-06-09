From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam startup fails on missing `libpipewire-0.3.so.0` library
Date: Wed, 09 Jun 2021 08:25:14 +0000
Message-ID: <124308.c857495017@nixpkgs.nixlore.dev>
In-Reply-To: <124308@nixpkgs.nixlore.dev>
References: <124308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124308#issuecomment-857495017
X-GitHub-Login: adamlwgriffiths
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`NIXPKGS_ALLOW_UNFREE=1 NIX_PATH=nixpkgs=https://github.com/nixos/nixpkgs/archive/refs/heads/release-20.09.tar.gz nix-shell -p steam --run steam` works for me.
But I've done 2 channel updates and nixos rebuilds and my vanilla steam install is still broken.

```
# nix-channel --list
nixos https://nixos.org/channels/nixos-20.09
```

https://releases.nixos.org/nixos/20.09/nixos-20.09.4306.1a40a7254ea shows it was last built 08/06 with commit `1a40a7254eaedb560b47096c7b1ae368ad716279`.

That commit is exactly the commit for this issue: https://github.com/NixOS/nixpkgs/commit/1a40a7254eaedb560b47096c7b1ae368ad716279

Forgive my ignorance, but shouldn't a channel update + nixos-rebuild pull this in and 'just work' ?
