From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't launch discord from rofi
Date: Mon, 23 Aug 2021 18:45:11 +0000
Message-ID: <124965.c904020549@nixpkgs.nixlore.dev>
In-Reply-To: <124965@nixpkgs.nixlore.dev>
References: <124965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124965#issuecomment-904020549
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this same issue on Ubuntu + nix (I can't run any gtk applications through rofi that have not been installed through nix).
The problem for me is that rofi sets `$GDK_PIXBUF_MODULE_FILE` for all started programs instead of just the ones coming through nix. This makes other locally installed progams use the loaders.cache in nix-store instead of my system loaders.cache.
My dirty fix is to use `overrideAttrs` to get a rofi derivation without gdk-pixbuf in buildInputs:

```nix
pkgs.rofi.overrideAttrs (oldAttrs: rec {                                                                         
  buildInputs = builtins.filter (x: x.pname != "gdk-pixbuf") oldAttrs.buildInputs;                                         
} )
```

This removes `export GDK_PIXBUF_MODULE_FILE` from rofi wrapper and everything works again (for me).
