From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syncthing relies on insecure version of go
Date: Sun, 21 Feb 2021 17:57:06 +0000
Message-ID: <113906.c782897609@nixpkgs.nixlore.dev>
In-Reply-To: <113906@nixpkgs.nixlore.dev>
References: <113906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113906#issuecomment-782897609
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because the NixOS 20.09 channel hasn't advanced to that version yet. Presumably it is waiting for some rebuilds to finish and be published to the binary cache.

You can see where the channel is at on the [nixos-20.09 branch](https://github.com/nixos/nixpkgs/tree/nixos-20.09) and the [changes yet to hit the channel using the GitHub compare feature](https://github.com/NixOS/nixpkgs/compare/nixos-20.09...release-20.09).

I briefly checked on Hydra and the synctest builds are green again for `release-20.09`, so syncthing should be working again when the channel advances.

All in all this backport caused unfortunate evaluation errors which could have been prevented for little gain as there were no actual known Vulnerabilities for Go 1.14 (afaik at least), so there was no immediate necessety to get it of people's machines.
