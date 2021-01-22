From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move "unstable" from version to pname
Date: Fri, 22 Jan 2021 21:24:08 +0000
Message-ID: <110442.c765691803@nixpkgs.nixlore.dev>
In-Reply-To: <110442@nixpkgs.nixlore.dev>
References: <110442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110442#issuecomment-765691803
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I had to make a rule for unstable releases, it would be `<previous stable release>post-<version control system>.<short version control reference>`

E.g.
```
version = "unstable-2020-01-09";
....
   rev = "77ca3aab2ae....";
```
would be
```
version = "0.1.0post-git.77ca3aab"
...
  rev = "77ca3aab2ae...";
```
unfortunate, `builtins.parseDrvName` deliminates on a number, so we can't just do `<pkg>-git.789392`
```
nix-repl> builtins.parseDrvName "name-1"
{ name = "name"; version = "1"; }

nix-repl> builtins.parseDrvName "pkgname-ab42"
{ name = "pkgname-ab42"; version = ""; }

nix-repl> builtins.parseDrvName "pkgname-git.3242"
{ name = "pkgname-git.3242"; version = ""; }

nix-repl> builtins.parseDrvName "pkgname-1git.3242"
{ name = "pkgname"; version = "1git.3242"; }
```
another option would be, to do the current  paradigm, but just drop `unstable` altogether
```
nix-repl> builtins.parseDrvName "pkgname-2020-01-22"
{ name = "pkgname"; version = "2020-01-22"; }
```
this is what vimPlugins does already, as vim plugins usually just track the latest default branch
```
nix-repl> vimPlugins.vim-css-color.name
"vimplugin-vim-css-color-2020-08-16"

nix-repl> vimPlugins.vim-css-color.pname
"vim-css-color"

nix-repl> vimPlugins.vim-css-color.version
"2020-08-16"
```
