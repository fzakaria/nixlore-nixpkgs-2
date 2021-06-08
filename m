From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] make-wrapper: add __NIX_ARGV0 promise for interpreted shebang scripts
Date: Tue, 08 Jun 2021 19:10:51 +0000
Message-ID: <126248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126248
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`exec -a NAME`-calls to interpreted shebang scripts are substituted
as `execve(shbangbin, [<evtl only shebang arg>, <scriptfile>])`. As you
can see, `NAME` is lost. `man execve` makes it clear (w.r.t. interpreted
scripts):

> Note that there is
> no way to get the argv[0] that was passed to the execve() call.

This commit adds a promise / contract to the make wrapper, so that
scripts can have **at least a chance** of knowing what their author
has originally had intended for `argv[0]` to be in the first place.

###### Motivation for this change

- Make scripts report the truth (`my-script`) instead of an "UX lie" (`.my-script-wrapped`).
- The alternative for those scripts to use `@name@` substitution is unclean: it rebuilds (the script) for arbitrary wrappers however thin they are

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126248
base-commit: 960d10ab7b281118ea7eee051adc3b21bba5ff31
