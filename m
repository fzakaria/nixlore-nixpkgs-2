From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] command-not-found: fix zsh exit code
Date: Sun, 24 Jan 2021 11:30:14 +0000
Message-ID: <110676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110676
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes #78568 . Found this separately and then found a bug report that already existed. This change makes zsh
mirror the bash version of this function in the same file.

Bad behavior:
```
talos nixpkgs % zsh -i -f -c 'd; echo $?'
zsh:1: command not found: d
127
talos nixpkgs % zsh -i -c 'd; echo $?' 
d: command not found
0
```
good behavior:
```
talos ~ % zsh -i -f -c 'd; echo $?' 
zsh:1: command not found: d
127
talos ~ % zsh -i -c 'd; echo $?'    
d: command not found
127
talos ~ % 
```
###### Things done

i only really tested by dropping the new function into my local zshrc.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110676
base-commit: e63d0738a7e81c463342003810046c483c2ef745
