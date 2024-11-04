From: "workadev" <workadev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Wezterm (x86-64 darwin)
Date: Mon, 04 Nov 2024 03:54:35 +0000
Message-ID: <239384.c2453781704@nixpkgs.nixlore.dev>
In-Reply-To: <239384@nixpkgs.nixlore.dev>
References: <239384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239384#issuecomment-2453781704
X-GitHub-Login: workadev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure do I need to open a new issue or can use this one to report. I do apologise in advance.

So I did a fresh install of the OS and nix darwin with flakes after I saw the [post](https://discourse.nixos.org/t/title-the-darwin-sdks-have-been-updated/55295/1) on discourse by @reckenrode 

Flake file is straight out of the installation box
```
{
  description = "Worka Darwin system flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin.url = "github:LnL7/nix-darwin";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = inputs@{ self, nix-darwin, nixpkgs }:
  let
    configuration = { pkgs, ... }: {
      # List packages installed in system profile. To search by name, run:
      # $ nix-env -qaP | grep wget
      environment.systemPackages =
        [ 
	  pkgs.neovim
          pkgs.wezterm
        ];

      # Auto upgrade nix package and the daemon service.
      services.nix-daemon.enable = true;
      # nix.package = pkgs.nix;

      # Necessary for using flakes on this system.
      nix.settings.experimental-features = "nix-command flakes";

      # Enable alternative shell support in nix-darwin.
      # programs.fish.enable = true;

      # Set Git commit hash for darwin-version.
      system.configurationRevision = self.rev or self.dirtyRev or null;

      # Used for backwards compatibility, please read the changelog before changing.
      # $ darwin-rebuild changelog
      system.stateVersion = 5;

      # The platform the configuration will be used on.
      nixpkgs.hostPlatform = "x86_64-darwin";
    };
  in
  {
    # Build darwin flake using:
    # $ darwin-rebuild build --flake .#simple
    darwinConfigurations."worka" = nix-darwin.lib.darwinSystem {
      modules = [ configuration ];
    };

    # Expose the package set, including overlays, for convenience.
    darwinPackages = self.darwinConfigurations."worka".pkgs;
  };
}
```

Some errors:

- error: builder for '/nix/store/nq4fjpzs89i24syir96ysv4qq48k2sm2-wezterm-20240203-110809-5046fc22.drv' failed with exit code 101;
- error: linking with `/nix/store/b0435735h2jvry8qmkm9psjvgfnd3614-clang-wrapper-16.0.6/bin/cc` failed: exit status: 1

Bunch of text then at the end:

- error: 1 dependencies of derivation '/nix/store/j8axdxsgrsx1wy6f7kjm1051iqd0rgi3-system-applications.drv' failed to build
- error: 1 dependencies of derivation '/nix/store/0kwyrd3hscsjakskbvk17jiwhbwnc6xx-darwin-system-24.11.20241030.2d2a9dd+darwin5.4652874.drv' failed to build

```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 24.1.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/0z5aw6jjbjq9sqcd03gfa7zkk25nzwgc-source`
```

Maybe wait for another day or two for the SDK to be available on `unstable`?
