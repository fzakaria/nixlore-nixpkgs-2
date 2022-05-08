From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iOS cross compilation broken
Date: Sun, 08 May 2022 10:04:19 +0000
Message-ID: <171537.c1120388335@nixpkgs.nixlore.dev>
In-Reply-To: <171537@nixpkgs.nixlore.dev>
References: <171537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171537#issuecomment-1120388335
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @spease for chiming in!

I actually made super progress. I have made a `nixpkgs` fork where things work way well: https://github.com/arximboldi/nixpkgs/tree/arximboldi/fix-ios

The main things to know about that fork and how I make it work.
- It is based off 9f3459a8abf057245de018a767e582b61d1aacdd, which is the last "best working" commit for cross compilation for iOS.
- There are a couple of tweaks there for Boost. Nice thing is, with those changes, all of Boost seems to cross compile correctly, something that I was not expecting I was even gonna achieve.
- On top of that, I use an overlay to tweak a couple a couple of packages that I need ([see gist](https://gist.github.com/arximboldi/f2f6bd60e6ae0bb62d520419ddaa38f1)). In that overlay, the most offending thing is the workaround for `libiconv` compilation. I wish I had been able to fix that in a more elegant way uin the `nixpkgs` fork itself... Most other changes could probably be distilled into changes to `nixpkgs` themselves.
- I also use another overlay ([see gist](https://gist.github.com/arximboldi/b7d08195f248d17cb6579a03f336c58d)) in order to fix the XCode hash.
- This is the full list of packages that I am successfully cross compiling when combining that fork and overlay `[boost175 zlib libzip spdlog fmt libsamplerate libsndfile]`. Quite a feat, considering that some of those libraries, particularly `boost` and `libsndfile`, are definitelly not small! For completeness, this is how I bind the forementioned pieces together:
```nix
  pkgs-ios = import (
    let rev = "b13aec6266b82df705fc69afee3c87a6b7124ace";
    in builtins.fetchTarball rec {
      name   = "nixpkgs-${rev}";
      url    = "https://github.com/arximboldi/nixpkgs/archive/${rev}.tar.gz";
      sha256 = "0islcnsmfvp8ayg6zmrad3im6i9fp9f3w1zj1had6k063fpkgqkf";
    }
  ) {
    config.allowUnfree = true; # required for some of the iOS bits
    crossSystem = pkgs.lib.systems.examples.iphone64 // {
      xcodeVer = "13.3.1";
      sdkVer   = "15.4";
    };
    overlays = [
      (import ./fix-xcode-overlay.nix)
      ios-tweaks-overlay
    ];
  };
```

What remains to be done:
- Redo the fork on top of latest `nixpkgs` and make a PR
- Slice the tweaks in the overlays into a series of PRs
