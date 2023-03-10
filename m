From: "ldeck" <ldeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsWrapper: preload autoloads
Date: Fri, 10 Mar 2023 06:57:55 +0000
Message-ID: <168954.c1463358332@nixpkgs.nixlore.dev>
In-Reply-To: <168954@nixpkgs.nixlore.dev>
References: <168954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168954#issuecomment-1463358332
X-GitHub-Login: ldeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nagy This problem of emacs not firing numerous autoloads for various packages is exactly what I'm seeing... but it's for recent niv sources for nixpkgs, home-manager, emacs-overlay etc.

Any suggested fixes or work-arounds would be great. Thanks!

## problems

autoloads for lsp and treemacs don't appear to be loading properly (and likely various other packages also).

## config
```nix
...
in
{
  imports = [
    nur.repos.rycee.hmModules.emacs-init
    nur.repos.rycee.hmModules.emacs-notmuch
  ];

  nixpkgs.overlays = [ (import sources.emacs-overlay) ];

  programs.emacs.init = {
...

      lsp-treemacs = {
        enable = true;
        after = [ "lsp-mode" "treemacs" ];
        command = [ "lsp-treemacs-errors-list" ];
        config = ''
          (lsp-treemacs-sync-mode 1)
        '';
      };

      treemacs = {
        enable = true;
        defer = true;
        bind = {
          "C-c t /" = "treemacs";
          "C-c t B" = "treemacs-bookmark";
          "C-c t 0" = "treemacs-select-window";
          "C-c t 1" = "treemacs-delete-other-windows";
          "C-c t d" = "treemacs-select-directory";
          "C-c t f" = "treemacs-find-file";
          "C-c t t" = "treemacs-find-tag";
        };
        config = ''
          (setq treemacs-python-executable "${python3}/bin/python3")
          (setq treemacs-follow-after-init t
                treemacs-project-follow-mode t
                treemacs-display-current-project-exclusively t
                treemacs-follow-mode t
                treemacs-filewatch-mode t
                treemacs-fringe-indicator-mode 'always)
          (treemacs-git-mode 'advanced)
          (add-to-list 'treemacs-pre-file-insert-predicates #'treemacs-is-file-git-ignored?)

          (autoload 'treemacs-create-dir "treemacs-file-management" nil t nil)
          (autoload 'treemacs-create-file "treemacs-file-management" nil t nil)
          ;;(autoload 'treemacs-common-helpful-hydra "treemacs-hydras" nil t nil)
        '';
        defines = [
          "treemacs-project-follow-mode"
        ];
      };

      treemacs-icons-dired = {
        hook = [ "(dired-mode . treemacs-icons-dired-enable-once)" ];
        enable = true;
        after = [ "treemacs" ];
        defer = true;
      };

      treemacs-magit = {
        enable = true;
        after = [ "treemacs" "magit" ];
        defer = true;
      };
```
## niv
```
emacs-overlay
  branch: master
  description: Bleeding edge emacs overlay [maintainer=@adisbladis] 
  homepage: 
  owner: nix-community
  repo: emacs-overlay
  rev: 3571b94216954399d7c18e4b2f6df4372f447497
  sha256: 00jwhh25b87345hk95qg16d2yng15mqbk09aa9n6wcg0b4rdc8gx
  type: tarball
  url: https://github.com/nix-community/emacs-overlay/archive/3571b94216954399d7c18e4b2f6df4372f447497.tar.gz
  url_template: https://github.com/<owner>/<repo>/archive/<rev>.tar.gz
home-manager
  branch: release-22.11
  description: Manage a user environment using Nix
  homepage: https://rycee.gitlab.io/home-manager/
  owner: nix-community
  repo: home-manager
  rev: b0be47978de5cfd729a79c3f57ace4c86364ff45
  sha256: 1gf97qpywcr6ckvwah3j5szrjl1xhv99w5jkbw2nlhj6w7j29cns
  type: tarball
  url: https://github.com/nix-community/home-manager/archive/b0be47978de5cfd729a79c3f57ace4c86364ff45.tar.gz
  url_template: https://github.com/<owner>/<repo>/archive/<rev>.tar.gz
ligature.el
  branch: master
  description: Display typographical ligatures in Emacs
  homepage: <barabajagal>
  owner: mickeynp
  repo: ligature.el
  rev: 3d1460470736777fd8329e4bb4ac359bf4f1460a
  sha256: 1rnx2mp8y1phnvfirmf4a6lza38dg2554r9igyijl9rgqpjax94d
  type: tarball
  url: https://github.com/mickeynp/ligature.el/archive/3d1460470736777fd8329e4bb4ac359bf4f1460a.tar.gz
  url_template: https://github.com/<owner>/<repo>/archive/<rev>.tar.gz
niv
  branch: master
  description: Easy dependency management for Nix projects
  homepage: https://github.com/nmattia/niv
  owner: nmattia
  repo: niv
  rev: 689d0e5539eddd0b0f566aee7bb18629eee7df74
  sha256: 1rld3lk42l6b01f2gcrhq8qm9vry1awmfl29zmpiqda9dy89vbx0
  type: tarball
  url: https://github.com/nmattia/niv/archive/689d0e5539eddd0b0f566aee7bb18629eee7df74.tar.gz
  url_template: https://github.com/<owner>/<repo>/archive/<rev>.tar.gz
nixpkgs
  branch: nixpkgs-22.11-darwin
  description: Nix Packages collection
  homepage: 
  owner: nixos
  repo: nixpkgs
  rev: 523b39618444fa921d3230c8f10f1563612d785d
  sha256: 0k8gn6cdnjls5scvb17w3zwqj3afhylcfwfc79747kkahrw8ylhd
  type: tarball
  url: https://github.com/nixos/nixpkgs/archive/523b39618444fa921d3230c8f10f1563612d785d.tar.gz
  url_template: https://github.com/<owner>/<repo>/archive/<rev>.tar.gz
nur
  branch: master
  description: Nix User Repository: User contributed nix packages [maintainer=@Mic92]
  homepage: https://nur.nix-community.org/
  owner: nix-community
  repo: NUR
  rev: ae3612965891321559e354bfa9deabfbf0729b4f
  sha256: 17pmz9lmz5i9brh5vwkrvckw6v9s4ayshkipsmy8xn3xfx6prqg7
  type: tarball
  url: https://github.com/nix-community/NUR/archive/ae3612965891321559e354bfa9deabfbf0729b4f.tar.gz
  url_template: https://github.com/<owner>/<repo>/archive/<rev>.tar.gz
emacs-overlay
  branch: master
  description: Bleeding edge emacs overlay [maintainer=@adisbladis] 
  homepage: 
  owner: nix-community
  repo: emacs-overlay
  rev: 3571b94216954399d7c18e4b2f6df4372f447497
  sha256: 00jwhh25b87345hk95qg16d2yng15mqbk09aa9n6wcg0b4rdc8gx
  type: tarball
  url: https://github.com/nix-community/emacs-overlay/archive/3571b94216954399d7c18e4b2f6df4372f447497.tar.gz
  url_template: https://github.com/<owner>/<repo>/archive/<rev>.tar.gz
home-manager
  branch: release-22.11
  description: Manage a user environment using Nix
  homepage: https://rycee.gitlab.io/home-manager/
  owner: nix-community
  repo: home-manager
  rev: b0be47978de5cfd729a79c3f57ace4c86364ff45
  sha256: 1gf97qpywcr6ckvwah3j5szrjl1xhv99w5jkbw2nlhj6w7j29cns
  type: tarball
  url: https://github.com/nix-community/home-manager/archive/b0be47978de5cfd729a79c3f57ace4c86364ff45.tar.gz
  url_template: https://github.com/<owner>/<repo>/archive/<rev>.tar.gz
ligature.el
  branch: master
  description: Display typographical ligatures in Emacs
  homepage: <barabajagal>
  owner: mickeynp
  repo: ligature.el
  rev: 3d1460470736777fd8329e4bb4ac359bf4f1460a
  sha256: 1rnx2mp8y1phnvfirmf4a6lza38dg2554r9igyijl9rgqpjax94d
  type: tarball
  url: https://github.com/mickeynp/ligature.el/archive/3d1460470736777fd8329e4bb4ac359bf4f1460a.tar.gz
  url_template: https://github.com/<owner>/<repo>/archive/<rev>.tar.gz
niv
  branch: master
  description: Easy dependency management for Nix projects
  homepage: https://github.com/nmattia/niv
  owner: nmattia
  repo: niv
  rev: 689d0e5539eddd0b0f566aee7bb18629eee7df74
  sha256: 1rld3lk42l6b01f2gcrhq8qm9vry1awmfl29zmpiqda9dy89vbx0
  type: tarball
  url: https://github.com/nmattia/niv/archive/689d0e5539eddd0b0f566aee7bb18629eee7df74.tar.gz
  url_template: https://github.com/<owner>/<repo>/archive/<rev>.tar.gz
nixpkgs
  branch: nixpkgs-22.11-darwin
  description: Nix Packages collection
  homepage: 
  owner: nixos
  repo: nixpkgs
  rev: 523b39618444fa921d3230c8f10f1563612d785d
  sha256: 0k8gn6cdnjls5scvb17w3zwqj3afhylcfwfc79747kkahrw8ylhd
  type: tarball
  url: https://github.com/nixos/nixpkgs/archive/523b39618444fa921d3230c8f10f1563612d785d.tar.gz
  url_template: https://github.com/<owner>/<repo>/archive/<rev>.tar.gz
nur
  branch: master
  description: Nix User Repository: User contributed nix packages [maintainer=@Mic92]
  homepage: https://nur.nix-community.org/
  owner: nix-community
  repo: NUR
  rev: ae3612965891321559e354bfa9deabfbf0729b4f
  sha256: 17pmz9lmz5i9brh5vwkrvckw6v9s4ayshkipsmy8xn3xfx6prqg7
  type: tarball
  url: https://github.com/nix-community/NUR/archive/ae3612965891321559e354bfa9deabfbf0729b4f.tar.gz
  url_template: https://github.com/<owner>/<repo>/archive/<rev>.tar.gz

```
