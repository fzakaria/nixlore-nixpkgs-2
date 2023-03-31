From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] {ibus,fcitx5}-rime: Refactor RIME data support
Date: Fri, 31 Mar 2023 08:50:55 +0000
Message-ID: <224042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224042
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

An alternative of #219315. Suggested by @NickCao.

Advantages:
- No patches, simpler than #219315.
- More consistent. #219315 introduces a new option `i18n.inputMethod.rime`, which is not works at the same level as `i18n.inputMethod.ibus` and `i18n.inputMethod.fcitx5`. It can be confusing.

Disadvantages:
- Changing RIME data requires rebuilding `ibus-rime` or `fcitx5-rime`.

Example
```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/pull/224042/head";
    linyinfeng.url = "github:linyinfeng/nur-packages";
    home-manager.url = "github:nix-community/home-manager";
  };

  outputs = { self, nixpkgs, linyinfeng, home-manager }: {
    nixosConfigurations =
      let
        commonModules = [
          home-manager.nixosModules.home-manager
          ({ pkgs, ... }: {
            services.xserver.enable = true;
            users.users.root.password = "test";
            users.users.test = {
              isNormalUser = true;
              password = "test";
            };
            home-manager.users.test = {
              home.stateVersion = "23.05";
            };
            nixpkgs.overlays = [
              linyinfeng.overlays.singleRepoNur
            ];
            system.stateVersion = "23.05";
          })
        ];
      in
      {
        gnome-ibus-test = nixpkgs.lib.nixosSystem {
          modules = commonModules ++ [
            ({ pkgs, ... }: {
              services.xserver.displayManager.gdm.enable = true;
              services.xserver.desktopManager.gnome.enable = true;
              i18n.inputMethod = {
                enabled = "ibus";
                ibus.engines = with pkgs.ibus-engines; [
                  (rime.override {
                    rimeDataPkgs = with pkgs.nur.repos.linyinfeng.rimePackages; [
                      rime-bopomofo
                      rime-cangjie
                      rime-essay
                      rime-ice
                      rime-luna-pinyin
                      rime-prelude
                      rime-stroke
                      rime-terra-pinyin
                    ];
                  })
                ];
              };
              home-manager.users.test = ({ lib, ... }:
                let
                  inherit (lib.hm.gvariant) mkArray mkTuple mkString type;
                in
                {
                  dconf.settings."org/gnome/desktop/input-sources" = {
                    sources =
                      mkArray (type.tupleOf [ type.string type.string ]) [
                        (mkTuple [ (mkString "xkb") (mkString "us") ])
                        (mkTuple [ (mkString "ibus") (mkString "rime") ])
                      ];
                  };
                  home.file.".config/ibus/rime/default.custom.yaml".text = ''
                    patch:
                      schema_list:
                        - schema: rime_ice
                  '';
                });
            })
          ];
          system = "x86_64-linux";
        };
        plasma-fcitx5-test = nixpkgs.lib.nixosSystem {
          modules = commonModules ++ [
            ({ pkgs, ... }: {
              services.xserver.displayManager.sddm.enable = true;
              services.xserver.desktopManager.plasma5.enable = true;
              i18n.inputMethod = {
                enabled = "fcitx5";
                fcitx5.addons = with pkgs; [
                  (fcitx5-rime.override {
                    rimeDataPkgs = with pkgs.nur.repos.linyinfeng.rimePackages; [
                      rime-bopomofo
                      rime-cangjie
                      rime-essay
                      rime-ice
                      rime-luna-pinyin
                      rime-prelude
                      rime-stroke
                      rime-terra-pinyin
                    ];
                  })
                ];
              };
              home-manager.users.test = ({ lib, ... }:
                {
                  home.file.".local/share/fcitx5/rime/default.custom.yaml".text = ''
                    patch:
                      schema_list:
                        - schema: rime_ice
                  '';
                });
            })
          ];
          system = "x86_64-linux";
        };
      };
  };
}
```
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224042
base-commit: 72c492abb0fc0f70951b4086d1b447f1bac5300b
