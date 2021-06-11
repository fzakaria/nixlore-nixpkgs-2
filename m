From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A headless librsvg so servers/clis don't depend on NixOS environment.noXlibs
Date: Fri, 11 Jun 2021 16:25:54 +0000
Message-ID: <126611.c859698536@nixpkgs.nixlore.dev>
In-Reply-To: <126611@nixpkgs.nixlore.dev>
References: <126611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126611#issuecomment-859698536
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the overlays that introduce the cache miss are these, i picked them from the [`no-x-libs.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/no-x-libs.nix) overlay.
```nix
let
  f = self: super: {
    cairo = super.cairo.override { x11Support = false; };
  };
  g = self: super: {
    gobject-introspection = super.gobject-introspection.override { x11Support = false; };
  };

  ghcWith = overlays: (import <nixpkgs> { inherit overlays; }).pkgs.haskell.compiler.ghc8104;
in
{
  ghc-original = ghcWith [ ];
  ghc-f = ghcWith [ f ];
  ghc-g = ghcWith [ g ];
  ghc-fg = ghcWith [ f g ];
}
```
nix-diff shows that the difference leaks in via the packages that @roberth mentioned.
