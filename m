From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: envparse
Date: Sat, 22 Aug 2020 03:33:58 +0000
Message-ID: <95933.c678587721@nixpkgs.nixlore.dev>
In-Reply-To: <95933@nixpkgs.nixlore.dev>
References: <95933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95933#issuecomment-678587721
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey Steven!

Here's a simple(?) example of building envparse at the commit you mentioned:

```nix
let
  nixpkgs-src = builtins.fetchTarball {
    # This is the `haskell-updates` branch as of 2020-08-22.  (This is only
    # slightly ahead of `master`.  A recent commit from `master` could probably
    # be used as well.)
    url = "https://github.com/NixOS/nixpkgs/archive/36559bc6063706feeebd596b2505ed8b76607bf8.tar.gz";
    sha256 = "0g0655wayr3jy1y9x3yswsv66flgp6xgvznggv1q3hh7hqx52v3r";
  };

  envparse-overlay = self: super: {
    haskell = super.haskell // {
      packageOverrides = hself: hsuper:
        super.haskell.packageOverrides hself hsuper // {
          envparse =
            let
              envparse-src = builtins.fetchTarball {
                url = "https://github.com/supki/envparse/archive/de5944fb09e9d941fafa35c0f05446af348e7b4d.tar.gz";
                sha256 = "0piljyzplj3bjylnxqfl4zpc3vc88i9fjhsj06bk7xj48dv3jg3b";
              };
            in
            hself.callCabal2nix "envparse" envparse-src {};
        };
    };
  };

  nixpkgs = import nixpkgs-src {
    overlays = [
      envparse-overlay
    ];
  };
in

nixpkgs.haskellPackages.envparse
```

This seems to build fine for me.  Note that the above is from a commit close to `master`, so it is possible that `envparse` is not working on the current 20.03 release branch.

Does this help at all?  Or are you seeing problems with the hastory build as well?
