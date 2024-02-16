From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: fix load-path and native-comp-eln-load-path
Date: Fri, 16 Feb 2024 15:32:34 +0000
Message-ID: <251529.c1948631670@nixpkgs.nixlore.dev>
In-Reply-To: <251529@nixpkgs.nixlore.dev>
References: <251529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251529#issuecomment-1948631670
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericdallo I looked at your dotfiles repository, and I think you're misusing home-manager's `program.emacs` option. Try
```nix
programs.emacs = {
  enable = true;
  package = pkgs.emacs-unstable;
  extraPackages = (epkgs: [ epkgs.vterm ]);
};
```
instead. Your current solution (supplying `(pkgs.emacsPackagesFor pkgs.emacs-unstable).emacsWithPackages (epkgs: [ epkgs.vterm ])` directly to `programs.emacs.package`) is not intended, because home-manager calls `emacsWithPackages` itself to support the `extraPackages` option. Note that `services.emacs` automatically picks up the package chosen in `programs.emacs`, so you don't need to set it there.

(I wonder if the `emacs` symlink was added to allow this use case.)
