From: "colinxs" <colinxs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Generated neovim config breaks plugins (shouldn't enable filetype detection nor syntax highlighting)
Date: Sat, 10 Apr 2021 03:19:08 +0000
Message-ID: <118953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118953
X-GitHub-Login: colinxs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The neovim module currently creates a config file containing `filetype indent plugin on | syn on` at the top, before any user config. This breaks the configuration of ftplugins like this:
```
" How it should be:
let g:polyglot_disabled = ['sensible', 'nix']
filetype indent plugin on | syn on

" The current broken behavior (plugin loaded before config, so config is ignored)
filetype indent plugin on | syn on
let g:polyglot_disabled = ['sensible', 'nix']
```

**Expected behavior**
I feel like the modules in home-manager shouldn't modify default program behavior when possible. That means removing the `filetype indent plugin on | syn on` line alogether and letting the user set it.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@manveru @rvolosatovs @ma27

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.0-7642-generic, Pop!_OS, 20.10`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixpkgs-21.05pre278688.c0e88185200"`
 - nixpkgs: `/home/colinxs/.nix-defexpr/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118953
