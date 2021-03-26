From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overlays do not work with pkgsCross
Date: Fri, 26 Mar 2021 21:42:24 +0000
Message-ID: <117726.c808524045@nixpkgs.nixlore.dev>
In-Reply-To: <117726@nixpkgs.nixlore.dev>
References: <117726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117726#issuecomment-808524045
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah this isn't a bug at all; I just misunderstood how `extend` works:
```
extend = f: self.appendOverlays [f];
```
I was expecting `extend` to do something like `import ./default.nix {overlays = ((import ./default.nix {}).overlays) ++ [(import ./overlay.nix)];}` instead of using `self`.

Sorry for the noise.
