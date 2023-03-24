From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify Adblock
Date: Fri, 24 Mar 2023 11:46:43 +0000
Message-ID: <209784.c1482675372@nixpkgs.nixlore.dev>
In-Reply-To: <209784@nixpkgs.nixlore.dev>
References: <209784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209784#issuecomment-1482675372
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure `nixpkgs` should include this...

By the way if someone is interested I can confirm that this works:

```nix
 spotify-adblock = pkgs.rustPlatform.buildRustPackage rec {
    pname = "spotify-adblock";
    version = "1.0.2";
    src = pkgs.fetchFromGitHub {
      owner = "abba23";
      repo = "spotify-adblock";
      rev = "v${version}";
      sha256 = "YGD3ymBZ2yT3vrcPRS9YXcljGNczJ1vCvAXz/k16r9Y=";
    };

    cargoSha256 = "bYqkCooBfGeHZHl2/9Om+0qbudyOCzpvwMhy8QCsPRE=";
  }
```

Then I overrode `spotify` adding this line [here](https://github.com/NixOS/nixpkgs/blob/19cf008bb18e47b6e3b4e16e32a9a4bdd4b45f7e/pkgs/applications/audio/spotify/default.nix#L139) before `rpath` is set:

```sh
ln -s ${spotify-adblock}/lib/libspotifyadblock.so $libdir
```

Probably there is a cleaner way without having to retype the entire `installPhase` in `overrideAttrs`.
