From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bashup-events: init at it's-complicated
Date: Sat, 19 Dec 2020 01:11:48 +0000
Message-ID: <107182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107182
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
1. Add [bashup.events](https://github.com/bashup/events), a Bash event/callback/promise library.
    - I've found the abstractions it provides make it easier to build and interface modular shell libraries.
    - Here's an example of how the package for a shell script/program/library that needs to source this can [use it as an input](https://github.com/abathur/shellswain/blob/890fe8479dc535e7167ac8ba4ade93c88e5e96b2/default.nix#L21).)

1.
    Introduce the nixiverse to its new Bash/shell-packaging superpower that landed in #85827
![champagne](https://user-images.githubusercontent.com/2548365/102674471-bf2a9380-415b-11eb-8844-b14d2756f529.gif)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested ~execution~ sourcing of all ~binary files~ scripts (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Other notes
- The library isn't versioned, per-se. It has two variants (one for Bash 3.2+, and one for 4.4+) that the author considers current/maintained. I'm not really sure how to handle this, so I just took a stab at it. :) You can see the issue I opened to ask about this at bashup/events#3.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107182
base-commit: efd24386146c7874d01be33e70de5a3b79cc93fc
