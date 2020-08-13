From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.skylighting's binary is not built
Date: Thu, 13 Aug 2020 14:34:43 +0000
Message-ID: <95341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95341
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`skylighting` has a bundled command line utility of the same name in its hackage package. `isExecutable = true;` is set in the generated `hackage-packages.nix`, but the executable is not built, since you have to add `-fexecutable` as a configure flag.

I've tried to fix the problem by adding 

```nix
skylighting = appendConfigureFlag super.skylighting "-fexecutable";
```

to `configuration-common.nix`, but apparently `cabal2nix` or something doesn't properly set the `executableHaskellDepends` in `hackage-packages.nix`, most likely it gets confused by the [ifdef stuff in the cabal file](https://github.com/jgm/skylighting/blob/master/skylighting/skylighting.cabal#L217-L220). I don't believe `executableHaskellDepends` can be overridden and it would be kind of ugly.

I'd love a pointer on how to best fix this, the only solution I could think of would be to add a "normal" `skylighting` package which only provides the cli and is maintained manually.

cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95341
