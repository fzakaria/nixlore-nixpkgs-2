From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lightdm-slick-greeter breaks my nixosConfiguration
Date: Sat, 20 Aug 2022 08:21:26 +0000
Message-ID: <187561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187561
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
```bash
$ nix flake update ~/code/repos/mine/JohnOS && sudo nixos-rebuild switch --flake ~/code/repos/mine/JohnOS#framework-laptop
warning: Git tree '/home/john/code/repos/mine/JohnOS' is dirty
warning: updating lock file '/home/john/code/repos/mine/JohnOS/flake.lock':
• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/99294df80861eddc88d4de246846aebbc444b11e' (2022-08-20)
  → 'github:nixos/nixpkgs/29cb1c877c4b03ec4375d64aac019e5fc35c8c77' (2022-08-20)
warning: Git tree '/home/john/code/repos/mine/JohnOS' is dirty
warning: Git tree '/home/john/code/repos/mine/JohnOS' is dirty
building the system configuration...
warning: Git tree '/home/john/code/repos/mine/JohnOS' is dirty
error: The option `services.xserver.displayManager.lightdm.greeter.package' is defined multiple times.

       Definition values:
       - In `/nix/store/wsfkx2nl2b27inghbyyq951h09q02kcg-source/nixos/modules/services/x11/display-managers/lightdm-greeters/slick.nix': <derivation /nix/store/a7179idhq1xk792cylhqld99658h99a4-lightdm-slick-greeter-xgreeters.drv>
       - In `/nix/store/wsfkx2nl2b27inghbyyq951h09q02kcg-source/nixos/modules/services/x11/display-managers/lightdm-greeters/enso-os.nix': <derivation /nix/store/6vdhvx8yk7lwwzgm282vhz8xw38n95y7-enso-os-greeter-xgreeters.drv>
(use '--show-trace' to show detailed location information)
```
### Additional context

It seems this was introduced by @bobby285271 and @water-sucks  in 29cb1c877c4b03ec4375d64aac019e5fc35c8c77 in adding `lightdm-slick-greeter`. Building from that commit's [immediate parent on `master `](https://github.com/NixOS/nixpkgs/commit/99294df80861eddc88d4de246846aebbc444b11e) succeeds.

### Notify maintainers

@water-sucks

### configuration.nix details
```nix
  # Configure keymap in X11
  services.xserver = {
    enable = true;
    exportConfiguration = true; # https://github.com/NixOS/nixpkgs/issues/19629#issuecomment-368051434
    displayManager = {
      # https://www.reddit.com/r/unixporn/comments/a7rg63/oc_a_tiny_riceable_lightdm_greeter/eckzt15?utm_source=share&utm_medium=web2x&context=3
      defaultSession = "default"; # TODO: figure out a way to use another string besides default
      lightdm.greeters.enso.enable = true;
      lightdm.extraConfig = ''
        logind-check-graphical = true
      '';
    };

    desktopManager.session = [
      {
        manage = "window";
        name = "default";
        start = ''
          ${pkgs.runtimeShell} $HOME/.hm-xsession &
          waitPID=$!
        '';
      }
    ];
  };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187561
