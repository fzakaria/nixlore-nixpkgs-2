From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 10081 packages disapeared from packages.json
Date: Fri, 13 Aug 2021 14:46:12 +0000
Message-ID: <110348.c898508501@nixpkgs.nixlore.dev>
In-Reply-To: <110348@nixpkgs.nixlore.dev>
References: <110348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110348#issuecomment-898508501
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status: rPackages is fixed

https://github.com/NixOS/nixpkgs/blob/c54c8f8dfa382b9ecac1dcab2838aa16f4831b72/pkgs/top-level/packages-config.nix#L28

See for example "tidytidbits" on [search.nixos.org](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&query=tidytidbits) or [repology](https://repology.org/projects/?search=tidytidbits&maintainer=&category=&inrepo=nix_unstable&notinrepo=&repos=&families=&repos_newest=&families_newest=).

In the package set list is also emacs27, but i don't find any packages.

https://github.com/NixOS/nixpkgs/blob/c54c8f8dfa382b9ecac1dcab2838aa16f4831b72/pkgs/top-level/packages-config.nix#L37

When i search for random packages that existed before, like "pony-mode" i don't find it now in search or repology.

https://gist.github.com/davidak/8bee60e5485259b42a21d9b7916093da/92925357cd2d5b530d19e40e909519147861c1b9#file-gistfile1-txt-L8784
https://search.nixos.org/packages?channel=20.09&from=0&size=50&sort=relevance&query=pony-mode

The name does exist in `./pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json` which is not found in github search, probably because the file is too big.

On repology you find only 1 emacs package in nixpkgs!

https://repology.org/projects/?search=emacs%3A&maintainer=&category=&inrepo=nix_unstable&notinrepo=&repos=&families=&repos_newest=&families_newest=
https://repology.org/projects/?search=emacs-&maintainer=&category=&inrepo=nix_unstable&notinrepo=&repos=&families=&repos_newest=&families_newest=

https://hydra.nixos.org/build/149921732

```
[davidak@gaming:~/Downloads]$ nix run nixpkgs.brotli -c brotli --decompress packages.json.br
[davidak@gaming:~/Downloads]$ jq '.packages | keys' packages.json | grep magit
  "vimPlugins.vimagit",
  "vscode-extensions.kahole.magit",

[davidak@gaming:~/Downloads]$ jq '.packages | keys' packages.json | grep pony-mode

[davidak@gaming:~/Downloads]$ jq '.packages | keys' packages.json | grep emacs
  "emacs",
  "emacs-all-the-icons-fonts",
  "emacs-nox",
  "emacsMacport",
  "haskellPackages.emacs-keys",
  "haskellPackages.emacs-module",
  "haskellPackages.yi-emacs-colours",
  "haskellPackages.yi-keymap-emacs",
  "pinentry-emacs",
  "qemacs",

```

So the package set emacs27 is still missing from `packages.json`.
