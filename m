From: "Oro" <Oro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: init at 5.7.10
Date: Wed, 29 Jul 2020 10:05:11 +0000
Message-ID: <94027.c665570429@nixpkgs.nixlore.dev>
In-Reply-To: <94027@nixpkgs.nixlore.dev>
References: <94027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94027#issuecomment-665570429
X-GitHub-Login: Oro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW (I assume anecdotal feedback is helpful for a potential reviewer which is why I am commenting here and not on the Issue): I have been using this patch the last day on nixos-unstable (`20.09pre235279.5717d9d2f7c (Nightingale)`) and haven't encountered any issues so far.

Built it on NixOS with nvidia's unfree drivers, did not use the cache.

I am using following snippet for `/etc/nixos/configuration.nix`:
```nix
let
  nixpkgs-tars = "https://github.com/NixOS/nixpkgs/archive/";
  pr94027 = import (fetchTarball
    "${nixpkgs-tars}83451174b826146cedbc31d98f16c870a0dd0c45.tar.gz")
    { config = config.nixpkgs.config; };
in {
  boot.kernelPackages = pr94027.linuxPackages_zen;
}
```
