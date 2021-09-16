From: "rollschild" <rollschild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coc-nvim (and other plugins in NeoVim) not working after latest update on unstable
Date: Thu, 16 Sep 2021 01:33:41 +0000
Message-ID: <138084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138084
X-GitHub-Login: rollschild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

i just did a latest upgrade on unstable channel using `nixos-rebuild switch --upgrade`, however after the upgrade looks like all plugins in NeoVim stopped working, especially coc-nvim. Now when I open up a file using `nvim`, I would just get a bare bones nvim setup without the effect of any plugins and below is the error messages I got by looking at `:messages`

```
E117: Unknown function: SyntasticStatuslineFlag
E15: Invalid expression: SyntasticStatuslineFlag()                                                                                                                              
E117: Unknown function: coc#status
Press ENTER or type command to continue
E15: Invalid expression: coc#status()
:messages
E117: Unknown function: SyntasticStatuslineFlag
E15: Invalid expression: SyntasticStatuslineFlag()
E117: Unknown function: coc#status
E15: Invalid expression: coc#status()
```

Anyone experiencing the same issue? Thank you so much in advance!
## Technical details
NixOS:
```
nix-shell -p nix-info --run "nix-info -m"                                                                                                               INT ✘ 
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/xq77wmzk8d306anyk9rsvl4i4h7ihchw-bash-interactive-4.4-p23-dev
copying path '/nix/store/xq77wmzk8d306anyk9rsvl4i4h7ihchw-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.63, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(rollschild): `""`
 - channels(root): `"nixos-21.11pre314557.364b5555ee0, nixpkgs-21.11pre293858.141b2b111d7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

neovim:
```
nvim --version                                                                                                                                              ✔ 
NVIM v0.5.0
Build type: Release
LuaJIT 2.1.0-beta3
Compilation: 
Compiled by nixbld

Features: +acl +iconv +tui
See ":help feature-compile"

   system vimrc file: "$VIM/sysinit.vim"
  fall-back for $VIM: "
/nix/store/fnm4s9zf4g3mdb3cdhipcf7a2rrakv9x-neovim-unwrapped-0.5.0/share/nvim
"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138084
