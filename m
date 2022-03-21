From: "Cjen1" <Cjen1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JRE writes "Duplicate cpuset controllers detected." to stdout in a FHSUserEnv
Date: Mon, 21 Mar 2022 17:44:47 +0000
Message-ID: <163164.c1074220677@nixpkgs.nixlore.dev>
In-Reply-To: <163164@nixpkgs.nixlore.dev>
References: <163164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163164#issuecomment-1074220677
X-GitHub-Login: Cjen1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to also say that I am experiencing this bug as well.

[This](https://github.com/openjdk/jdk17/blob/74007890bb9a3fa3a65683a3f480e399f2b1a0b6/src/hotspot/os/linux/cgroupSubsystem_linux.cpp#L311) seems to be the relevant line, but I am definitely not good enough at cpp to diagnose this.

Here is my reproducing flake.nix:
```
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let pkgs = nixpkgs.legacyPackages.${system};
      in {
        devShell = pkgs.mkShell {
          buildInputs = with pkgs; [
            sbt
            jdk17
          ];
        };
      });
}
```

And flake.lock:
```

  "nodes": {
    "flake-utils": {
      "locked": {
        "lastModified": 1644229661,
        "narHash": "sha256-1YdnJAsNy69bpcjuoKdOYQX0YxZBiCYZo4Twxerqv7k=",
        "owner": "numtide",
        "repo": "flake-utils",
        "rev": "3cecb5b042f7f209c56ffd8371b2711a290ec797",
        "type": "github"
      },
      "original": {
        "owner": "numtide",
        "repo": "flake-utils",
        "type": "github"
      }
    },
    "nixpkgs": {
      "locked": {
        "lastModified": 1647872504,
        "narHash": "sha256-GwI8N6Ks0LoktqRLL/MyqtPJwbErXaWNZUROHO7vW6Y=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "6aefdafbed9309f301d4605519f80b9498b98016",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "flake-utils": "flake-utils",
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
```

Although I expect that the problem is that I'm using the nix-chroot installation and hence this won't be easily reproducible.
