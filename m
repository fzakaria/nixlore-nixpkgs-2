From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iso: error nixos-install with nur packages
Date: Tue, 22 Sep 2020 03:52:11 +0000
Message-ID: <97369.c696494707@nixpkgs.nixlore.dev>
In-Reply-To: <97369@nixpkgs.nixlore.dev>
References: <97369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97369#issuecomment-696494707
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to happen to me as well on a new install if I have any overlays. For example:

```nix
{
  nixpkgs.overlays = [
    (self: super: {
      # https://github.com/NixOS/nixpkgs/pull/98122
      corefonts = (import (builtins.fetchTarball {
        url =
          "https://github.com/NixOS/nixpkgs/archive/a9953f1eade4003516603611a4e9b05d76cfc643.tar.gz";
        sha256 = "193xc9ny7dbbi108802mf1fhcjs0dn49r7b9hr6jhnagbp8rn89h";
      }) { config = { allowUnfree = true; }; }).corefonts;
    })
  ];
}
```
