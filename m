From: "ldeck" <ldeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsWrapper: preload autoloads
Date: Sat, 11 Mar 2023 03:12:23 +0000
Message-ID: <168954.c1464807908@nixpkgs.nixlore.dev>
In-Reply-To: <168954@nixpkgs.nixlore.dev>
References: <168954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168954#issuecomment-1464807908
X-GitHub-Login: ldeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ParetoOptimalDev To answer your question specifically (as I was in a rush before):

`./switch.sh` runs `nix-shell --run "home-manager switch$ARGS"`.

This makes use of `shell.nix` which loads the niv sources.
```nix
let

  sources = import ./nix/sources.nix;

  nixpkgs = sources."nixpkgs";

  pkgs = import nixpkgs {};

in pkgs.mkShell rec {

  name = "home-manager-shell";

  buildInputs = with pkgs; [
    niv
    (import sources.home-manager {inherit pkgs;}).home-manager
  ];

  shellHook = ''
    export NIX_PATH="nixpkgs=${nixpkgs}:home-manager=${sources."home-manager"}"
    export HOME_MANAGER_CONFIG="./home.nix"
  '';

}
```

`./home.nix` loads the various modules defined in my nix-home.

But the `nixpkgs` in play when the config is being applied is the one from `niv`.

So then when my emacs module is enabled `programs.emacs...` will be using the niv defined one thanks to `shell.nix`.

```nix
{ config, pkgs, lib, ... }:

with lib;

let
  sources = import ../../nix/sources.nix;

  nur = import sources.nur { };

  pcfg = config.programs.emacs.init.usePackage;

  python3 = pkgs.python311;

  enableNotMuch = false && pcfg.notmuch.enable;

in
{
  imports = [
    nur.repos.rycee.hmModules.emacs-init
    nur.repos.rycee.hmModules.emacs-notmuch
  ];

  nixpkgs.overlays = [ (import sources.emacs-overlay) ];

  programs.emacs.init = {
    enable = false;
    packageQuickstart = false;
    recommendedGcSettings = true;
    usePackageVerbose = false;

    earlyInit = ''
    ...
    '';

    prelude = ''
      ;; See https://github.com/NixOS/nixpkgs/pull/168954
      (dolist (path load-path)
        (when (string-match-p "/nix/store/[a-z0-9]\\{32\\}-emacs-packages-deps.*" path)
          (dolist (autoload-file (directory-files path t "-autoloads.el"))
            (with-demoted-errors "init.el error: %s"
              (load autoload-file nil t)))))

        ...
    '';

    usePackage = {
        ...
    };
  };
}
