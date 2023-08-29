From: "Fryuni" <Fryuni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: many `xorg.*` tools are missing `mainProgram`
Date: Tue, 29 Aug 2023 00:30:12 +0000
Message-ID: <249169.c1696601504@nixpkgs.nixlore.dev>
In-Reply-To: <249169@nixpkgs.nixlore.dev>
References: <249169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249169#issuecomment-1696601504
X-GitHub-Login: Fryuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I sent this on the wrong issue (different tab while researching about this). This warning was caused by this PR:
- https://github.com/NixOS/nixpkgs/pull/246386

Overlay to remove the warning while the generating script is not changed:

```nix
_: pkgs:
{
  xorg = pkgs.xorg // {
    xrandr = pkgs.xorg.xrandr.overrideAttrs (_: prev: {
      meta = prev.meta // {
        mainProgram = "xrandr";
      };
    });
  };
}
```

[Artturi](https://github.com/Artturin) mentioned that there is a file to override attributes for the generated `xrandr` derivation, so I opened a PR for that. You can use the overlay above locally to remove the warning even without that PR.
