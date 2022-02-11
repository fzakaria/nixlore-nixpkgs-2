From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ghcjs.ghcWithPackages` fails with "error: value is a path while a set was expected" for certain packages
Date: Fri, 11 Feb 2022 13:45:11 +0000
Message-ID: <158600.c1036228584@nixpkgs.nixlore.dev>
In-Reply-To: <158600@nixpkgs.nixlore.dev>
References: <158600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158600#issuecomment-1036228584
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reply, @dfordivam

I haven't really been up to speed with the haskell ecosystem in nixpkgs, so I didn't even know about `developPackage`. I've used `pkgs.haskellPackages.ghcWithPackages` since like 2016 :stuck_out_tongue_closed_eyes: 

So, If I understand it correctly, I could take something like this: 

```nix
haskell_env = pkgs.haskell.packages.ghcjs.ghcWithPackages (p: with p; [
  base cabal-install reflex reflex-dom 
]);
```

And instead use something like this: 

```nix
haskell_env = pkgs.haskell.packages.ghcjs.developPackage {
  root       = ./.;
  withHoogle = false;
  modifier   = drv:
    pkgs.haskell.lib.addBuildTools drv (with pkgs.haskellPackages; [
      base cabal-install reflex reflex-dom
    ]);
};
``` 

And that should give me the ability to build a project with `ghcjs` that uses the `reflex` and `reflex-dom` packages using `cabal build`?
