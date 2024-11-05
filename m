From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segger-systemview: init at 352a
Date: Tue, 05 Nov 2024 18:43:31 +0000
Message-ID: <214195.c2457912599@nixpkgs.nixlore.dev>
In-Reply-To: <214195@nixpkgs.nixlore.dev>
References: <214195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214195#issuecomment-2457912599
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The simplest thing would be a flake that just provides an overlay:

```nix
{
  outputs = { self }: {
    overlays.default = final: prev: {
      segger-jlink = final.callPackage ./pkgs/segger-jlink { };
      nrfconnect = final.callPackage ./pkgs/nrfconnect { };
      # …
    };
  };
}
```

Users could include it in their configuration with `inputs.segger-flake.url = "…";` and set `nixpkgs.overlays = [ inputs.segger-flake.overlays.default ];` to get the packages available. If you wanted to expose a full package set so that things like `nix run …#segger-jlink` also worked, you could do:

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }: {
    packages = let
      systems = [
        "x86_64-linux"
        "i686-linux"
        "aarch64-linux"
        "armv7l-linux"
      ];
    in nixpkgs.lib.genAttrs systems (system:
      nixpkgs.legacyPackages.${system}.extend self.overlays.default
    );

    overlays.default = …; # same as before
  };
}
```
