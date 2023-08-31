From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at unstable-2023-06-13
Date: Thu, 31 Aug 2023 12:29:43 +0000
Message-ID: <238392.c1700945120@nixpkgs.nixlore.dev>
In-Reply-To: <238392@nixpkgs.nixlore.dev>
References: <238392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238392#issuecomment-1700945120
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TheBrainScrambler I never attempted to upstream [mine](https://github.com/vs49688/nix-repo/tree/master/pkgs/xash3d-fwgs) for two reasons:
1. The licensing situation of Xash3d is uncertain.
2. It depends of custom tarballs of game data I've extracted from Steam and put in a private cache.

That being said, I'm not sure I like the idea of having a per-game `xash3d-$game` launcher. It makes more sense to have individual derivations of xash3d, each with a different "set" of base games in the Nix store, with user modifications in `XASH3D_BASEDIR`.

That's what I do in mine, and I create a new derivation with:
```
  xash3d-fwgs-full = self.xash3d-fwgs.withGames (g: [
    g.valve
    g.bshift
    ...
  ]);
```
