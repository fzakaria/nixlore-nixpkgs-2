From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] oh-my-zsh: cleanups, don't require perl in pygmalion theme anymore
Date: Fri, 28 Aug 2020 10:34:24 +0000
Message-ID: <96532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96532
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
After switching to latest nixpkgs unstable, I ran into some error messages in my prompt:
```
prompt_setup_pygmalion:9: command not found: perl
prompt_setup_pygmalion:10: command not found: perl
perl: command not found  
```
This was due to https://github.com/NixOS/nixpkgs/pull/91213 removing `perl` from `$PATH`.

There's no reason `oh-my-zsh` needs to use perl for the regexp substitution, so I opened https://github.com/ohmyzsh/ohmyzsh/pull/9210 upstream, and fetch the patch here.

I did some cleanup in the `oh-my-zsh` derivation before, so patching is actually possible :-)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96532
base-commit: 1b0186928d298dfe7711ff99b0c1b02d040dd163
