From: "adelbertc" <adelbertc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] emacs: Make gccemacs build on darwin
Date: Sun, 20 Sep 2020 02:40:42 +0000
Message-ID: <94637.c695545726@nixpkgs.nixlore.dev>
In-Reply-To: <94637@nixpkgs.nixlore.dev>
References: <94637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94637#issuecomment-695545726
X-GitHub-Login: adelbertc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies if this is an inappropriate place to ask, but does anyone know if there is a cached build of emacsGcc on macOS available? I just tried building it with something like:

```nix
    emacsPackagesNg =
      let
        emacs-overlay =
          import (builtins.fetchTarball https://github.com/nix-community/emacs-overlay/archive/master.tar.gz);

        pkgs = import (fetchGit {
          url = "https://github.com/NixOS/nixpkgs.git";
          rev = "6fc3562432357cdbcbb30804b47feacfac452acb"; # this is this PR's merge commit
        }) {
          overlays = [ emacs-overlay ];
        };
      in
        pkgs.emacsPackagesNgGen pkgs.emacsGcc;
```

on a 2017 13" MacBook Pro and it was compiling from like 11:30AM - 7:30PM before I Ctrl+C'd it, and even after all that time it was still building LLVM things 😬
