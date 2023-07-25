From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winePackages.{unstable,staging}: 8.10 -> 8.13
Date: Tue, 25 Jul 2023 07:35:55 +0000
Message-ID: <245043.c1649289898@nixpkgs.nixlore.dev>
In-Reply-To: <245043@nixpkgs.nixlore.dev>
References: <245043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245043#issuecomment-1649289898
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `unstable` hash work for you as is? It somehow fails in one digit for me (`Ja` vs `Js` below):

```
$ nix build --no-link github:NixOS/nixpkgs/master#wineWowPackages.waylandFull
error: hash mismatch in fixed-output derivation '/nix/store/i3hz0rwsqvsawsnlqkhs72jzv5v37nsi-wine-gecko-2.47.4-x86.msi.drv':
         specified: sha256-Ja7MR3BrCRkI9/gUvdsHTGG+uAYzGOnvxaf3iYV3k9Y=
            got:    sha256-Js7MR3BrCRkI9/gUvdsHTGG+uAYzGOnvxaf3iYV3k9Y=
error: 1 dependencies of derivation '/nix/store/hdd72s0b9d3q3v3n0mpkyqihp1w98655-wine-wow-wayland-8.0.drv' failed to build
```

I wonder if it's something on my side or the hash is slightly off.
