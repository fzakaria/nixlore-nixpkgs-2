From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso-wayland: service start failure
Date: Sun, 08 Sep 2024 08:36:33 +0000
Message-ID: <249364.c2336599201@nixpkgs.nixlore.dev>
In-Reply-To: <249364@nixpkgs.nixlore.dev>
References: <249364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-2336599201
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> […] In any case, if the draft PR is not merged, I might just provide a flake with the module, so at least it will become easier to use this until we have a proper solution.

I finally got around to create a flake that exports the module from my PR #328890. So while we're waiting for one of the pending PRs #328890/#339594 (or a different one) to be finalized and merged, it should now be possible to get Espanso to work under Wayland simply by:
* importing the module `nixosModule.espanso-capdacoverride` from my flake `github:pitkling/nixpkgs/espanso-fix-capabilities-export`
* activating Espanso via its NixOS or Home Manager module like so:
  ```nix
    …
    services.espanso = {
      enable = true;
      package = pkgs.espanso-wayland;
    };
    …
  ```
## Some notes:
* You can import the NixOS module via something like the following in the `flake.nix` of your NixOS configuration:
  ```nix
  {
    inputs = {
      …
      espanso-fix.url = "github:pitkling/nixpkgs/espanso-fix-capabilities-export";
      …
    };
  
    outputs = { self, nixpkgs, espanso-fix, ... }: {
      …
      nixosConfigurations.<yourMachine> = nixpkgs.lib.nixosSystem {
        …
        modules = [
          …
          espanso-fix.nixosModules.espanso-capdacoverride
          …
        ];
        …
      };
      …
    };
  }
  ```
* This exported module version is enabled by default. Use `programs.espanso.capdacoverride.enable = false` to disable it.
* By default, the module wraps `pkgs.espanso-wayland` and overlays it. You can also use another base package. E.g., if you pulled in espanso-wayland from nixpkgs-unstable under `pkgs.unstable.espanso-wayland`), you can set:
  ```nix
  programs.espanso.capdacoverride.package = pkgs.unstable.espanso-wayland
  ```
* See #328890 for details what this does and how it works.
