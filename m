From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Night color is broken after updated to plasma 5.21
Date: Tue, 18 May 2021 21:49:59 +0000
Message-ID: <117036.c843588863@nixpkgs.nixlore.dev>
In-Reply-To: <117036@nixpkgs.nixlore.dev>
References: <117036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117036#issuecomment-843588863
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by the lack of `lcms2` on kwin's `buildInputs` in order for cmake to build the `nightcolor` plugin. The dependencies for the krunner plugin is also missing. I have this overlay on my system which solves both bugs:
```nix
final: prev: {
  plasma5Packages = prev.plasma5Packages // {
    plasma5 = prev.plasma5Packages.plasma5 // {
      kwin = prev.plasma5Packages.plasma5.kwin.overrideAttrs (
        old: {
          buildInputs = (old.buildInputs or [ ]) ++ [ prev.lcms2 prev.plasma5Packages.krunner ];
        }
      );
    };
  };
}
```
