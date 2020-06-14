From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.path-io: Instability in cabal2nix hash?
Date: Sun, 14 Jun 2020 01:58:49 +0000
Message-ID: <90255.c643706733@nixpkgs.nixlore.dev>
In-Reply-To: <90255@nixpkgs.nixlore.dev>
References: <90255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90255#issuecomment-643706733
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what could be going on here, but there is a weird line in the log:

```
trying http://hackage.haskell.org/package/path-io-1.6.0/revision/2.cabal
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2668    0  2668    0     0   3822      0 --:--:-- --:--:-- --:--:--  3816
(23) Failed writing body
fixed-output derivation produced path '/nix/store/89s969r5mn9w7vmy39z8cpm8ckl3c73y-path-io-1.6.0-r2.cabal' with sha256 hash '0mdqa9w1p6cmli6976v4wi0sw9r4p5prkj7lzfd1877wk11c9c73' instead of the expected hash '1x52j77g075k79c7fma0khhbcpja88wylgllnky6q7nccwazm2c2'
```

The line `(23) Failed writing body` is somewhat worrying.

Maybe someone like @peti or @domenkozar could restart the build at https://hydra.nixos.org/build/121987969 for us?
