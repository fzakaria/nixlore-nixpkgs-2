From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: write tests that work despite differences in store path / can we bring some of home-manager's testing infra in nixpkgs ?
Date: Wed, 14 Apr 2021 22:14:21 +0000
Message-ID: <119474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119474
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
In https://github.com/NixOS/nixpkgs/pull/119467 I wanted to write tests and check that the generated vimrc matches a certain template
```
set nocompatible
set packpath=/nix/store/xxxxx
....
```
Now because the generated vimrc contains store paths, I can't just diff it against a saved valid vimrc (since store paths would change). 

home-manager allows to check the generated file is similar via assertFileContent cf https://github.com/nix-community/home-manager/blob/master/tests/modules/programs/neovim/plugin-config.vim and https://github.com/nix-community/home-manager/blob/master/tests/modules/programs/neovim/plugin-config.nix

Do we have something similar in nixpkgs ? could we bring these from home-manager ? @rycee

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119474
