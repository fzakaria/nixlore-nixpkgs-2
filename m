From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Specifying a custom emacs executable for the exwm.nix service
Date: Fri, 02 Oct 2020 20:52:59 +0000
Message-ID: <99424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99424
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like a way to be able to specify the Emacs executable used with the EXWM service, like

``` nix
  services.xserver.windowManager.exwm = { executable = pkgs.emacs26 }
```

The reason I want this is that I don't want to have to specify the packages by hand; it would be nice if I could write

``` nix
  services.xserver.windowManager.exwm = {
    executable = emacsWithPackagesFromUsePackage{
      config = ./init.el;
      package = pkgs.emacsGit;
    };
  };
```

where `emacsWithPackagesFromUsePackage` is defined in `nix-community/emacs-overlay`.

The `exwm.nix` service presently [specifies the Emacs executable as `exwm-emacs = pkgs.emacsWithPackages packages`](https://github.com/NixOS/nixpkgs/blob/93178d471e43dd87c51f43c59af3867fc44a47eb/nixos/modules/services/x11/window-managers/exwm.nix#L14-L15), where the executable is (I'm guessing) automatically set to the latest stable version and where the packages must be specified by hand.

I don't know the Nix language very well, so it wouldn't surprise me if there already existed a nice way of doing this. But it looks to me like the most straightforward solution is to remove the `services.xserver.windowManager.exwm.extraPackages` property and ask for the user to specify the packages as part of the executable instead, which should work with or without the emacs-overlay but will be a breaking change to users presently specifying `extraPackages` and will require the user to specify the `exwm` Emacs package themselves in either their `init.el` or their `configuration.nix`. What do you think, @adisbladis?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99424
