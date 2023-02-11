From: "abyxcos" <abyxcos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [23.05-unstable] tmux + vim paste bug
Date: Sat, 11 Feb 2023 21:55:46 +0000
Message-ID: <215881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215881
X-GitHub-Login: abyxcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running vim inside of tmux and attempting to system paste in insert mode (middle click, shift insert, apple-v, etc) the paste event becomes prefixed with control/escape characters. I have only been able to test this behavior with Apple's Terminal.app sshed in to a nixos machine.

1. Pasting in to ssh works (no vim, no tmux).
2. Pasting in vim without tmux works.
3. Pasting in a bash shell in a tmux window works.
4. Pasting in to a bash shell executed from vim (:sh command) inside tmux works.

1. Pasting in to vim running in tmux fails.


### Additional context
This only occurs on the 23.05-unstable branch. This works as expected on 22.11. This occurs with both the default vim config and the below config.

```
cat ~/.vimrc
set nocompatible
set bs=indent,eol,start
set rulerformat=%=%l,%v\ %p%%

syntax off
set hlsearch
```

Sample file before paste:
```
a
b
c
```

[copy the text "https://github.com/NixOS/nixpkgs"]
2Ga      " go to second line and enter append mode
[press shift-insert]

New file contents:
```
a
b://github.com/NixOS/nixpkgs
c
```

### Notify maintainers

Vim: @dasJ @equirosa 
Tmux: @tobias-hammerschmidt @fpletz @SuperSandro2000 @rapenne-s 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.93, NixOS, 23.05 (Stoat), 23.05pre452935.724bfc08923`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215881
