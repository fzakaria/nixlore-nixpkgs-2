From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Krita fails to open, errors with Segmentation fault
Date: Sat, 16 Sep 2023 15:43:52 +0000
Message-ID: <255372.c1722256710@nixpkgs.nixlore.dev>
In-Reply-To: <255372@nixpkgs.nixlore.dev>
References: <255372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255372#issuecomment-1722256710
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried running it with your nixpkgs version (with `nix run github:NixOS/nixpkgs/ace5093e36ab1e95cb9463863491bee90d5a4183#krita`) and it works for me.
> 
> > Additionally, I noticed I can only get the program to actually run when I run it with sudo krita
> 
> Maybe that's an indication of something is wrong with your normal user's environment. You say "Krita suddenly won't open anymore", can you verify if you can launch krita built from older nixpkgs version or not?

Nothing changed from my configs other than me updating from this old nixpkgs version to the current one I'm using. ~~I went back to the old one and Krita works there, but going back to the current one breaks it; so something definitely broke between those two versions of nixpkgs.~~ I stand corrected, it opened once on the old version but then stopped opening, still throwing that segmentation fault error. The issue occurs on both of my machines.
 https://github.com/NixOS/nixpkgs/compare/100a1550b0e7a64b960c625b656f9229bdef5f87...ace5093e36ab1e95cb9463863491bee90d5a4183

Old version (08-13-2023)
```
    "nixpkgs": {
      "locked": {
        "lastModified": 1691899779,
        "narHash": "sha256-IBf4KVr/UQJlzrqB2/IHtlvmwsvyIVLPerSzCPU/6Xk=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "100a1550b0e7a64b960c625b656f9229bdef5f87",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "nixpkgs-lib": {
      "locked": {
        "lastModified": 1680397293,
        "narHash": "sha256-wBpJ73+tJ8fZSWb4tzNbAVahC4HSo2QG3nICDy4ExBQ=",
        "owner": "nix-community",
        "repo": "nixpkgs.lib",
        "rev": "b18d328214ca3c627d3cc3f51fd9d1397fdbcd7a",
        "type": "github"
      },
      "original": {
        "owner": "nix-community",
        "repo": "nixpkgs.lib",
        "type": "github"
      }
    },
```

Current (09-15-2023)
```
    "nixpkgs": {
      "locked": {
        "lastModified": 1694767346,
        "narHash": "sha256-5uH27SiVFUwsTsqC5rs3kS7pBoNhtoy9QfTP9BmknGk=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "ace5093e36ab1e95cb9463863491bee90d5a4183",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "nixpkgs-howdy": {
      "locked": {
        "lastModified": 1690641608,
        "narHash": "sha256-4mPSWiudHt8kIsUbJjYmh7jOzFgOet8tDXqCO5rjrWc=",
        "owner": "fufexan",
        "repo": "nixpkgs",
        "rev": "960c966b99dfe3c9d4de5f1d436ee3a51d247eac",
        "type": "github"
      },
      "original": {
        "owner": "fufexan",
        "ref": "howdy",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "nixpkgs-lib": {
      "locked": {
        "lastModified": 1680397293,
        "narHash": "sha256-wBpJ73+tJ8fZSWb4tzNbAVahC4HSo2QG3nICDy4ExBQ=",
        "owner": "nix-community",
        "repo": "nixpkgs.lib",
        "rev": "b18d328214ca3c627d3cc3f51fd9d1397fdbcd7a",
        "type": "github"
      },
      "original": {
        "owner": "nix-community",
        "repo": "nixpkgs.lib",
        "type": "github"
      }
    },
```
